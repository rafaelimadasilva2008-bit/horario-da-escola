-- 1. Criar a Base de Dados
CREATE DATABASE IF NOT EXISTS `smartime_db` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `smartime_db`;

-- 2. Limpar tabela se já existir (para evitar conflitos na primeira importação)
DROP TABLE IF EXISTS `aulas`;

-- 3. Criar a estrutura da tabela "aulas"
-- O UNIQUE KEY garante que não existam duas aulas na mesma turma, no mesmo dia e hora.
CREATE TABLE `aulas` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `turma` varchar(50) NOT NULL,
  `dia` varchar(20) NOT NULL,
  `hora` varchar(10) NOT NULL,
  `disciplina` varchar(100) NOT NULL,
  `professor` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_aula` (`turma`, `dia`, `hora`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 4. Inserir dados de exemplo (Nível IA - Sem Furos para o 10ºI)
-- Preenchimento total de Segunda a Sexta para a turma 10ºI
INSERT INTO `aulas` (`turma`, `dia`, `hora`, `disciplina`, `professor`) VALUES
-- SEGUNDA
('10ºI', 'Segunda', '08:30', 'Programação', 'Carlos Santos'),
('10ºI', 'Segunda', '09:30', 'Programação', 'Carlos Santos'),
('10ºI', 'Segunda', '10:30', 'Matemática', 'Ana Oliveira'),
('10ºI', 'Segunda', '11:30', 'Matemática', 'Ana Oliveira'),
('10ºI', 'Segunda', '14:00', 'Português', 'Fernanda Silva'),
('10ºI', 'Segunda', '15:00', 'Inglês', 'John Doe'),
('10ºI', 'Segunda', '16:00', 'TIC', 'Marta Rebelo'),
('10ºI', 'Segunda', '17:00', 'Cidadania', 'Sofia Ramos'),

-- TERÇA
('10ºI', 'Terca', '08:30', 'Sistemas Digitais', 'Ricardo Pereira'),
('10ºI', 'Terca', '09:30', 'Sistemas Digitais', 'Ricardo Pereira'),
('10ºI', 'Terca', '10:30', 'Física', 'Alberto Einstein'),
('10ºI', 'Terca', '11:30', 'Física', 'Alberto Einstein'),
('10ºI', 'Terca', '14:00', 'Educação Física', 'Bruno Ginasta'),
('10ºI', 'Terca', '15:00', 'Educação Física', 'Bruno Ginasta'),
('10ºI', 'Terca', '16:00', 'Hardware', 'Luís Hardware'),
('10ºI', 'Terca', '17:00', 'Hardware', 'Luís Hardware'),

-- QUARTA
('10ºI', 'Quarta', '08:30', 'Redes', 'Nuno Costa'),
('10ºI', 'Quarta', '09:30', 'Redes', 'Nuno Costa'),
('10ºI', 'Quarta', '10:30', 'Base de Dados', 'Sérgio SQL'),
('10ºI', 'Quarta', '11:30', 'Base de Dados', 'Sérgio SQL'),
('10ºI', 'Quarta', '14:00', 'Web Design', 'Filipa Web'),
('10ºI', 'Quarta', '15:00', 'Marketing', 'Cláudia Mkt'),
('10ºI', 'Quarta', '16:00', 'Gestão', 'Helena Gest'),
('10ºI', 'Quarta', '17:00', 'Economia', 'Mário Eco'),

-- QUINTA
('10ºI', 'Quinta', '08:30', 'Programação', 'Carlos Santos'),
('10ºI', 'Quinta', '09:30', 'Programação', 'Carlos Santos'),
('10ºI', 'Quinta', '10:30', 'Matemática', 'Ana Oliveira'),
('10ºI', 'Quinta', '11:30', 'Português', 'Fernanda Silva'),
('10ºI', 'Quinta', '14:00', 'Psicologia', 'Dra. Mente'),
('10ºI', 'Quinta', '15:00', 'Psicologia', 'Dra. Mente'),
('10ºI', 'Quinta', '16:00', 'Direito', 'Dr. Lopes'),
('10ºI', 'Quinta', '17:00', 'Direito', 'Dr. Lopes'),

-- SEXTA
('10ºI', 'Sexta', '08:30', 'Projeto PAP', 'Hélio PAP'),
('10ºI', 'Sexta', '09:30', 'Projeto PAP', 'Hélio PAP'),
('10ºI', 'Sexta', '10:30', 'Artes Visuais', 'Rita Artes'),
('10ºI', 'Sexta', '11:30', 'Artes Visuais', 'Rita Artes'),
('10ºI', 'Sexta', '14:00', 'Hardware', 'Luís Hardware'),
('10ºI', 'Sexta', '15:00', 'Redes', 'Nuno Costa'),
('10ºI', 'Sexta', '16:00', 'Inglês', 'John Doe'),
('10ºI', 'Sexta', '17:00', 'Sistemas Digitais', 'Ricardo Pereira');

COMMIT;