create database if not exists FazendaOeiras;

use FazendaOeiras;

-- funcionario
create table funcionario (
    cpf varchar(11) not null primary key,
    nome_completo varchar(100) not null,
    rua varchar(100),
    numero int,
    bairro varchar(50),
    cidade varchar(50),
    estado char(2),
    cep varchar(9)
);

-- abastecedor
create table abastecedor (
    matricula int not null primary key,
    cnh varchar(20),
    experiencia boolean,
    fk_cpf_abastecedor varchar(11) not null
);

-- veterinario
create table veterinario (
    crmv varchar(20) not null primary key,
    especializacao varchar(100),
    fk_cpf_veterinario varchar(11) not null
);

-- rebanho
create table rebanho (
    cod_rebanho int not null primary key,
    localizacao varchar(100)
);

-- animal
create table animal (
    cod_animal int not null primary key,
    data_nascimento date,
    estado_de_saude varchar(50),
    peso decimal(6,2),
    sexo char(1),
    raca varchar(50),
    fk_macho int,
    fk_femea int
);

-- animal_rebanho
create table animal_rebanho (
    hora timestamp not null primary key,
    fk_cod_animal int not null,
    fk_cod_rebanho int not null
);

-- abastecimento
create table abastecimento (
    cod_abastecimento int not null primary key,
    tipo_alimento varchar(50),
    descricao varchar(100)
);

-- rebanho_abastecimento
create table rebanho_abastecimento (
    data_hora timestamp not null primary key,
    quantidade decimal(6,2),
    fk_cod_abastecimento int not null,
    fk_cod_rebanho int not null,
    fk_matricula int not null
);

-- atendimento
create table atendimento (
    data_hora_atendimento timestamp not null primary key,
    fk_crmv varchar(20) not null,
    fk_cod_animal int not null
);

-- leite
create table leite (
    data_hora_coleta timestamp not null primary key,
    quantidade decimal(6,2),
    qualidade int,
    fk_animal int not null
);

-- abastecedor -> funcionario
alter table abastecedor 
    add constraint fk_abast_func foreign key (fk_cpf_abastecedor)
    references funcionario (cpf)
    on update cascade;

-- veterinario -> funcionario
alter table veterinario 
    add constraint fk_vet_func foreign key (fk_cpf_veterinario)
    references funcionario (cpf)
    on update cascade;

-- animal -> animal (pai e mãe)
alter table animal 
    add constraint fk_animal_macho foreign key (fk_macho)
    references animal (cod_animal)
    on update cascade,
    add constraint fk_animal_femea foreign key (fk_femea)
    references animal (cod_animal)
    on update cascade;

-- animal_rebanho -> animal e rebanho
alter table animal_rebanho
    add constraint fk_ar_animal foreign key (fk_cod_animal)
    references animal (cod_animal)
    on update cascade,
    add constraint fk_ar_rebanho foreign key (fk_cod_rebanho)
    references rebanho (cod_rebanho)
    on update cascade;

-- rebanho_abastecimento -> abastecimento, rebanho, abastecedor
alter table rebanho_abastecimento
    add constraint fk_ra_abast foreign key (fk_cod_abastecimento)
    references abastecimento (cod_abastecimento)
    on update cascade,
    add constraint fk_ra_rebanho foreign key (fk_cod_rebanho)
    references rebanho (cod_rebanho)
    on update cascade,
    add constraint fk_ra_matricula foreign key (fk_matricula)
    references abastecedor (matricula)
    on update cascade;

-- atendimento -> veterinario e animal
alter table atendimento
    add constraint fk_atend_vet foreign key (fk_crmv)
    references veterinario (crmv)
    on update cascade,
    add constraint fk_atend_animal foreign key (fk_cod_animal)
    references animal (cod_animal)
    on update cascade;

-- leite -> animal
alter table leite
    add constraint fk_leite_animal foreign key (fk_animal)
    references animal (cod_animal)
    on update cascade;



















