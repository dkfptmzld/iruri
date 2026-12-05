-- v19.41: 실시간 갱신 신호
--  표마다 바뀔 때(저장·삭제·통째로 다시 채움) '이 표가 바뀌었다'는 신호 한 줄만 rt_signal 에 남긴다.
--  앱은 rt_signal 만 Realtime 으로 듣고, 신호가 오면 그 표를 평소처럼 다시 읽는다.
--  · 문장 단위 트리거 → 따라 저장(sb_rebuild)이 수백 줄을 다시 넣어도 표마다 신호 몇 개뿐
--  · 신호에는 표 이름과 시각만 있음(데이터 없음) → 권한 걱정 없이 로그인한 사람은 읽을 수 있음
create table if not exists public.rt_signal (
  tbl        text primary key,
  changed_at timestamptz not null default now(),
  n          bigint not null default 0
);
alter table public.rt_signal enable row level security;
revoke all on public.rt_signal from anon, authenticated;
grant select on public.rt_signal to authenticated;
drop policy if exists rt_read on public.rt_signal;
create policy rt_read on public.rt_signal for select to authenticated using (true);

create or replace function private.rt_bump() returns trigger
language plpgsql security definer set search_path = '' as $$
begin
  insert into public.rt_signal as s (tbl, changed_at, n) values (tg_table_name, now(), 1)
  on conflict (tbl) do update set changed_at = now(), n = s.n + 1;
  return null;
end $$;
revoke all on function private.rt_bump() from public, anon, authenticated;

do $$
declare t text;
begin
  foreach t in array array['teachers','teacher_accounts','centers','settings','monthly_settlements',
                           'submission_queue','submissions','schedule_requests','signup_requests',
                           'presence','receipts','deposit_records','deposit_mappings','deposit_meta','deposit_logs']
  loop
    execute format('drop trigger if exists rt_bump on public.%I', t);
    execute format('create trigger rt_bump after insert or update or delete on public.%I for each statement execute function private.rt_bump()', t);
    execute format('drop trigger if exists rt_bump_trunc on public.%I', t);
    execute format('create trigger rt_bump_trunc after truncate on public.%I for each statement execute function private.rt_bump()', t);
  end loop;
end $$;

do $$
begin
  if not exists (select 1 from pg_publication_tables where pubname = 'supabase_realtime' and schemaname = 'public' and tablename = 'rt_signal') then
    alter publication supabase_realtime add table public.rt_signal;
  end if;
end $$;

