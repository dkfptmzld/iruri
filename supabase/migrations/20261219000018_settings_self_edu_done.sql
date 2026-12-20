-- v19.49: 강사 본인의 수료증 제출 기록(eduDone|본인이름)은 강사가 직접 저장할 수 있게(스케줄 확인 완료 schedDone 과 같은 방식)
create policy self_edu_done on public.settings for insert to authenticated
  with check (key = ('eduDone|' || (select private.my_name())));
create policy self_edu_done_upd on public.settings for update to authenticated
  using (key = ('eduDone|' || (select private.my_name())))
  with check (key = ('eduDone|' || (select private.my_name())));
