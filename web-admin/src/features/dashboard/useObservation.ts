import {useEffect,useState} from 'react';
import {useQueryClient} from '@tanstack/react-query';
import {ManagementError} from '../../api/adapters/management';
import type {DashboardObservation} from './model';
import {ObservationConflict,ReconcileRequired,ScopeObservation,type ChangeEnvelope} from './observation';

export type ConnectionState='CONNECTING'|'RECONCILING'|'LIVE'|'OFFLINE'|'FORBIDDEN'|'CONFLICT';
export async function observationRead<T>(path:string,signal?:AbortSignal):Promise<T>{
  const response=await fetch(path,{credentials:'same-origin',cache:'no-store',signal:signal?AbortSignal.any([signal,AbortSignal.timeout(15000)]):AbortSignal.timeout(15000)});
  const body:unknown=await response.json();
  if(!response.ok)throw new ManagementError(response.status,body);
  return body as T;
}

export function useObservation(tournament:string,identity:string){
  const cache=useQueryClient();
  const [observation,setObservation]=useState<DashboardObservation|null>(null),[error,setError]=useState<unknown>(null);
  const [state,setState]=useState<ConnectionState>('CONNECTING'),[retry,setRetry]=useState(0);
  const [clock,setClock]=useState({server:0,received:0});
  const [guard,setGuard]=useState(()=>new ScopeObservation(tournament));
  const [,setTick]=useState(0);
  useEffect(()=>{
    const g=new ScopeObservation(tournament);setGuard(g);
    const key=['dashboard',identity,tournament];
    let alive=true,stopped=false,epoch=0,loading=false,again=false,attempt=0;
    let socket:WebSocket|null=null,timer:ReturnType<typeof setTimeout>|undefined,lastFrame=0;
    let abort=new AbortController();
    const base=`/api/v1/tournaments/${tournament}/dashboard`;
    setObservation(null);setState('CONNECTING');setError(null);
    setClock({server:0,received:0});
    function acceptClock(value:number){const received=performance.now();setClock(old=>({server:Math.max(value,old.server?old.server+Math.max(0,received-old.received):0),received}));}
    function publish(){if(alive&&g.current){cache.setQueryData(key,g.current);setObservation(g.current);acceptClock(Date.parse(g.current.observed_at));}}
    function status(){if(alive)setState(socket?.readyState===WebSocket.OPEN?(g.ready?'LIVE':'RECONCILING'):'OFFLINE');}
    function terminate(problem:unknown){
      stopped=true;epoch++;abort.abort();socket?.close();cache.removeQueries({queryKey:key,exact:true});
      g.current=null;
      setError(problem);setObservation(null);setState(problem instanceof ObservationConflict?'CONFLICT':'FORBIDDEN');
      if(problem instanceof ManagementError&&problem.status===401)window.dispatchEvent(new Event('management-session-changed'));
    }
    function schedule(){
      if(!alive||stopped||timer)return;
      timer=setTimeout(()=>{timer=undefined;void connect();},Math.min(1000*2**attempt++,10000));
    }
    function disconnect(){socket?.close();socket=null;if(alive&&!stopped){setState('OFFLINE');schedule();}}
    async function refresh(){
      if(loading){again=true;return false;}
      loading=true;const ticket=epoch;
      try{
        const value=await observationRead<DashboardObservation>(`${base}/snapshot`,abort.signal);
        if(!alive||ticket!==epoch)return false;
        if(g.accept(value)){publish();setError(null);}
        else again=true;
        status();
        return true;
      }catch(e){
        if(!alive||ticket!==epoch)return false;
        if(e instanceof ManagementError&&[401,403].includes(e.status)||e instanceof ObservationConflict)terminate(e);
        else if(e instanceof ReconcileRequired)reset();
        else{setError(e);disconnect();}
        return false;
      }finally{
        loading=false;
        if(alive&&!stopped&&again){again=false;void refresh();}
      }
    }
    function reset(){
      // Fence every old in-flight REST/history result before a new generation.
      epoch++;abort.abort();abort=new AbortController();
      stopped=true;socket?.close();socket=null;clearTimeout(timer);timer=undefined;
      cache.removeQueries({queryKey:key,exact:true});setObservation(null);setState('RECONCILING');
      g.current=null;
      // A fresh hook owns a fresh guard; generations are never numerically merged.
      setRetry(v=>v+1);
    }
    async function connect(){
      if(!alive||stopped)return;
      setState(g.current?'RECONCILING':'CONNECTING');
      const valid=await refresh();
      if(!alive||stopped||!g.current||!valid){schedule();return;}
      const url=new URL(`${base}/stream`,window.location.href);url.protocol=url.protocol==='https:'?'wss:':'ws:';
      const connection=new WebSocket(url);socket=connection;
      connection.onopen=()=>{
        if(!alive||socket!==connection){connection.close();return;}
        lastFrame=performance.now();setState('RECONCILING');
        connection.send(JSON.stringify({stream_id:g.current!.stream_id,cursor:g.receivedCursor}));
      };
      connection.onmessage=event=>{
        if(!alive||stopped||socket!==connection)return;
        try{
          const frame=JSON.parse(String(event.data));lastFrame=performance.now();
          if(frame.type==='reset_required'){reset();return;}
          if(frame.type==='auth_required'){terminate(new ManagementError(401,null));return;}
          if(frame.type==='registered'){
            if(frame.stream_id!==g.current!.stream_id||frame.recovery_generation!==g.current!.recovery_generation){reset();return;}
          }else if(frame.type==='change'){
            g.invalidate(frame as ChangeEnvelope);status();void refresh();
          }else if(frame.type==='caught_up'){
            g.caughtUp(frame.stream_id,frame.recovery_generation,frame.cursor);
            if(typeof frame.observed_at==='string'&&Number.isFinite(Date.parse(frame.observed_at)))acceptClock(Date.parse(frame.observed_at));
            attempt=0;status();if(!g.ready)void refresh();
          }else throw new ObservationConflict('Unknown frame');
        }catch(e){if(e instanceof ReconcileRequired)disconnect();else terminate(e instanceof ObservationConflict?e:new ObservationConflict('Invalid frame'));}
      };
      connection.onclose=()=>{if(alive&&socket===connection){socket=null;if(!stopped){setState('OFFLINE');schedule();}}};
      connection.onerror=()=>{if(alive&&socket===connection)disconnect();};
    }
    const watchdog=setInterval(()=>{
      if(socket?.readyState===WebSocket.OPEN&&performance.now()-lastFrame>10000)disconnect();
      setTick(v=>v+1);
    },1000);
    const resume=()=>{if(document.visibilityState==='visible'&&!stopped)disconnect();};
    window.addEventListener('online',disconnect);document.addEventListener('visibilitychange',resume);
    void connect();
    return()=>{alive=false;stopped=true;epoch++;g.current=null;abort.abort();socket?.close();clearTimeout(timer);clearInterval(watchdog);
      window.removeEventListener('online',disconnect);document.removeEventListener('visibilitychange',resume);cache.removeQueries({queryKey:key,exact:true});};
  },[tournament,identity,cache,retry]);
  // Server clock anchored to elapsed monotonic time; never infer an offline score.
  const now=clock.server+Math.max(0,performance.now()-clock.received);
  const display=observation?{...observation,matches:observation.matches.map(m=>({...m,source_status:
    !m.last_device_seen_at||!observation.presence_stale_seconds?'UNKNOWN' as const:
    state!=='LIVE'||now-Date.parse(m.last_device_seen_at)>observation.presence_stale_seconds*1000?'STALE' as const:'RECENT' as const}))}:null;
  return {observation:display,guard,error,state,retry:()=>setRetry(v=>v+1)};
}
