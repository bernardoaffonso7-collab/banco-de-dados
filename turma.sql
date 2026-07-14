-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 14/07/2026 às 01:30
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `turma`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `aluno`
--

CREATE TABLE `aluno` (
  `ID` bigint(20) NOT NULL,
  `Nome` varchar(80) DEFAULT NULL,
  `CPF` varchar(11) DEFAULT NULL,
  `telefone` varchar(12) DEFAULT NULL,
  `Email` varchar(100) DEFAULT NULL,
  `data_ingresso` date DEFAULT NULL,
  `data_nascimento` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `aluno`
--

INSERT INTO `aluno` (`ID`, `Nome`, `CPF`, `telefone`, `Email`, `data_ingresso`, `data_nascimento`) VALUES
(1, 'Bernardo Affonso', '00011133322', '21980809090', 'bernardo@uol.com', '2026-06-09', '1960-03-27'),
(2, 'Thais Aparecida', '77711133322', '2199007788', 'thais@uol.com', '2026-06-19', '1992-03-27'),
(3, 'Bellingham', '2298887744', '101010101010', 'jude@england.com', '2026-08-18', '1997-04-21'),
(5, 'Yamal', '7777777777', '55877778888', 'yamal@barcelona.com', '2026-06-07', '2007-07-13'),
(10, 'Yamal', '77777777777', '5577778888', 'yamal@barcelona.com', '2026-06-07', '2007-07-13');

-- --------------------------------------------------------

--
-- Estrutura para tabela `matricula`
--

CREATE TABLE `matricula` (
  `IDmatricula` bigint(20) NOT NULL,
  `data_matricula` date DEFAULT NULL,
  `situacao` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `matricula`
--

INSERT INTO `matricula` (`IDmatricula`, `data_matricula`, `situacao`) VALUES
(1, '2026-06-12', 'regular'),
(2, '2026-08-25', 'irregular'),
(3, '2026-07-30', 'irregular');

-- --------------------------------------------------------

--
-- Estrutura para tabela `rel`
--

CREATE TABLE `rel` (
  `IDmatricula` bigint(20) NOT NULL,
  `ID` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `aluno`
--
ALTER TABLE `aluno`
  ADD PRIMARY KEY (`ID`);

--
-- Índices de tabela `matricula`
--
ALTER TABLE `matricula`
  ADD PRIMARY KEY (`IDmatricula`);

--
-- Índices de tabela `rel`
--
ALTER TABLE `rel`
  ADD PRIMARY KEY (`IDmatricula`,`ID`),
  ADD KEY `fk_rel_aluno` (`ID`);

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `rel`
--
ALTER TABLE `rel`
  ADD CONSTRAINT `fk_rel_aluno` FOREIGN KEY (`ID`) REFERENCES `aluno` (`ID`),
  ADD CONSTRAINT `fk_rel_matricula` FOREIGN KEY (`IDmatricula`) REFERENCES `matricula` (`IDmatricula`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
