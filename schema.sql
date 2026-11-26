create table profiles (id uuid primary key references auth.users on delete cascade, display_name text, role text check (role in ('admin','writer','reader')) default 'writer');
create table posts (id uuid primary key default gen_random_uuid(), author uuid references profiles(id) on delete cascade, title text not null, slug text unique not null, markdown text not null, published boolean default false, tags text[] default '{}', created_at timestamptz default now(), updated_at timestamptz default now());
create table comments (id uuid primary key default gen_random_uuid(), post_id uuid references posts(id) on delete cascade, user_id uuid references profiles(id) on delete cascade, body text not null, created_at timestamptz default now());
alter table profiles enable row level security; alter table posts enable row level security; alter table comments enable row level security;
create policy "public read published" on posts for select using (published = true);
create policy "authors manage own" on posts for all using (auth.uid() = author) with check (auth.uid() = author);
create policy "comment read" on comments for select using (true);
create policy "comment write" on comments for insert with check (auth.uid() = user_id);
