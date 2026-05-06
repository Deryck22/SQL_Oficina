/*use oficina;
show tables;
select * from mecanico;
*/


									-- Alimentando table mecanico

insert into mecanico(Nome, Especialidade, Equipe_mecanica_id_Equipe) 
values ('Carlos Mendes', 'Motor', '1'),
('Roberto Lima', 'Retífica', '1'),
('João Fernandes', 'Montagem de Motor', '1'),
('Marcos Oliveira', 'Eletrica Automotiva', '2'),
('Felipe Costa', 'Alternador e Bateria', '2'),
('Bruno Alves', 'Chicote Elétrico', '2'),
('Oliver Batista', 'Sistema de Freios', '3'),
('Felipe Souza', 'Freios ABS', '3'),
('Lucas Pereira', 'Discos e Pastilhas', '3'),
('Gabiel Santos', 'Injeção Eletrônica', '4'),
('Gustavo Ribeiro', 'Scanner Automotivo', '4'),
('Eduardo Alves','Sensores e Atuadores', '4'),
('Thiago Liberato', 'Revisão Geral', '5'),
('Daniel Paes', 'Manutenção Preventiva', '5'),
('Vinícius Gomes', 'Suspensão', '6'),
('Paulo Henrique', 'Amortecedores', '6'),
('Leandro Santos', 'Alinhamento e Balanceamento', '6');

		-- Alimentando table Peças
        
insert into Pecas (Nome, Fabricante, Descricao, Preco) values 
('Pistão', 'Mahle', 'Pistão para motor 1.0', 150.00),
('Anel de Pistão', 'Metal Leve', 'Jogo de anéis', 80.00),
('Válvula', 'TRW', 'Válvula de admissão', 45.00),
('Comando de Válvulas', 'KS', 'Comando padrão', 350.00),
('Junta de Cabeçote', 'Elring', 'Vedação do cabeçote', 120.00),

('Bateria 60Ah', 'Moura', 'Bateria automotiva', 450.00),
('Alternador', 'Bosch', 'Alternador 12V', 800.00),
('Motor de Partida', 'Valeo', 'Sistema de partida', 600.00),
('Fusível', 'Bosch', 'Fusível 30A', 5.00),
('Relé', 'Denso', 'Relé automotivo', 25.00),

('Pastilha de Freio', 'Fras-le', 'Pastilhas dianteiras', 120.00),
('Disco de Freio', 'Brembo', 'Disco ventilado', 300.00),
('Cilindro Mestre', 'TRW', 'Sistema hidráulico', 250.00),
('Fluido de Freio', 'Bosch', 'DOT 4', 40.00),
('Pinça de Freio', 'ATE', 'Pinça dianteira', 500.00),

('Bico Injetor', 'Bosch', 'Injeção eletrônica', 200.00),
('Sensor MAP', 'Denso', 'Sensor de pressão', 180.00),
('Sensor TPS', 'Bosch', 'Posição da borboleta', 150.00),
('Corpo de Borboleta', 'Magneti Marelli', 'Controle de ar', 600.00),
('Módulo ECU', 'Bosch', 'Central eletrônica', 1200.00),

('Filtro de Óleo', 'Tecfil', 'Filtro lubrificante', 30.00),
('Filtro de Ar', 'Mann', 'Filtro do motor', 50.00),
('Filtro de Combustível', 'Bosch', 'Filtro linha combustível', 60.00),
('Vela de Ignição', 'NGK', 'Jogo de velas', 80.00),
('Óleo de Motor', 'Shell', 'Óleo sintético 5W30', 120.00),

('Amortecedor', 'Cofap', 'Amortecedor dianteiro', 300.00),
('Mola Suspensão', 'Monroe', 'Mola helicoidal', 200.00),
('Pivô', 'TRW', 'Articulação da suspensão', 90.00),
('Bucha', 'Axios', 'Bucha de suspensão', 40.00),
('Barra Estabilizadora', 'Nakata', 'Estabilidade do veículo', 250.00);



-- Adicionando tabala e fazendo relacionamento
CREATE TABLE Setor (
    id_setor INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(45));

-- Alterações realizadas
ALTER TABLE estoque
ADD COLUMN Setor_id_setor INT,
ADD CONSTRAINT fk_estoque_setor
FOREIGN KEY (Setor_id_setor)
REFERENCES Setor(id_setor);

	-- Alimentando tabela Setor
