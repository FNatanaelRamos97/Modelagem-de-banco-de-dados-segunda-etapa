use FazendaOeiras;

-- 1) Listar todos os animais rebanhos
select a.cod_animal, a.raca, r.localizacao, ar.hora
from animal a
join animal_rebanho ar on a.cod_animal = ar.fk_cod_animal
join rebanho r on ar.fk_cod_rebanho = r.cod_rebanho;

-- 2) Quantidade total de leite coletado por cada animal
select l.fk_animal, a.raca, sum(l.quantidade) as total_leite, a.sexo
from leite l
join animal a on l.fk_animal = a.cod_animal
group by l.fk_animal, a.raca;

-- 3) Quantidade total de leite por rebanho
select r.localizacao, sum(l.quantidade) as total_leite
from leite l
join animal a on l.fk_animal = a.cod_animal
join animal_rebanho ar on a.cod_animal = ar.fk_cod_animal
join rebanho r on ar.fk_cod_rebanho = r.cod_rebanho
group by r.localizacao;

-- 4) Animais que já foram atendidos por veterinários
select distinct a.cod_animal, a.raca, v.crmv, v.especializacao
from atendimento atd
join animal a on atd.fk_cod_animal = a.cod_animal
join veterinario v on atd.fk_crmv = v.crmv;

-- 5) Total de atendimentos realizados por cada veterinário
select f.nome_completo, count(atd.data_hora_atendimento) as qtd_atendimentos
from atendimento atd
join veterinario v on atd.fk_crmv = v.crmv
join funcionario f on v.fk_cpf_veterinario = f.cpf
group by f.nome_completo;

-- 6) Rebanhos que receberam mais de 180 kg de alimento em um único abastecimento
select r.localizacao, ra.quantidade, ab.tipo_alimento, f.nome_completo as abastecedor
from rebanho_abastecimento ra
join rebanho r on ra.fk_cod_rebanho = r.cod_rebanho
join abastecimento ab on ra.fk_cod_abastecimento = ab.cod_abastecimento
join abastecedor abt on ra.fk_matricula = abt.matricula
join funcionario f on abt.fk_cpf_abastecedor = f.cpf
where ra.quantidade > 180;

-- 7) Listar todos os animais doentes ou em recuperação
select cod_animal, raca, estado_de_saude, peso
from animal
where estado_de_saude in ('Doente','Recuperado');

-- 8) Média de peso dos animais por rebanho
select r.localizacao, avg(a.peso) as peso_medio
from animal a
join animal_rebanho ar on a.cod_animal = ar.fk_cod_animal
join rebanho r on ar.fk_cod_rebanho = r.cod_rebanho
group by r.localizacao;

-- 9) Mostrar pai e mãe de cada animal 
select f.cod_animal as filho, f.raca as raca_filho,
       p.cod_animal as pai, p.raca as raca_pai,
       m.cod_animal as mae, m.raca as raca_mae
from animal f
left join animal p on f.fk_macho = p.cod_animal
left join animal m on f.fk_femea = m.cod_animal;

-- Updates das tabelas

-- 1) atualizar o peso de um animal após engorda
update animal
set peso = 460.75
where cod_animal = 1;

-- 2) atualizar o estado de saúde de um animal após tratamento
update animal
set estado_de_saude = 'recuperado'
where cod_animal = 3;

-- 3) corrigir a quantidade de leite coletada de um animal
update leite
set quantidade = 27.00
where fk_animal = 2 and data_hora_coleta = '2023-04-01 06:00:00';

-- 4) mudar o animal para outro rebanho
update animal_rebanho
set fk_cod_rebanho = 2, hora = '2023-04-10 09:00:00'
where fk_cod_animal = 5;

-- 5) atualizar experiência de um abastecedor
update abastecedor
set experiencia = true
where matricula = 315;

-- 6) atualizar descrição de um abastecimento
update abastecimento
set descricao = 'ração premium para gado de corte'
where cod_abastecimento = 100;

-- 7) corrigir a especialização de um veterinário
update veterinario
set especializacao = 'bovinos de leite'
where crmv = 'crmv102';



