delete from notifications where type = 'ACCEPTED_ANSWER';
alter table discussions drop constraint fk_discussions_accepted_comment;
alter table discussions drop column accepted_comment_id;

alter table discussions add column titled boolean not null default true;

alter table comments add column reply_to_comment_id bigint;
alter table comments add constraint fk_comments_reply_to
    foreign key (reply_to_comment_id) references comments (id) on delete set null;
create index idx_comments_reply_to on comments (reply_to_comment_id);
