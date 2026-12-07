-- Logros de La C de commit: niveles Junior y Pro superados por cada persona. Solo se guarda quién y qué nivel.
create table game_achievements (
    user_id bigint not null,
    level_id varchar(40) not null,
    constraint pk_game_achievements primary key (user_id, level_id),
    constraint fk_game_achievements_user foreign key (user_id) references users (id) on delete cascade
);

-- Cada persona decide si sus logros se ven en su perfil público; por defecto, no.
alter table users add column show_achievements boolean not null default false;
