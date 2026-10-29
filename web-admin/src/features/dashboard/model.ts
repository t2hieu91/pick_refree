/** One coherent server observation; scoring fields are never merged separately. */
export type DashboardMatch = {
  id: string; division_id: string; division_name: string;
  court_id: string | null; court_name: string | null;
  referee_id: string | null; referee_name: string | null;
  team_a: string[]; team_b: string[];
  lifecycle: 'NOT_STARTED' | 'IN_PROGRESS' | 'FINISHED';
  interruption: string; game_scores: {game_number: number; team_a_score: number; team_b_score: number}[];
  score_call: string | null; match_revision: number; head_event_seq: number;
  last_accepted_at: string | null; last_device_seen_at: string | null;
  source_status: 'UNKNOWN' | 'RECENT' | 'STALE';
  official_status: 'NOT_SUBMITTED' | 'PENDING' | 'CONFIRMED';
  review_warning: boolean;
  planned_court_id?: string | null; planned_court_name?: string | null;
  actual_court_id?: string | null; actual_court_name?: string | null; court_held?: boolean;
  planned_start?: string | null; planned_end?: string | null; schedule_revision?: number;
};
export type DashboardObservation = {
  tournament_id: string; stream_id: string; recovery_generation: string;
  snapshot_cursor: number; observed_at: string; timezone: string; matches: DashboardMatch[];
  presence_stale_seconds?: number | null;
};

export const previewObservation: DashboardObservation = {
  tournament_id:'preview-tournament',stream_id:'preview',recovery_generation:'preview',snapshot_cursor:7,
  observed_at:'2026-10-26T02:00:00Z',timezone:'Asia/Bangkok',matches:[
    {id:'DEMO-01',division_id:'mixed',division_name:'Đôi nam nữ',court_id:'C1',court_name:'Sân 1',
      referee_id:'R1',referee_name:'Trọng tài mẫu 1',team_a:['An','Bình'],team_b:['Chi','Dũng'],
      lifecycle:'IN_PROGRESS',interruption:'NONE',game_scores:[{game_number:1,team_a_score:4,team_b_score:3}],
      score_call:'4-3-1',match_revision:12,head_event_seq:15,last_accepted_at:'2026-10-26T02:00:00Z',
      last_device_seen_at:null,source_status:'UNKNOWN',official_status:'NOT_SUBMITTED',review_warning:false},
    {id:'DEMO-02',division_id:'men',division_name:'Đôi nam',court_id:'C2',court_name:'Sân 2',
      referee_id:'R2',referee_name:'Trọng tài mẫu 2',team_a:['Hải','Hùng'],team_b:['Lâm','Long'],
      lifecycle:'IN_PROGRESS',interruption:'PAUSED',game_scores:[{game_number:1,team_a_score:6,team_b_score:5}],
      score_call:'6-5-2',match_revision:18,head_event_seq:23,last_accepted_at:'2026-10-26T01:55:00Z',
      last_device_seen_at:'2026-10-26T01:55:00Z',source_status:'STALE',official_status:'NOT_SUBMITTED',review_warning:false},
    {id:'DEMO-03',division_id:'mixed',division_name:'Đôi nam nữ',court_id:null,court_name:null,
      referee_id:null,referee_name:null,team_a:['Mai','Minh'],team_b:['Ngọc','Nam'],
      lifecycle:'NOT_STARTED',interruption:'NONE',game_scores:[],score_call:null,match_revision:1,head_event_seq:0,
      last_accepted_at:null,last_device_seen_at:null,source_status:'UNKNOWN',official_status:'NOT_SUBMITTED',review_warning:false},
  ],
};
