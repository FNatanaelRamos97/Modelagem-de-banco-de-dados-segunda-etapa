use FazendaOeiras;

insert into funcionario (cpf, nome_completo, rua, numero, bairro, cidade, estado, cep) values
('98765432101','Joao Silva','Rua A',10,'Centro','Teresina','PI','64000000'),
('45239876123','Maria Santos','Rua B',20,'Bairro B','Parnaíba','PI','64000001'),
('78901234567','Carlos Lima','Rua C',30,'Bairro C','Floriano','PI','64000002'),
('23019874560','Ana Costa','Rua D',40,'Bairro D','Piripiri','PI','64000003'),
('56473829101','Pedro Alves','Rua E',50,'Bairro E','Picos','PI','64000004'),
('90817263540','Lucia Rocha','Rua F',60,'Bairro F','Caxias','MA','65000005'),
('31749208561','Paulo Souza','Rua G',70,'Bairro G','Codó','MA','65000006'),
('67584930218','Fernanda Dias','Rua H',80,'Bairro H','Balsas','MA','65000007'),
('10293847566','Rafael Gomes','Rua I',90,'Bairro I','Imperatriz','MA','65000008'),
('56473829107','Camila Pinto','Rua J',100,'Bairro J','Timon','MA','65000009'),
('83746592018','Bruno Rocha','Rua K',110,'Bairro K','Caxias','MA','65000010'),
('19283746550','Patricia Lima','Rua L',120,'Bairro L','Parnaíba','PI','64000011'),
('91827364550','Felipe Martins','Rua M',130,'Bairro M','Oeiras','PI','64000012'),
('37482910568','Juliana Sousa','Rua N',140,'Bairro N','Teresina','PI','64000013'),
('65748392018','Andre Costa','Rua O',150,'Bairro O','Floriano','PI','64000014');

insert into abastecedor (matricula, cnh, experiencia, fk_cpf_abastecedor) values
(105,'CNH111',true,'98765432101'),
(210,'CNH222',true,'45239876123'),
(315,'CNH333',false,'78901234567'),
(420,'CNH444',true,'23019874560'),
(525,'CNH555',false,'56473829101'),
(630,'CNH666',true,'90817263540'),
(735,'CNH777',false,'31749208561'),
(840,'CNH888',true,'67584930218'),
(945,'CNH999',false,'10293847566'),
(1010,'CNH1010',true,'56473829107');

insert into veterinario (crmv, especializacao, fk_cpf_veterinario) values
('CRMV101','Bovinos','83746592018'),
('CRMV102','Bovinos','19283746550'),
('CRMV103','Bovinos','91827364550'),
('CRMV104','Bovinos','37482910568'),
('CRMV105','Bovinos','65748392018');

insert into rebanho (cod_rebanho, localizacao) values
(1,'Fazenda Alpha'),
(2,'Fazenda Beta'),
(3,'Fazenda Gamma'),
(4,'Fazenda Delta'),
(5,'Fazenda Epsilon'),
(6,'Fazenda Zeta'),
(7,'Fazenda Eta');

insert into animal (cod_animal, data_nascimento, estado_de_saude, peso, sexo, raca, fk_macho, fk_femea) values
(1,'2020-03-15','Saudável',450.50,'M','Nelore',null,null),
(2,'2021-07-22','Saudável',380.20,'F','Nelore',1,null),
(3,'2022-01-10','Doente',290.70,'M','Angus',null,null),
(4,'2019-11-05','Recuperado',510.00,'M','Holandês',null,null),
(5,'2021-06-18','Saudável',330.40,'F','Holandês',4,null),
(6,'2020-09-30','Saudável',400.80,'M','Girolando',null,null),
(7,'2022-04-12','Saudável',280.30,'F','Girolando',6,null),
(8,'2018-08-01','Saudável',600.00,'M','Guzerá',null,null),
(9,'2022-12-25','Doente',250.50,'F','Guzerá',8,null),
(10,'2020-05-14','Saudável',420.90,'M','Simental',null,null);

insert into animal_rebanho (hora, fk_cod_animal, fk_cod_rebanho) values
('2023-01-01 08:00:00',1,1),
('2023-01-02 09:30:00',2,1),
('2023-01-03 10:15:00',3,2),
('2023-01-04 11:00:00',4,3),
('2023-01-05 07:45:00',5,3),
('2023-01-06 08:20:00',6,4),
('2023-01-07 09:10:00',7,4),
('2023-01-08 06:50:00',8,5),
('2023-01-09 07:30:00',9,6),
('2023-01-10 08:40:00',10,7);

insert into abastecimento (cod_abastecimento, tipo_alimento, descricao) values
(100,'Ração','Ração balanceada para gado de corte'),
(101,'Silagem','Silagem de milho'),
(102,'Feno','Feno de capim elefante'),
(103,'Farelo','Farelo de soja'),
(104,'Milho','Milho triturado'),
(105,'Mineral','Suplemento mineral'),
(106,'Algodão','Torta de algodão');

insert into rebanho_abastecimento (data_hora, quantidade, fk_cod_abastecimento, fk_cod_rebanho, fk_matricula) values
('2023-02-01 07:00:00',150.50,100,1,105),
('2023-02-02 07:30:00',200.00,101,2,210),
('2023-02-03 08:00:00',175.30,102,3,315),
('2023-02-04 06:45:00',220.00,103,4,420),
('2023-02-05 09:15:00',190.70,104,5,525),
('2023-02-06 07:20:00',160.90,105,6,630),
('2023-02-07 08:10:00',210.40,106,7,735);

insert into atendimento (data_hora_atendimento, fk_crmv, fk_cod_animal) values
('2023-03-01 08:30:00','CRMV101',1),
('2023-03-02 09:00:00','CRMV102',2),
('2023-03-03 10:15:00','CRMV103',3),
('2023-03-04 11:45:00','CRMV104',4),
('2023-03-05 07:50:00','CRMV105',5),
('2023-03-06 09:10:00','CRMV101',6),
('2023-03-07 08:40:00','CRMV102',7),
('2023-03-08 10:05:00','CRMV103',8),
('2023-03-09 11:25:00','CRMV104',9),
('2023-03-10 08:55:00','CRMV105',10);

insert into leite (data_hora_coleta, quantidade, qualidade, fk_animal) values
('2023-04-01 06:00:00',25.50,90,2),
('2023-04-02 06:15:00',22.00,88,5),
('2023-04-03 06:30:00',28.70,92,7),
('2023-04-04 06:45:00',20.90,85,9),
('2023-04-05 07:00:00',26.30,91,2),
('2023-04-06 07:10:00',23.40,89,5),
('2023-04-07 07:20:00',29.10,93,7),
('2023-04-08 07:30:00',21.00,87,9);