insert into Setor (nome) values
('Motores'),
('Eletrica'),
('Freios'),
('Injecao'),
('Revisao'),
('Suspensao');

	-- Alimentando tabela Estoque
insert into Estoque (Quantidade, Localizacao, Peca_id_Pecas, Setor_id_setor) values
(10, 'A1', 1, 1),
(15, 'A1', 2, 1),
(8, 'A2', 3, 1),
(5, 'A2', 4, 1),
(6, 'A3', 5, 1),

(12, 'B1', 6, 2),
(7, 'B1', 7, 2),
(4, 'B2', 8, 2),
(20, 'B2', 9, 2),
(10, 'B3', 10, 2),

(25, 'C1', 11, 3),
(10, 'C1', 12, 3),
(6, 'C2', 13, 3),
(30, 'C2', 14, 3),
(3, 'C3', 15, 3),

(9, 'D1', 16, 4),
(11, 'D1', 17, 4),
(14, 'D2', 18, 4),
(5, 'D2', 19, 4),
(2, 'D3', 20, 4),

(40, 'E1', 21, 5),
(35, 'E1', 22, 5),
(18, 'E2', 23, 5),
(22, 'E2', 24, 5),
(16, 'E3', 25, 5),

(13, 'F1', 26, 6),
(9, 'F1', 27, 6),
(17, 'F2', 28, 6),
(28, 'F2', 29, 6),
(6, 'F3', 30, 6);
  
 -- Alimentando dados na tabela do tipo_serviço
  insert into tipo_servico (Nome) values 
  ('Manutenção Preventiva'),('Manutenção Corretiva'),
  ('Elétrica'),('Injeção Eletrônica'),('Freios');
  
  -- Alimentando dados na tabela Serviço
  insert into serviço (Descricao_servico_realizado, Tempo_execucao,Tipo_Servico_id_Tipo_Servico) 
  values ('Troca de óleo e filtros', 60, 1),('Substituição de pastilhas de freio', 90, 5),
		('Reparo no alternador', 120, 3),('Limpeza de bicos injetores', 80, 4),
		('Troca de correia dentada', 150, 2);
  
  -- Alimentando dados na tabela Ordem_servico
  insert into Ordem_servico 
(Numero_OS, Data_emissao, Data_para_conclusao, Equipe_mecanica_id_Equipe, Veiculo_id_Veiculo) values
(1001, '2026-05-01 08:00:00', '2026-05-01 12:00:00', 5, 13),
(1002, '2026-05-02 09:30:00', '2026-05-02 13:00:00', 3, 15),
(1003, '2026-05-03 10:00:00', '2026-05-03 15:00:00', 2, 14),
(1004, '2026-05-04 08:45:00', '2026-05-04 11:30:00', 4, 17),
(1005, '2026-05-05 14:00:00', '2026-05-05 18:00:00', 1, 16);
  
  -- Alimentando dados na tabela Veiculo
  insert into Veiculo (placa, Marca, Modelo, Ano, Cliente_id_Cliente) values
('ABC1D23', 'Volkswagen', 'Gol', 2018, 4),
('DEF4G56', 'Fiat', 'Palio', 2016, 3),
('GHI7J89', 'Chevrolet', 'Onix', 2020, 7),
('JKL1M23', 'Toyota', 'Corolla', 2019, 8),
('MNO4P56', 'Honda', 'Civic', 2021, 5),
('QRS7T89', 'Ford', 'Ka', 2017, 6);
  
  -- Alimentando dados na tabela ordem_servico_has_serviço 
  insert into ordem_servico_has_serviço (Ordem_servico_id_OrdemServico,
  Serviço_Id_Servico) values (16,2),(17,1), (18,5),(19,4);
  
  -- Alimentando dados na tabela servico_peca
  insert into servico_peca (Peca_id_Pecas, Serviço_id_Servico, Quantidade) values
(21, 1, 1), -- Filtro de óleo → Troca de óleo
(25, 1, 4), -- Óleo de motor → Troca de óleo

(11, 2, 1), -- Pastilha de freio → Freio
(12, 2, 2), -- Disco de freio → Freio

(7, 3, 1),  -- Alternador → Reparo elétrico
(16, 4, 4), -- Bico injetor → Injeção

(5, 5, 1);  -- Junta de cabeçote → Correia/motor
