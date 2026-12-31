-- Blockhaven: run this in the Supabase SQL editor. It is safe to run again after an update.
create table if not exists public.bh_docs(
  world text not null,
  path text not null,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now(),
  primary key(world,path)
);
-- newer Supabase projects block the public key from new tables unless access is granted
grant select, insert, update on public.bh_docs to anon, authenticated;
alter table public.bh_docs enable row level security;
drop policy if exists "bh read" on public.bh_docs;
drop policy if exists "bh insert" on public.bh_docs;
drop policy if exists "bh update" on public.bh_docs;
create policy "bh read" on public.bh_docs for select using (true);
create policy "bh insert" on public.bh_docs for insert with check (true);
create policy "bh update" on public.bh_docs for update using (true) with check (true);

-- merges block edits into a chunk document in one step, so players editing the same chunk don't overwrite each other.
-- each edit is [block, time]; the newest edit to a block wins
create or replace function public.bh_merge_e(p_world text,p_path text,p_patch jsonb) returns boolean
language plpgsql as $$
begin
  insert into public.bh_docs as d(world,path,data) values(p_world,p_path,jsonb_build_object('e',p_patch))
  on conflict(world,path) do update set updated_at=now(),
    data=jsonb_set(d.data,'{e}',coalesce(d.data->'e','{}'::jsonb)||coalesce((
      select jsonb_object_agg(k,v) from jsonb_each(p_patch) as t(k,v)
      where d.data->'e'->k is null or (v->>1)::numeric>=(d.data->'e'->k->>1)::numeric),'{}'::jsonb),true);
  return true;
end $$;
grant execute on function public.bh_merge_e(text,text,jsonb) to anon, authenticated;

-- live updates for everyone looking at the same world
alter table public.bh_docs replica identity full;
do $$ begin
  alter publication supabase_realtime add table public.bh_docs;
exception when duplicate_object then null; end $$;
