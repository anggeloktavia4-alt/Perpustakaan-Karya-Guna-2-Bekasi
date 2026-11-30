begin;

update public.profiles p
set role = 'admin',
    name = 'Administrator',
    identifier = 'ADMIN',
    active = true
from auth.users u
where p.user_id = u.id
  and lower(u.email) = 'admin@kg2sch.id';

delete from auth.users
where lower(email) = 'admin@admin.com';

commit;

select
  u.email,
  p.role,
  p.name,
  p.identifier,
  p.active
from public.profiles p
join auth.users u on u.id = p.user_id
where lower(u.email) in ('admin@kg2sch.id', 'admin@admin.com');
