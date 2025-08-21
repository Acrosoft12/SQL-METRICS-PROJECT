# Daily new users
select * from public.users
select account_created::date as day
,count(*) as daily_users
from users 
group by day
order by day;
# most popular template_with specific_date
select * from resume_templates
select  T.name as Template_name,S_R.created_at::date as day
,count(T.name) as popular_template,count(S_R.created_at::date)as template_count
from    resume_templates as T  
join  seeker_resumes as S_R
on  
S_R.template_id = T.id
group by T.name,S_R.created_at::date
order by popular_template;
# Daily_resume _created
select * from seeker_resumes
select created_at::date as day
,count(*)as resume_created
from seeker_resumes
group by day
order by day;
# Daily_resume_download
select * from seeker_resumes
select is_download,download_at
,count(is_download)as resume_download
from seeker_resumes
group by is_download 
order by is_download;