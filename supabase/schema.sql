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

grant select, insert on public.guesses to anon;
revoke update, delete, truncate on public.guesses from anon;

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
