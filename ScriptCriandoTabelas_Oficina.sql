create database oficina;
use oficina;

-- Cliente
create table Cliente(
	id_Cliente INT auto_increment primary key,
    Nome varchar(45),
    Endereco varchar(45),
    Telefone varchar(20),
    CPF int,
    Email varchar(45)
);

-- Veiculo
create table Veiculo(
	id_Veiculo INT auto_increment primary key,
    Placa varchar(10),
    Marca varchar(50),
    Modelo varchar(50),
    Ano INT,
    Cliente_id_Cliente INT,
    foreign key (Cliente_id_Cliente) references Cliente(id_Cliente)
);

-- Equipe Mecanica
create table Equipe_mecanica(
	id_Equipe int auto_increment primary key,
    Codigo varchar(45),
    Nome varchar(45)
);

-- Mecanico
create table Mecanico(
	id_Mecanico int auto_increment primary key,
    Nome varchar(45),
    Especialidade varchar(45),
    Equipe_mecanica_id_Equipe int,
    foreign key (Equipe_mecanica_id_Equipe) references Equipe_mecanica(id_Equipe)
);

-- Ordem Serviço
create table Ordem_servico(
	id_OrdemServico int auto_increment primary key,
    Numero_OS int,
    Data_emissao datetime,
    Data_para_conclusao datetime,
    Equipe_mecanica_id_Equipe int,
    Veiculo_id_Veiculo int,
    foreign key (Equipe_mecanica_id_Equipe) references Equipe_mecanica(id_Equipe),
    foreign key (Veiculo_id_Veiculo) references Veiculo (id_Veiculo)
);

-- Tipo Serviço
create table Tipo_Servico(
	id_Tipo_Servico int auto_increment primary key,
    Nome varchar(45)
);

-- Serviço
create table Serviço(
	id_Servico int auto_increment primary key,
    Descricao_servico_realizado varchar(100),
    Tempo_execucao int,
    Tipo_Servico_id_Tipo_Servico int,
    foreign key (Tipo_Servico_id_Tipo_Servico) references Tipo_Servico(id_Tipo_Servico)
);

-- Pecas
create table Pecas (
	id_Pecas int auto_increment primary key,
    Nome varchar (45),
    Fabricante varchar(45),
    Descricao varchar(100),
    Preco decimal(10,2)
);

-- Estoque
create table Estoque(
	id_Estoque int auto_increment primary key,
    Quantidade int,
    Localizacao varchar(45),
    Peca_id_Pecas int,
    foreign key (Peca_id_Pecas) references Pecas (id_Pecas)
);

-- Relação N:N Entre Serviço e Peças
create table Servico_Peca(
	Peca_id_Pecas int,
    Serviço_id_Servico int,
    Quantidade int,
    primary key (Peca_id_Pecas, Serviço_id_Servico),
    foreign key (Peca_id_Pecas) references Pecas(id_Pecas),
    foreign key (Serviço_id_Servico) references Serviço(id_Servico)
);

-- Relação N:N entre Ordem de serviço e Serviço
create table Ordem_servico_has_Serviço(
	Ordem_servico_id_OrdemServico int,
    Serviço_id_Servico int,
    primary key(Ordem_Servico_id_OrdemServico, Serviço_id_Servico),
    foreign key(Ordem_Servico_id_OrdemServico) references Ordem_Servico(id_OrdemServico),
    foreign key(Serviço_id_Servico) references Serviço(id_Servico)
);

