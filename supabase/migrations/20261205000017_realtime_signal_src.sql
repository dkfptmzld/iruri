-- v19.44: 신호에 '누가 저장했는지'(요청의 x-client-info) 함께 기록 → 앱은 자기가 저장해서 생긴 신호를 무시(되돌아온 신호로 다시 저장하는 고리 차단)
alter table public.rt_signal add column if not exists src text;
create or replace function private.rt_bump() returns trigger
language plpgsql security definer set search_path = '' as $$
declare v_src text;
begin
  begin
    v_src := nullif(current_setting('request.headers', true), '')::json ->> 'x-client-info';
  exception when others then v_src := null;
  end;
  insert into public.rt_signal as s (tbl, changed_at, n, src) values (tg_table_name, now(), 1, v_src)
  on conflict (tbl) do update set changed_at = now(), n = s.n + 1, src = excluded.src;
  return null;
end $$;
revoke all on function private.rt_bump() from public, anon, authenticated;
