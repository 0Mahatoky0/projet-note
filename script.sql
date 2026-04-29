create database if not exists notes;

use notes;

create table if not exists semestre(
    id_semestre int primary key auto_increment,
    nom_semestre varchar(255) not null
);

create table if not exists matiere(
    id_matiere int primary key auto_increment,
    nom_matiere varchar(255) not null,
    code_matiere varchar(255) not null,
    id_semestre int,
    foreign key (id_semestre) references semestre(id_semestre)
);