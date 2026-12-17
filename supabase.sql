-- Pega esto en Supabase > SQL Editor > New query, y toca Run.
create table if not exists public.docs (
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  col text not null,
  id text not null,
  data jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, col, id)
);
alter table public.docs enable row level security;
drop policy if exists "solo mis datos" on public.docs;
create policy "solo mis datos" on public.docs for all to authenticated
  using (auth.uid() = user_id) with check (auth.uid() = user_id);
grant select, insert, update, delete on public.docs to authenticated;
