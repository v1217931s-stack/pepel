create table if not exists public.players (
  user_id uuid primary key references auth.users(id) on delete cascade,
  nick text not null check (nick ~ '^[A-Za-zА-Яа-яЁё0-9_ -]{3,16}$'),
  level int not null default 1,
  xp int not null default 0,
  wins int not null default 0,
  race text not null default 'human',
  updated_at timestamptz not null default now()
);
create unique index if not exists players_nick on public.players (lower(nick));
alter table public.players enable row level security;
create policy "see all" on public.players for select to authenticated using (true);
create policy "add own" on public.players for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "edit own" on public.players for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
revoke all on public.players from anon;
grant select, insert, update on public.players to authenticated;
