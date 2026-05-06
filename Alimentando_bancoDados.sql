-- show databases;
-- use oficina;
-- show tables;

									-- Alimentando os Dados para Cliente
insert into Cliente(Nome, Endereco, Telefone, CPF, Email ) values 
('João Silva', 'Rua das Flores, 23', '21987654321', '12345678901', 'joao.silva@gmail.com'),
('Maria Oliveira', 'Av. brasil, 453', '21996471349', '03633577798', 'mariaOliveira@gmail.com'),
('Carlos Silva', 'Rua A, 33', '21996843259', '19533645718', 'silvaCarlos@gmail.com'),
('Ana Pereira', 'Rau da alameda, 21', '21244761349', '15726419354', 'anaBlogueirinha@gmail.com'),
('André Lima', 'Rua das Acácias, 101', '21991112222', '12345678901', 'andre.lima@gmail.com'),
('Camila Ferreira', 'Av. Paulista, 200', '21992223333', '23456789012', 'camila.ferreira@gmail.com'),
('Diego Barbosa', 'Rua Verde, 303', '21993334444', '34567890123', 'diego.barbosa@gmail.com'),
('Elaine Mendes', 'Rua Azul, 404', '21994445555', '45678901234', 'elaine.mendes@gmail.com'),
('Felipe Rocha', 'Av. Atlântica, 505', '21995556666', '56789012345', 'felipe.rocha@gmail.com');


                    -- Alimentando dados Equipe    
insert into equipe_mecanica (Codigo, Nome) values 
('2001', 'Equipe_Motores'),
('2002', 'Equipe_Eletrica'),
('2003', 'Equipe_Freios'),
('2004', 'Equipe_Injecao'),
('2005', 'Equipe_Revisao'),
('2006', 'Equipe_Suspensao');
