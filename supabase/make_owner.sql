-- بعد إنشاء مستخدم المالك من Authentication > Users، غيّر البريد والاسم ثم شغّل:
insert into public."Owner"(auth_user_id, full_name, username)
select id, 'اسم المالك', email
from auth.users
where email = 'owner@example.com'
on conflict (auth_user_id) do nothing;
