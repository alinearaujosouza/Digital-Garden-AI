create table public."references" (
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null references auth.users(id) on delete cascade,
 title text not null,
 url text,
 topic text,
 note text,
 created_at timestamptz not null default now()
);
alter table public."references" enable row level security;
revoke all on public."references" from anon;
grant select, insert, update, delete on public."references" to authenticated;
create policy "Owner only" on public."references" for all to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
