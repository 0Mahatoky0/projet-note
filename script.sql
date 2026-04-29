create database if not exists notes;

use notes;

create table if not exists semestre(
    id_semestre int primary key auto_increment,
    libelle varchar(255) not null
);

create table if not exists user(
    id_user int primary key auto_increment,
    username varchar(255) not null,
    password varchar(255) not null
);

create table if not exists matiere(
    id_matiere int primary key auto_increment,
    code_matiere varchar(255) not null,
    libelle varchar(255) not null,
    credit int not null,
    id_semestre int,
    foreign key (id_semestre) references semestre(id_semestre)
);

create table if not exists responsable(
    id_responsable int primary key auto_increment,
    nom varchar(255) not null
);

create table if not exists parcoure(
    id_parcoure int primary key auto_increment,
    id_responsable int not null,
    foreign key (id_responsable) references responsable(id_responsable)
);

create table if not exists etudiant(
    id_etudiant int primary key auto_increment,
    nom varchar(255) not null
);

create table if not exists note(
    id_note int primary key auto_increment,
    valeur decimal(5,2) not null,
    id_matiere int not null,
    id_etudiant int not null,
    foreign key (id_matiere) references matiere(id_matiere),
    foreign key (id_etudiant) references etudiant(id_etudiant)
);