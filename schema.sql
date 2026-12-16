-- Run this entire script in Supabase Dashboard > SQL Editor.
create table if not exists public.site_content (
  id text primary key,
  content jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.site_content enable row level security;

-- Explicit least-privilege table grants: visitors can read; signed-in admins can write.
revoke all on table public.site_content from anon, authenticated;
grant select on table public.site_content to anon, authenticated;
grant insert, update on table public.site_content to authenticated;

drop policy if exists "Public can read birthday content" on public.site_content;
create policy "Public can read birthday content"
  on public.site_content for select to anon, authenticated using (true);

drop policy if exists "Signed-in owner can insert birthday content" on public.site_content;
create policy "Signed-in owner can insert birthday content"
  on public.site_content for insert to authenticated with check (true);

drop policy if exists "Signed-in owner can update birthday content" on public.site_content;
create policy "Signed-in owner can update birthday content"
  on public.site_content for update to authenticated using (true) with check (true);

-- Create a public bucket for images/audio. Public means visitors can view media;
-- only authenticated users can upload, replace, or delete files.
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('birthday-assets', 'birthday-assets', true, 52428800,
  array['image/jpeg','image/png','image/webp','image/gif','audio/mpeg','audio/mp4','audio/wav','audio/x-wav','audio/aac','audio/ogg'])
on conflict (id) do update set public = true, file_size_limit = 52428800;

drop policy if exists "Public can view birthday assets" on storage.objects;
create policy "Public can view birthday assets"
  on storage.objects for select to anon, authenticated
  using (bucket_id = 'birthday-assets');

drop policy if exists "Signed-in users can upload birthday assets" on storage.objects;
create policy "Signed-in users can upload birthday assets"
  on storage.objects for insert to authenticated
  with check (bucket_id = 'birthday-assets');

drop policy if exists "Signed-in users can update birthday assets" on storage.objects;
create policy "Signed-in users can update birthday assets"
  on storage.objects for update to authenticated
  using (bucket_id = 'birthday-assets') with check (bucket_id = 'birthday-assets');

drop policy if exists "Signed-in users can delete birthday assets" on storage.objects;
create policy "Signed-in users can delete birthday assets"
  on storage.objects for delete to authenticated
  using (bucket_id = 'birthday-assets');
