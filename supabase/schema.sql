-- Pokeble backend. Run this once in the Supabase SQL editor.
-- Players can read both tables but only write through the two functions below.

create table if not exists picks (qid text, mon int, n int default 0, primary key (qid, mon));
create table if not exists scores (day date, bucket int, n int default 0, primary key (day, bucket));
alter table picks enable row level security;
alter table scores enable row level security;
create policy "read picks" on picks for select using (true);
create policy "read scores" on scores for select using (true);

create or replace function record_pick(q text, m int) returns void
language plpgsql security definer as $$
begin
  if length(q) > 60 or m < 0 or m > 1024 then return; end if;
  insert into picks (qid, mon, n) values (q, m, 1)
  on conflict (qid, mon) do update set n = picks.n + 1;
end $$;

create or replace function record_score(s int) returns void
language plpgsql security definer as $$
begin
  if s < 0 or s > 500 then return; end if;
  insert into scores (day, bucket, n) values ((now() at time zone 'utc')::date, s / 25, 1)
  on conflict (day, bucket) do update set n = scores.n + 1;
end $$;
