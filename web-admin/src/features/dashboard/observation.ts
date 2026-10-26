import type {DashboardObservation} from './model';

export class ReconcileRequired extends Error {}
export class ObservationConflict extends Error {}
export type ChangeEnvelope={stream_id:string;cursor:number;changes:{entity_type:string;entity_id:string;revision:number;operation:string}[]};
export type HistoryPosition={match_id:string;stream_id:string;recovery_generation:string;snapshot_cursor:number;match_revision:number;head_event_seq:number};

function counter(n:number){if(!Number.isSafeInteger(n)||n<0)throw new ObservationConflict('Invalid counter');}
function canonical(value:unknown):string {
  if(Array.isArray(value))return `[${value.map(canonical).join(',')}]`;
  if(value!==null&&typeof value==='object')return `{${Object.entries(value).sort(([a],[b])=>a.localeCompare(b)).map(([k,v])=>`${JSON.stringify(k)}:${canonical(v)}`).join(',')}}`;
  return JSON.stringify(value);
}
function content(s:DashboardObservation){
  const {observed_at:_,matches,...scope}=s;
  return canonical({...scope,matches:matches.map(({source_status:__,...m})=>m).sort((a,b)=>a.id.localeCompare(b.id))});
}
function execution(m:DashboardObservation['matches'][number]){
  return canonical({lifecycle:m.lifecycle,interruption:m.interruption,game_scores:m.game_scores,score_call:m.score_call,head_event_seq:m.head_event_seq});
}

/** The only entry point to the scoped projection, for REST, WS invalidations,
 * mutation observations and cache hydration. Versions, never promise order,
 * choose the winner. A complete snapshot replaces all scoring fields at once.
 */
export class ScopeObservation {
  current:DashboardObservation|null=null;
  receivedCursor=0;
  requiredCursor=0;
  targetCursor:number|null=null;
  private duplicates=new Map<number,string>();
  private removed=new Map<string,{cursor:number;revision:number}>();
  private matchFloor=new Map<string,number>();
  constructor(readonly tournament:string){}

  accept(next:DashboardObservation):boolean {
    counter(next.snapshot_cursor);
    if(next.tournament_id!==this.tournament)throw new ObservationConflict('Wrong scope');
    if(!Number.isFinite(Date.parse(next.observed_at)))throw new ObservationConflict('Invalid observation time');
    const old=this.current;
    if(old&&(old.stream_id!==next.stream_id||old.recovery_generation!==next.recovery_generation))throw new ReconcileRequired('Different history');
    if(next.snapshot_cursor<this.requiredCursor||old&&next.snapshot_cursor<old.snapshot_cursor)return false;
    if(new Set(next.matches.map(m=>m.id)).size!==next.matches.length)throw new ObservationConflict('Duplicate match');
    for(const m of next.matches){
      counter(m.match_revision);counter(m.head_event_seq);
      if(m.match_revision<(this.matchFloor.get(m.id)??0))throw new ObservationConflict('Snapshot below invalidated revision');
      const tombstone=this.removed.get(m.id);
      if(tombstone&&next.snapshot_cursor>=tombstone.cursor)throw new ObservationConflict('Resurrected match');
      const before=old?.matches.find(v=>v.id===m.id);
      if(before&&(m.match_revision<before.match_revision||m.head_event_seq<before.head_event_seq))throw new ObservationConflict('Regressed match');
      if(before&&m.match_revision===before.match_revision&&execution(m)!==execution(before))throw new ObservationConflict('Conflicting match revision');
    }
    if(old&&next.snapshot_cursor===old.snapshot_cursor&&content(old)!==content(next))throw new ObservationConflict('Conflicting scope cursor');
    this.current=next;
    this.receivedCursor=Math.max(this.receivedCursor,next.snapshot_cursor);
    this.requiredCursor=Math.max(this.requiredCursor,next.snapshot_cursor);
    return true;
  }

  invalidate(event:ChangeEnvelope):void {
    counter(event.cursor);
    if(!this.current||event.stream_id!==this.current.stream_id)throw new ReconcileRequired('Different stream');
    const fingerprint=canonical(event);
    const duplicate=this.duplicates.get(event.cursor);
    if(duplicate&&duplicate!==fingerprint)throw new ObservationConflict('Conflicting journal cursor');
    if(event.cursor<=this.receivedCursor)return;
    if(event.cursor!==this.receivedCursor+1)throw new ReconcileRequired('Journal gap');
    for(const c of event.changes){
      counter(c.revision);
      if(c.entity_type==='Match'){
        this.matchFloor.set(c.entity_id,Math.max(c.revision,this.matchFloor.get(c.entity_id)??0));
        if(['DELETE','ARCHIVE','TOMBSTONE'].includes(c.operation))this.removed.set(c.entity_id,{cursor:event.cursor,revision:c.revision});
        else if(c.revision>(this.removed.get(c.entity_id)?.revision??Infinity))this.removed.delete(c.entity_id);
      }
    }
    this.duplicates.set(event.cursor,fingerprint);
    if(this.duplicates.size>256)this.duplicates.delete(this.duplicates.keys().next().value!);
    this.receivedCursor=event.cursor;
    this.requiredCursor=Math.max(this.requiredCursor,event.cursor);
  }

  caughtUp(stream:string,generation:string,cursor:number):void {
    counter(cursor);
    if(!this.current||stream!==this.current.stream_id||generation!==this.current.recovery_generation)throw new ReconcileRequired('Different history');
    if(cursor>this.receivedCursor)throw new ReconcileRequired('Undelivered range');
    this.targetCursor=cursor;
  }

  get ready(){return this.current!==null&&this.targetCursor!==null&&this.receivedCursor>=this.targetCursor&&this.current.snapshot_cursor>=this.requiredCursor;}

  history(position:HistoryPosition):boolean {
    const m=this.current?.matches.find(v=>v.id===position.match_id);
    return !!m&&position.stream_id===this.current!.stream_id&&position.recovery_generation===this.current!.recovery_generation&&
      position.match_revision===m.match_revision&&position.head_event_seq===m.head_event_seq&&
      position.match_revision>=(this.matchFloor.get(position.match_id)??0);
  }
}
