create database db_clinica_odontologica;
use db_clinica_odontologica;

create table tb_dentista(
id_dentista int auto_increment primary key,
nome_dentista varchar (100) not null,
cro_dentista char (10) not null,
telefone_dentista char (14) not null,
endereço_dentista varchar (100) not null,
especialidade_dentista varchar (50) not null,
estado_civil_dentista enum ('solteiro(a)','casado(a)','viuvo(a)','divorciado(a)') not null,
data_admissão_dentista date not null,
data_nascimento_dentista date not null,
email_dentista varchar (100) not null
);

select * from tb_dentista;

drop table tb_dentista;

create table tb_paciente(
id_paciente int auto_increment primary key,
nome_paciente varchar (255) not null,
cpf_paciente varchar(11) not null,
telefone_paciente varchar (14) not null,
endereco_paciente varchar (100) not null,
especialidade_dentista varchar (50) not null,
genero_paciente enum ('f','m','outro') not null,
data_nascimento date not null,
email_paciente varchar (80) not null,
convenio_paciente varchar (100) not null,
obs_paciente varchar(100) not null,
data_cadastro_paciente date not null
);

select * from tb_paciente;

create table tb_consulta(
id_consulta int auto_increment primary key,
data_consulta datetime not null,
procedimento varchar (100) not null,
id_dentista int ,
id_paciente int 
);

select * from tb_consulta;

create table tb_sala(
id_sala int auto_increment primary key,
numero_sala int not null,
tipo_sala varchar (50) not null
);

select * from tb_sala;

insert into tb_dentista (nome_dentista, cro_dentista, telefone_dentista, endereço_dentista, especialidade_dentista, estado_civil_dentista, data_admissão_dentista, data_nascimento_dentista, email_dentista)values
('maria eduarda', '369650', '11997079672', 'rua das margaridas 71', 'obstetria', 'casado(a)', '2026-01-01', '1995-01-01', 'dudaclicinodonto@contato.com'),
('leticia andrade', '123456', '11947523220', 'rua das margaridas 71', 'periodontia', 'solteiro(a)', '2026-02-02', '1994-02-02', 'letsgodonto@contato.com'),
('amanda cristina', '789987', '11978425526', 'rua das margaridas 71', 'radiologia', 'solteiro(a)', '2026-04-04', '1993-03-03', 'amandagodgodonto@contato.com'),
('ismaiara', '546285', '11998756403', 'rua das margaridas 71', 'odontogeriatria', 'solteiro(a)', '2026-05-05', '1992-04-04', 'ismailoviuodonto@contato.com');






