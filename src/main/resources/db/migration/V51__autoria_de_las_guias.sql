-- Autoría de las guías: la persona usuaria que ha escrito una píldora. Si se borra su cuenta, la guía se queda sin autoría.
alter table guides add column author_id bigint;
alter table guides add constraint fk_guides_author foreign key (author_id) references users (id) on delete set null;
create index idx_guides_author on guides (author_id);
