-- Waitlist: visitors can add an email and nothing else. Read the list in the Supabase dashboard.
create table public.waitlist (
  id bigint generated always as identity primary key,
  email text not null unique
    check (email = lower(email) and length(email) <= 254 and email ~ '^[^@\s]+@[^@\s]+\.[^@\s]{2,}$'),
  created_at timestamptz not null default now(),
  in_resend_at timestamptz -- set once the email is on the Resend list
);

alter table public.waitlist enable row level security;
revoke all on public.waitlist from anon, authenticated;
grant insert (email) on public.waitlist to anon;
create policy "Anyone can join the waitlist" on public.waitlist for insert to anon with check (true);
