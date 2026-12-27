create table if not exists public.guesses (
  id bigint generated always as identity primary key,
  guest text not null check (char_length(btrim(guest)) between 1 and 80),
  g1 text not null check (char_length(btrim(g1)) between 1 and 100),
  g2 text not null check (char_length(btrim(g2)) between 1 and 100),
  g3 text not null check (char_length(btrim(g3)) between 1 and 100),
  note text not null default '' check (char_length(note) <= 1000),
  created_at timestamptz not null default now()
);

alter table public.guesses enable row level security;

grant select, insert, delete on public.guesses to anon;
revoke update, truncate on public.guesses from anon;

drop policy if exists "Anyone can view guesses" on public.guesses;
create policy "Anyone can view guesses"
  on public.guesses for select
  to anon
  using (true);

drop policy if exists "Anyone can submit guesses" on public.guesses;
create policy "Anyone can submit guesses"
  on public.guesses for insert
  to anon
  with check (true);

drop policy if exists "Anyone can delete guesses" on public.guesses;
create policy "Anyone can delete guesses"
  on public.guesses for delete
  to anon
  using (true);

create table if not exists public.game_state (
  id smallint primary key default 1 check (id = 1),
  unlocked_hint_count smallint not null default 0 check (unlocked_hint_count between 0 and 6),
  updated_at timestamptz not null default now()
);

insert into public.game_state (id, unlocked_hint_count)
values (1, 0)
on conflict (id) do nothing;

alter table public.game_state enable row level security;

grant select, update on public.game_state to anon;
revoke insert, delete, truncate on public.game_state from anon;

drop policy if exists "Anyone can view game state" on public.game_state;
create policy "Anyone can view game state"
  on public.game_state for select
  to anon
  using (true);

drop policy if exists "Anyone can update game state" on public.game_state;
create policy "Anyone can update game state"
  on public.game_state for update
  to anon
  using (id = 1)
  with check (id = 1);
