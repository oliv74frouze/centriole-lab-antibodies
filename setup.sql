-- Centriole Lab antibody database: one-time Supabase setup.
-- Run this once in Supabase > SQL Editor > New query.
--
-- Model: the base inventory (antibodies.json) lives in the GitHub repo.
-- Every edit, new antibody, reference or image made in the app is stored here
-- as one row per antibody ("override"), merged over the base on load.
-- Everyone can READ; only the signed-in shared lab account can WRITE.

create table if not exists public.overrides (
  id          text primary key,              -- antibody id, e.g. L20-54, CA-13, N-xxxx for new ones
  g           text not null check (g in ('lab','centriole','cilia','immune')),
  doc         jsonb not null,                -- changed fields, images, references, archived flag…
  updated_at  timestamptz not null default now()
);

alter table public.overrides enable row level security;

-- Expose the table to the Data API (needed when "Grant API access to new tables" is off)
grant usage on schema public to anon, authenticated;
grant select on public.overrides to anon, authenticated;
grant insert, update on public.overrides to authenticated;

drop policy if exists "anyone can read"            on public.overrides;
drop policy if exists "lab editors can insert"     on public.overrides;
drop policy if exists "lab editors can update"     on public.overrides;
create policy "anyone can read"        on public.overrides for select using (true);
create policy "lab editors can insert" on public.overrides for insert to authenticated with check (true);
create policy "lab editors can update" on public.overrides for update to authenticated using (true) with check (true);
-- No delete policy on purpose: records are archived, never deleted from the app.

-- Live updates between open browsers
do $$ begin
  alter publication supabase_realtime add table public.overrides;
exception when duplicate_object then null; end $$;

-- Public bucket for staining images (max 20 MB, images only)
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('stains', 'stains', true, 20971520, array['image/png','image/jpeg','image/gif','image/webp'])
on conflict (id) do update set public = true, file_size_limit = excluded.file_size_limit, allowed_mime_types = excluded.allowed_mime_types;

drop policy if exists "stains are public"        on storage.objects;
drop policy if exists "lab editors upload stains" on storage.objects;
drop policy if exists "lab editors delete stains" on storage.objects;
create policy "stains are public"         on storage.objects for select using (bucket_id = 'stains');
create policy "lab editors upload stains" on storage.objects for insert to authenticated with check (bucket_id = 'stains');
create policy "lab editors delete stains" on storage.objects for delete to authenticated using (bucket_id = 'stains');
