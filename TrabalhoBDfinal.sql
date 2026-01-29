-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema hospital
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `hospital` DEFAULT CHARACTER SET utf8 ;
USE `hospital` ;

-- -----------------------------------------------------
-- Table `hospital`.`pessoa`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `hospital`.`pessoa` (
  `idPessoa` INT NOT NULL AUTO_INCREMENT,
  `cpfPessoa` CHAR(11) NOT NULL,
  `dataNascimentoPessoa` DATE NOT NULL,
  `generoPessoa` ENUM('f', 'm') NOT NULL,
  `logradouroPessoa` VARCHAR(45) NOT NULL,
  `numeroPessoa` INT NOT NULL,
  `bairroPessoa` VARCHAR(45) NOT NULL,
  `cepPessoa` CHAR(8) NOT NULL,
  `cidadePessoa` VARCHAR(30) NOT NULL,
  `complementoPessoa` VARCHAR(45) NOT NULL,
  `estadoPessoa` CHAR(2) NOT NULL,
  `nomePessoa` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`idPessoa`),
  UNIQUE INDEX `cpfPessoa_UNIQUE` (`cpfPessoa` ASC) VISIBLE)
ENGINE = InnoDB;

-- -----------------------------------------------------
-- Table `hospital`.`funcionario`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `hospital`.`funcionario` (
  `idPessoa` INT NOT NULL,
  `salarioFuncionario` DECIMAL(8,2) NOT NULL,
  `dataAdmissaoFuncionario` DATE NOT NULL,
  `tipoFuncionario` ENUM('S', 'A', 'M', 'E', 'O') NOT NULL,
  PRIMARY KEY (`idPessoa`),
  CONSTRAINT `fk_funcionario_pessoa`
    FOREIGN KEY (`idPessoa`)
    REFERENCES `hospital`.`pessoa` (`idPessoa`)
    ON DELETE CASCADE
    ON UPDATE CASCADE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `hospital`.`enfermeiro`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `hospital`.`enfermeiro` (
  `idEnfermeiro` INT NOT NULL,
  `corenEnfermeiro` CHAR(8) NOT NULL,
  PRIMARY KEY (`idEnfermeiro`),
  UNIQUE INDEX `corenEnfermeiro_UNIQUE` (`corenEnfermeiro` ASC) VISIBLE,
  CONSTRAINT `fk_medico_funcionario1`
    FOREIGN KEY (`idEnfermeiro`)
    REFERENCES `hospital`.`funcionario` (`idPessoa`)
    ON DELETE CASCADE
    ON UPDATE CASCADE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `hospital`.`medico`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `hospital`.`medico` (
  `idMedico` INT NOT NULL,
  `crmMedico` CHAR(10) NOT NULL,
  `especialidade` VARCHAR(25) NOT NULL,
  PRIMARY KEY (`idMedico`),
  UNIQUE INDEX `crmMedico_UNIQUE` (`crmMedico` ASC) VISIBLE,
  CONSTRAINT `fk_medico_funcionario10`
    FOREIGN KEY (`idMedico`)
    REFERENCES `hospital`.`funcionario` (`idPessoa`)
    ON DELETE CASCADE
    ON UPDATE CASCADE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `hospital`.`convenio`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `hospital`.`convenio` (
  `idConvenio` INT NOT NULL AUTO_INCREMENT,
  `nomeConvenio` VARCHAR(25) NOT NULL,
  PRIMARY KEY (`idConvenio`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `hospital`.`paciente`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `hospital`.`paciente` (
  `idPaciente` INT NOT NULL,
  `idConvenio` INT NULL,
  PRIMARY KEY (`idPaciente`),
  INDEX `fk_paciente_convenio1_idx` (`idConvenio` ASC) VISIBLE,
  CONSTRAINT `fk_paciente_pessoa1`
    FOREIGN KEY (`idPaciente`)
    REFERENCES `hospital`.`pessoa` (`idPessoa`)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT `fk_paciente_convenio1`
    FOREIGN KEY (`idConvenio`)
    REFERENCES `hospital`.`convenio` (`idConvenio`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `hospital`.`beneficiosConvenio`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `hospital`.`beneficiosConvenio` (
  `idConvenio` INT NOT NULL,
  `beneficio` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`idConvenio`, `beneficio`),
  CONSTRAINT `fk_beneficiosConvenio_convenio1`
    FOREIGN KEY (`idConvenio`)
    REFERENCES `hospital`.`convenio` (`idConvenio`)
    ON DELETE CASCADE
    ON UPDATE CASCADE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `hospital`.`salasEspecializadas`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `hospital`.`salasEspecializadas` (
  `numeroSalasEspecializadas` INT NOT NULL,
  `descricaoSalasEspecializadas` VARCHAR(45) NOT NULL,
  `tipoSalasEspecializadas` ENUM('cirurgia', 'consulta', 'triagem', 'outro') NOT NULL,
  PRIMARY KEY (`numeroSalasEspecializadas`))
ENGINE = InnoDB;

-- -----------------------------------------------------
-- Table `hospital`.`equipamento`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `hospital`.`equipamento` (
  `idEquipamento` INT NOT NULL AUTO_INCREMENT,
  `nomeEquipamento` VARCHAR(45) NOT NULL,
  `numeroSalasEspecializadas` INT NOT NULL,
  PRIMARY KEY (`idEquipamento`),
  INDEX `fk_equipamento_salasEspecializadas1_idx` (`numeroSalasEspecializadas` ASC) VISIBLE,
  CONSTRAINT `fk_equipamento_salasEspecializadas1`
    FOREIGN KEY (`numeroSalasEspecializadas`)
    REFERENCES `hospital`.`salasEspecializadas` (`numeroSalasEspecializadas`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `hospital`.`cirurgia`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `hospital`.`cirurgia` (
  `idPaciente` INT NOT NULL,
  `dataHoraCirurgia` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `descricaoCirurgia` VARCHAR(45) NOT NULL,
  `numeroSalasEspecializadas` INT NOT NULL,
  PRIMARY KEY (`idPaciente`, `dataHoraCirurgia`),
  INDEX `fk_cirurgia_salasEspecializadas1_idx` (`numeroSalasEspecializadas` ASC) VISIBLE,
  INDEX `fk_cirurgia_paciente1_idx` (`idPaciente` ASC) VISIBLE,
  CONSTRAINT `fk_cirurgia_salasEspecializadas1`
    FOREIGN KEY (`numeroSalasEspecializadas`)
    REFERENCES `hospital`.`salasEspecializadas` (`numeroSalasEspecializadas`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_cirurgia_paciente1`
    FOREIGN KEY (`idPaciente`)
    REFERENCES `hospital`.`paciente` (`idPaciente`)
    ON DELETE CASCADE
    ON UPDATE CASCADE)
ENGINE = InnoDB;

-- -----------------------------------------------------
-- Table `hospital`.`consulta`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `hospital`.`consulta` (
  `idPaciente` INT NOT NULL,
  `dataHoraConsulta` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `numeroSalasEspecializadas` INT NOT NULL,
  `idMedico` INT NOT NULL,
  PRIMARY KEY (`idPaciente`, `dataHoraConsulta`),
  INDEX `fk_consulta_salasEspecializadas1_idx` (`numeroSalasEspecializadas` ASC) VISIBLE,
  INDEX `fk_consulta_paciente1_idx` (`idPaciente` ASC) VISIBLE,
  INDEX `fk_consulta_medico1_idx` (`idMedico` ASC) VISIBLE,
  CONSTRAINT `fk_consulta_salasEspecializadas1`
    FOREIGN KEY (`numeroSalasEspecializadas`)
    REFERENCES `hospital`.`salasEspecializadas` (`numeroSalasEspecializadas`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_consulta_paciente1`
    FOREIGN KEY (`idPaciente`)
    REFERENCES `hospital`.`paciente` (`idPaciente`)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT `fk_consulta_medico1`
    FOREIGN KEY (`idMedico`)
    REFERENCES `hospital`.`medico` (`idMedico`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;

-- -----------------------------------------------------
-- Table `hospital`.`triagem`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `hospital`.`triagem` (
  `idPaciente` INT NOT NULL,
  `idEnfermeiro` INT NOT NULL,
  `dataHoraTriagem` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `numeroSalasEspecializadas` INT NOT NULL,
  PRIMARY KEY (`idPaciente`, `dataHoraTriagem`),
  INDEX `fk_triagem_salasEspecializadas1_idx` (`numeroSalasEspecializadas` ASC) VISIBLE,
  INDEX `fk_triagem_paciente1_idx` (`idPaciente` ASC) VISIBLE,
  INDEX `fk_triagem_enfermeiro1_idx` (`idEnfermeiro` ASC) VISIBLE,
  CONSTRAINT `fk_triagem_salasEspecializadas1`
    FOREIGN KEY (`numeroSalasEspecializadas`)
    REFERENCES `hospital`.`salasEspecializadas` (`numeroSalasEspecializadas`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_triagem_paciente1`
    FOREIGN KEY (`idPaciente`)
    REFERENCES `hospital`.`paciente` (`idPaciente`)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT `fk_triagem_enfermeiro1`
    FOREIGN KEY (`idEnfermeiro`)
    REFERENCES `hospital`.`enfermeiro` (`idEnfermeiro`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;

-- -----------------------------------------------------
-- Table `hospital`.`medico-cirurgia`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `hospital`.`medico-cirurgia` (
  `idMedico` INT NOT NULL,
  `idPaciente` INT NOT NULL,
  `dataHoraCirurgia` DATETIME NOT NULL,
  PRIMARY KEY (`idMedico`, `idPaciente`, `dataHoraCirurgia`),
  INDEX `fk_medico-cirurgia_medico1_idx` (`idMedico` ASC) VISIBLE,
  INDEX `fk_medico-cirurgia_cirurgia1_idx` (`idPaciente` ASC, `dataHoraCirurgia` ASC) VISIBLE,
  CONSTRAINT `fk_medico-cirurgia_medico1`
    FOREIGN KEY (`idMedico`)
    REFERENCES `hospital`.`medico` (`idMedico`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_medico-cirurgia_cirurgia1`
    FOREIGN KEY (`idPaciente` , `dataHoraCirurgia`)
    REFERENCES `hospital`.`cirurgia` (`idPaciente` , `dataHoraCirurgia`)
    ON DELETE CASCADE
    ON UPDATE CASCADE)
ENGINE = InnoDB;

-- -----------------------------------------------------
-- Table `hospital`.`cirurgia-enfermeiro`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `hospital`.`cirurgia-enfermeiro` (
  `idEnfermeiro` INT NOT NULL,
  `idPaciente` INT NOT NULL,
  `dataHoraCirurgia` DATETIME NOT NULL,
  PRIMARY KEY (`idEnfermeiro`, `idPaciente`, `dataHoraCirurgia`),
  INDEX `fk_cirurgia-enfermeiro_enfermeiro1_idx` (`idEnfermeiro` ASC) VISIBLE,
  INDEX `fk_cirurgia-enfermeiro_cirurgia1_idx` (`idPaciente` ASC, `dataHoraCirurgia` ASC) VISIBLE,
  CONSTRAINT `fk_cirurgia-enfermeiro_enfermeiro1`
    FOREIGN KEY (`idEnfermeiro`)
    REFERENCES `hospital`.`enfermeiro` (`idEnfermeiro`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_cirurgia-enfermeiro_cirurgia1`
    FOREIGN KEY (`idPaciente` , `dataHoraCirurgia`)
    REFERENCES `hospital`.`cirurgia` (`idPaciente` , `dataHoraCirurgia`)
    ON DELETE CASCADE
    ON UPDATE CASCADE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `hospital`.`remedio`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `hospital`.`remedio` (
  `idRemedio` INT NOT NULL AUTO_INCREMENT,
  `nomeRemedio` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`idRemedio`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `hospital`.`prescricao`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `hospital`.`prescricao` (
  `idPaciente` INT NOT NULL,
  `dataInicioPrescricao` DATE NOT NULL,
  `dataFimPrescricao` DATE NOT NULL,
  `instrucoesPrescricao` VARCHAR(100) NOT NULL,
  `idRemedio` INT NOT NULL,
  INDEX `fk_prescricao_paciente1_idx` (`idPaciente` ASC) VISIBLE,
  PRIMARY KEY (`idPaciente`, `dataInicioPrescricao`, `idRemedio`),
  INDEX `fk_prescricao_remedio1_idx` (`idRemedio` ASC) VISIBLE,
  CONSTRAINT `fk_prescricao_paciente1`
    FOREIGN KEY (`idPaciente`)
    REFERENCES `hospital`.`paciente` (`idPaciente`)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT `fk_prescricao_remedio1`
    FOREIGN KEY (`idRemedio`)
    REFERENCES `hospital`.`remedio` (`idRemedio`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `hospital`.`leito`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `hospital`.`leito` (
  `numeroQuarto` INT NOT NULL,
  `numeroLeito` INT NOT NULL,
  PRIMARY KEY (`numeroQuarto`, `numeroLeito`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `hospital`.`internacao`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `hospital`.`internacao` (
  `idPaciente` INT NOT NULL,
  `dataHoraEntradaInternacao` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `dataHoraSaidaInternacao` DATETIME NULL,
  `numeroQuarto` INT NOT NULL,
  `numeroLeito` INT NOT NULL,
  INDEX `fk_internacao_leito1_idx` (`numeroQuarto` ASC, `numeroLeito` ASC) VISIBLE,
  INDEX `fk_internacao_paciente1_idx` (`idPaciente` ASC) VISIBLE,
  PRIMARY KEY (`dataHoraEntradaInternacao`, `idPaciente`),
  CONSTRAINT `fk_internacao_leito1`
    FOREIGN KEY (`numeroQuarto` , `numeroLeito`)
    REFERENCES `hospital`.`leito` (`numeroQuarto` , `numeroLeito`)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT `fk_internacao_paciente1`
    FOREIGN KEY (`idPaciente`)
    REFERENCES `hospital`.`paciente` (`idPaciente`)
    ON DELETE CASCADE
    ON UPDATE CASCADE)
ENGINE = InnoDB;

-- -----------------------------------------------------
-- Table `hospital`.`telefones`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `hospital`.`telefones` (
  `telefone` VARCHAR(15) NOT NULL,
  `idPessoa` INT NOT NULL,
  PRIMARY KEY (`telefone`, `idPessoa`),
  INDEX `fk_telefones_pessoa1_idx` (`idPessoa` ASC) VISIBLE,
  CONSTRAINT `fk_telefones_pessoa1`
    FOREIGN KEY (`idPessoa`)
    REFERENCES `hospital`.`pessoa` (`idPessoa`)
    ON DELETE CASCADE
    ON UPDATE CASCADE)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;

-- criando banco de dados:

INSERT INTO pessoa (idPessoa, cpfPessoa, nomePessoa, dataNascimentoPessoa, generoPessoa, logradouroPessoa, numeroPessoa, bairroPessoa, cepPessoa, cidadePessoa, complementoPessoa, estadoPessoa)
VALUES
(NULL, '98765432100', 'Marcos Vinícius Duarte', '1999-08-12','M','Rua das Palmeiras', '210', 'Centro','35400500', 'Lavras', 'Casa', 'MG'),
(NULL, '12345876911', 'Ana Cláudia Vasconcelos', '2001-03-27','F','Rua Tiradentes', '87', 'Nazaré','30140000', 'Belo Horizonte', 'Apto 302', 'MG'),
(NULL, '45678912355', 'Ewerton Ribeiro', '1992-06-05','M','Avenida Brasil', '1450', 'Copacabana','22070010', 'Rio de Janeiro', 'Apto 901', 'RJ'),
(NULL, '99887766544', 'Ronaldo Nazario de Lima', '1988-10-15','F','Rua João Pinheiro', '455', 'Centro','35500000', 'Pouso Alegre', 'Casa', 'MG'),
(NULL, '64568899001', 'Carolina Souza Ferreira', '1995-12-09','F','Rua das Flores', '12', 'Jardim Europa','01446001', 'São Paulo', 'Casa', 'SP'),
(NULL, '77889966550', 'Paulo Henrique Fonseca Duarte', '1983-02-28','M','Rua do Comércio', '77', 'Centro','29200000', 'Vitória', 'Loja 05', 'ES'),
(NULL, '14583927888', 'Juliana Pereira Greghi', '1984-02-19','F','Rua dos Operários', '155', 'Flores','27368881', 'Santos Dumont', 'Casa', 'MG'),
(NULL, '14583927899', 'Joakin Juliano Cardoso', '1984-11-19','M','Rua dos Casamenteiros', '187', 'N. S. Aparecida','27317878', 'Ijaci', 'Casa', 'MG'),
(NULL, '88739653409', 'Denilson Júnior Arandes', '1977-01-19','M','Avenida Getulio Vargas', '369', 'Lavras Novas','32575789', 'Piracicaba', 'Casa', 'SP'),
(NULL, '54583877898', 'Manuel Santos Paulista', '2005-10-21','M','Avenida Doutor Knight', '899', 'Centro','00587699', 'Santos', 'Apto 204', 'SP'),
(NULL, '21008594902', 'Peter Parker', '2003-08-10','M','Avenida Doutor Octopus', '231', 'Centro','35561778', 'Nova Lima', 'Apto 102 B', 'MG'),
(NULL, '55553855558', 'Clark Kent', '1999-02-28','M','Avenida Brainiac', '555', 'Pequena Flor','19555555', 'Vilazinha', 'Casa', 'GO'),
(NULL, '19207176890', 'João Goulart', '1969-03-20','M','Avenida Barão do Rio Branco', '16', 'Aeroporto','12955949', 'Jardins', 'Casa', 'SP'),
(NULL, '81739404040', 'Margarida Salomão', '1974-08-20','F','Avenida Halfeld', '269', 'Aeroporto','37202866', 'São Mateus', 'Casa', 'MG'),
(NULL, '32115556657', 'Bruce Wayne', '1972-02-19','M','Rua da Caverna', '1007', 'Gotham Hills','11007007', 'Gotham City', 'Mansão Wayne', 'MG'),
(NULL, '90998877665', 'Helena Barbosa Ferraz', '1990-07-14','F','Rua das Rosas', '45', 'Centro','37555000', 'Lavras', 'Casa', 'MG'),
(NULL, '81818282828', 'Ricardo Lima Torres', '1985-11-02','M','Rua Professor Mendes', '122', 'Cidade Jardim','35511222', 'Divinópolis', 'Apto 201', 'MG'),
(NULL, '30303330333', 'Marina Almeida Couto', '2000-05-09','F','Rua das Américas', '310', 'Centro','22775055', 'Rio de Janeiro', 'Casa', 'RJ'),
(NULL, '62626262626', 'Alberto Fernandes Júnior', '1978-04-01','M','Rua dos Pinheiros', '500', 'Pinheiros','05422020', 'São Paulo', 'Apto 803', 'SP'),
(NULL, '47474747474', 'Bianca Moreira Silvério', '1993-10-30','F','Rua Olavo Bilac', '29', 'Morumbi','05630000', 'São Paulo', 'Casa', 'SP'),
(NULL, '00508939581', 'Mayron Moreira Olivas', '1981-02-27','M','Rua Santo Antonio', '56', 'Vila Ester','37202856', 'Lavras', 'Casa', 'MG'),
(NULL, '11122233344', 'Lucas Andrade Moreira', '1998-01-22','M','Rua São José', '210', 'Centro','35501010', 'Lavras', 'Casa', 'MG'),
(NULL, '22233344455', 'Fernanda Oliveira Santos', '1996-04-18','F','Rua Bahia', '45', 'Funcionários','30160020', 'Belo Horizonte', 'Apto 301', 'MG'),
(NULL, '33344455566', 'Gustavo Lima Ferreira', '1987-09-30','M','Av. Paulista', '1500', 'Bela Vista','01310000', 'São Paulo', 'Apto 1507', 'SP'),
(NULL, '44455566677', 'Patrícia Mendes Carvalho', '1991-07-12','F','Rua Goiás', '88', 'Centro','79002020', 'Campo Grande', 'Casa', 'MS'),
(NULL, '55566677788', 'Rodrigo Pires Dantas', '1983-10-25','M','Av. Rio Negro', '420', 'Santo Agostinho','79005200', 'Campo Grande', 'Casa', 'MS'),
(NULL, '66677788899', 'Sara Cristina Moura', '1999-11-05','F','Rua Maranhão', '356', 'Savassi','30150000', 'Belo Horizonte', 'Apto 702', 'MG'),
(NULL, '77788899900', 'Thiago Silveira Ramos', '2001-08-15','M','Rua Ceará', '9', 'Centro','78005120', 'Cuiabá', 'Casa', 'MT'),
(NULL, '88899900011', 'Camila Ribeiro Alves', '1994-02-27','F','Rua Tiradentes', '122', 'Centro','85810150', 'Foz do Iguaçu', 'Casa', 'PR'),
(NULL, '99900011122', 'Jorge Alberto Santos', '1980-12-29','M','Rua Harmonia', '500', 'Vila Madalena','05435010', 'São Paulo', 'Apto 11', 'SP'),
(NULL, '12121212121', 'Renata Gomes Machado', '2002-05-16','F','Rua Amazonas', '32', 'Centro','69005000', 'Manaus', 'Casa', 'AM'),
(NULL, '23232323232', 'Daniel Sousa Nogueira', '1993-06-02','M','Rua Pernambuco', '210', 'Centro','69020100', 'Manaus', 'Casa', 'AM'),
(NULL, '34343434343', 'Isabella Figueiredo Lima', '1997-09-19','F','Rua das Laranjeiras', '870', 'Laranjeiras','22240000', 'Rio de Janeiro', 'Apto 303', 'RJ'),
(NULL, '45454545454', 'Hugo Martins Paiva', '1986-01-08','M','Av. Atlântica', '4000', 'Copacabana','22070000', 'Rio de Janeiro', 'Apto 101', 'RJ'),
(NULL, '56565656565', 'Clara Vasconcelos Teixeira', '2004-03-30','F','Rua Ouro Preto', '412', 'Santa Efigênia','30170010', 'Belo Horizonte', 'Casa', 'MG'),
(NULL, '67676767676', 'Maurício Antunes Braga', '1975-11-11','M','Rua Padre Feijó', '98', 'Centro','88015000', 'Florianópolis', 'Casa', 'SC'),
(NULL, '78787878787', 'Paula Cristina Rocha', '1989-07-21','F','Rua das Acácias', '175', 'Centro','88025010', 'Florianópolis', 'Apto 504', 'SC'),
(NULL, '89898989898', 'Ricardo Tavares Monteiro', '1990-10-10','M','Rua XV de Novembro', '1510', 'Centro','80020000', 'Curitiba', 'Casa', 'PR'),
(NULL, '90919191919', 'Larissa Souza Queiroz', '1998-04-09','F','Rua Barão do Rio Branco', '44', 'Centro','80010020', 'Curitiba', 'Apto 902', 'PR'),
(NULL, '12312312399', 'Henrique Carvalho Batista', '1982-06-14','M','Av. Santos Dumont', '600', 'Aldeota','60150000', 'Fortaleza', 'Casa', 'CE'),
(NULL, '32132132188', 'Amanda Torres Pinheiro', '1996-01-23','F','Rua das Acácias', '211', 'Meireles','60160000', 'Fortaleza', 'Apto 608', 'CE');

-- TELEFONES
-- TELEFONES ( 2 tem 2 telefones)
INSERT INTO telefones (telefone, idPessoa)
VALUES
('(32) 3478-9001', 01),
('(31) 98452-6677', 11),
('(62) 99128-4477', 11),
('(11) 95541-8822', 12),
('(32) 98877-2341', 14),
('(31) 99912-5544', 15),
('(35) 99123-4412', 16),
('(31) 3498-2211', 17),
('(21) 99112-8899', 18),
('(11) 97878-5566', 19),
('(11) 3478-9001', 20),
('(35) 99745-8877', 21);


-- CONVENIOS
INSERT INTO convenio (idConvenio, nomeConvenio)
VALUES
(01, 'SantaCasa-Saude'),
(02, 'PremiumCare'),
(03, 'VidaMais-Bronze'),
(04, 'SaudeVital-Prime');


-- BENEFICIOS CONVENIO
INSERT INTO beneficiosConvenio (idConvenio, beneficio)
VALUES
(01, 'Atendimento odontológico'),
(02, 'Fisioterapia e reabilitação'),
(03, 'Exames laboratoriais completos'),
(04, 'Consulta com especialistas sem coparticipação'),
(03, 'Cobertura internacional emergencial'),
(04, 'Vacinação anual gratuita'),
(04, 'Atendimento psicológico'),
(01, 'Telemedicina 24h'),
(02, 'Check-up anual completo'),
(03, 'Descontos em farmácias credenciadas'),
(04, 'Acompanhamento nutricional'),
(02, 'Cirurgias eletivas incluídas');

-- SALAS-ESPECIALIZADAS
INSERT INTO salasEspecializadas (numeroSalasEspecializadas, descricaoSalasEspecializadas, tipoSalasEspecializadas)
VALUES
(840, 'Sala de curativos', 'triagem'),
(850, 'Sala de observação infantil', 'consulta'),
(860, 'Sala de exames laboratoriais', 'outro'),
(870, 'Sala de ultrassom', 'outro'),
(880, 'Sala de raio-x', 'outro'),
(890, 'Sala de procedimentos rápidos', 'outro'),
(900, 'Sala de vacinação', 'triagem'),
(910, 'Sala de atendimento cardiológico', 'consulta'),
(920, 'Sala de atendimento psicológico', 'consulta'),
(930, 'Sala de pequenas cirurgias', 'cirurgia'),
(940, 'Sala de esterilização', 'outro'),
(950, 'Sala de emergência', 'outro');

-- EQUIPAMENTO
INSERT INTO equipamento (idEquipamento, nomeEquipamento, numeroSalasEspecializadas)
VALUES
(22, 'Kit de Curativos', 840),
(23, 'Monitor Cardíaco', 910),
(24, 'Ultrassom Portátil', 870),
(25, 'Aparelho de Raio-X Digital', 880),
(26, 'Centrífuga Laboratorial', 860),
(27, 'Geladeira para Vacinas', 900),
(28, 'Desfibrilador', 950),
(29, 'Mesa Cirúrgica', 930),
(30, 'Autoclave', 940),
(32, 'Carrinho de Emergência', 950);

-- PACIENTE
INSERT INTO paciente (idPaciente, idConvenio)
VALUES
(33,01),
(14,01),
(18,03),
(23,04),
(05,NULL),
(20,02),
(10,01),
(28,04),
(17,03),
(12,01),
(27,01),
(19,02),
(16,03),
(37,NULL),
(06,02),
(08,02),
(09,01),
(25,03),
(34,04),
(40,NULL);

-- LEITO
INSERT INTO leito (numeroQuarto, numeroLeito)
VALUES
(111,01),
(111,02),
(111,03),
(222,01),
(222,02),
(222,03),
(333,01),
(333,02),
(333,03);

-- INTERNACAO
INSERT INTO internacao (idPaciente, dataHoraEntradaInternacao, dataHoraSaidaInternacao, numeroQuarto, numeroLeito)
VALUES
(33,'2019-03-12 08:10:00','2019-03-13 10:45:00',111,01),
(14,'2019-11-22 14:55:00','2019-11-24 09:20:00',111,02),
(18,'2020-02-05 06:40:00','2020-02-06 11:50:00',111,03),
(23,'2020-07-19 19:30:00','2020-07-21 08:15:00',222,01),
(05,'2021-01-10 05:25:00','2021-01-11 12:42:00',222,02),
(06,'2021-06-14 13:12:00','2021-06-16 07:55:00',222,03),
(10,'2021-12-02 23:40:00','2021-12-04 09:10:00',333,01),
(28,'2022-03-27 07:22:00','2022-03-28 15:00:00',333,02),
(17,'2022-08-09 16:55:00','2022-08-10 11:37:00',333,03),
(12,'2023-04-15 09:18:00','2023-04-16 13:44:00',111,01),
(27,'2023-07-01 11:33:00','2023-07-02 12:20:00',111,02),
(19,'2023-11-06 12:55:00','2023-11-08 08:29:00',111,03),
(16,'2024-02-18 04:57:00','2024-02-19 09:41:00',222,01),
(37,'2024-06-25 18:22:00',NULL,222,02),
(06,'2024-10-11 14:29:00','2024-10-13 06:55:00',333,01),
(08,'2025-01-20 21:44:00',NULL,333,02),
(09,'2025-03-03 23:15:00',NULL,333,03);

-- FUNCIONARIO
INSERT INTO funcionario (idPessoa, salarioFuncionario, dataAdmissaoFuncionario, tipoFuncionario)
VALUES
(11, 8200.00, '2023-02-10', 'M'),
(26, 2500.50, '2021-08-14', 'A'),
(29, 1160.10, '2022-03-30', 'E'),
(30, 9800.00, '2020-12-01', 'M'),
(31, 2500.50, '2023-07-22', 'S'),
(32, 2500.50, '2021-05-19', 'A'),
(15, 1160.10, '2022-09-12', 'E'),
(35, 8900.00, '2023-04-17', 'M'),
(36, 2500.50, '2020-11-30', 'S'),
(21, 1160.10, '2022-02-05', 'E'),
(39, 2500.50, '2023-06-01', 'A'),
(02, 2500.50, '2022-10-11', 'S'),
(01, 30000.00, '2024-01-19', 'A'),
(03, 30000.00, '2018-12-02', 'A'),
(04, 15390.00, '2019-01-21', 'M'),
(41, 9300.00, '2025-01-18', 'M'),
(07, 3500.00, '2020-10-20', 'S'),
(22, 2780.00, '2022-10-28', 'E'),
(13, 1350.00, '2025-05-15', 'S'),
(24, 16000.00, '2019-07-29', 'M'),
(38, 1870.00, '2024-08-29', 'S');

-- MEDICO
INSERT INTO medico (idMedico, crmMedico, especialidade)
VALUES
(11,'876578','cirurgia'),
(30,'998754','cardiologista'),
(35,'125674','ginecologista'),
(04, '334455', 'psiquiatria'),
(41, '778899', 'neurologia'),
(24, '112233', 'pediatria');

-- ENFERMEIRO
INSERT INTO enfermeiro (idEnfermeiro, corenEnfermeiro)
VALUES
(29,2135609),
(15,3214560),
(21,7042315),
(22,2445612);

-- TRIAGEM
INSERT INTO triagem (idPaciente,idEnfermeiro,dataHoraTriagem,numeroSalasEspecializadas)
VALUES
(33,29,'2024-11-20 14:14:00',840),
(23,15,'2020-11-20 14:30:00',840),
(08,21,'2021-11-22 10:10:00',840),
(06,21,'2023-11-20 13:20:00',840),
(09,22,'2022-11-23 15:50:00',840);

-- CONSULTA
INSERT INTO consulta (idPaciente, dataHoraConsulta, numeroSalasEspecializadas, idMedico)
VALUES
(33,'2025-11-25 08:20:00',850,24),
(14,'2025-11-25 09:00:00',910,30),
(18,'2020-07-25 10:10:00',920,41),
(23,'2022-09-18 11:30:00',850,24),
(05,'2025-11-26 14:00:00',920,35),
(20,'2022-11-27 08:45:00',910,11),
(10,'2025-11-27 10:30:00',850,24),
(28,'2024-02-14 13:15:00',920,41),
(17,'2025-11-28 15:40:00',910,30),
(12,'2025-11-28 16:20:00',850,24);


-- REMEDIO
INSERT INTO remedio (idRemedio, nomeRemedio)
VALUES
(101, 'Amoxicilina 500mg'),
(102, 'Ibuprofeno 400mg'),
(103, 'Lorazepam'),
(104, 'Omeprazol 20mg'),
(105, 'Cefalexina 500mg');

-- REMEDIO-PRESCRICAO
INSERT INTO prescricao (idRemedio, idPaciente, dataInicioPrescricao, dataFimPrescricao, instrucoesPrescricao)
VALUES
(101, 14, '2025-11-25', '2025-12-05', 'Tomar 1 comprimido ao dia após o café da manhã'),
(102, 18, '2020-07-25', '2020-08-05', 'Tomar 1 comprimido a cada 8 horas'),
(103, 20, '2022-11-27', '2022-12-10', 'Tomar à noite conforme orientação médica'),
(104, 23, '2022-09-18', '2022-09-28', 'Tomar 1 cápsula antes do almoço'),
(105, 27, '2023-11-30', '2023-12-15', 'Tomar 1 comprimido a cada 12 horas'),
(102, 28, '2024-02-14', '2024-02-25', 'Tomar após as refeições'),
(104, 33, '2025-11-25', '2025-12-05', 'Tomar 1 cápsula por dia'),
(105, 37, '2025-01-19', '2025-01-30', 'Uso contínuo conforme orientação médica'),
(101, 40, '2025-03-22', '2025-04-01', 'Tomar 1 comprimido pela manhã'),
(103, 12, '2025-11-28', '2025-12-08', 'Tomar antes de dormir');

-- CIRURGIA
INSERT INTO cirurgia (idPaciente, dataHoraCirurgia, descricaoCirurgia, numeroSalasEspecializadas)
VALUES
(14, '2025-09-10 07:40:00', 'Apendicectomia', 930),
(18, '2025-09-12 10:15:00', 'Retirada de Cisto', 930),
(23, '2025-09-15 13:05:00', 'Correção de Desvio de Septo', 930),
(27, '2025-09-18 15:50:00', 'Remoção de Lipoma', 930),
(33, '2025-09-21 09:30:00', 'Cirurgia de Pequena Fratura', 930);

-- CIRURGIA-ENFERMEIRO
INSERT INTO `cirurgia-enfermeiro` (idEnfermeiro, idPaciente, dataHoraCirurgia)
VALUES
(29, 14, '2025-09-10 07:40:00'),
(15, 18, '2025-09-12 10:15:00'),
(21, 23, '2025-09-15 13:05:00'),
(22, 27, '2025-09-18 15:50:00'),
(29, 33, '2025-09-21 09:30:00');

-- MEDICO-CIRURGIA
INSERT INTO `medico-cirurgia` (idMedico, idPaciente, dataHoraCirurgia)
VALUES
(11, 14, '2025-09-10 07:40:00'),
(04, 18, '2025-09-12 10:15:00'),
(04, 23, '2025-09-15 13:05:00'),
(41, 27, '2025-09-18 15:50:00'),
(35, 33, '2025-09-21 09:30:00');



-- Aqui começam as questões:
-- ------------------------------------------------------------------------------------------------------------
-- Letra b: Exemplos de alteração da tabela

-- Criando tabela pra depois alterá-la:
CREATE TABLE IF NOT EXISTS `hospital`.`equipamentos-especializados` (
  `idEquipamento` INT NOT NULL AUTO_INCREMENT,
  `nomeEquipamento` VARCHAR(30) NOT NULL,
  `descricao` VARCHAR(60) NULL,
  `dataAquisicao` DATE NULL,
  PRIMARY KEY (`idEquipamento`)
)
ENGINE = InnoDB;

ALTER TABLE `equipamentos-especializados`
ADD COLUMN `status` ENUM('Ativo', 'Em manutenção', 'Inoperante')  DEFAULT 'Ativo';

ALTER TABLE `equipamentos-especializados`
DROP COLUMN descricao;

ALTER TABLE `equipamentos-especializados`
DROP COLUMN nomeEquipamento;
-- -------------------------------------------------------------------------------------------------------------
-- -------------------------------------------------------------------------------------------------------------

-- Letra c: Exemplos de inserções de dados em cada uma das tabelas
-- PESSOA
INSERT INTO pessoa (idPessoa, cpfPessoa, nomePessoa, dataNascimentoPessoa, generoPessoa, logradouroPessoa, numeroPessoa, bairroPessoa, cepPessoa, cidadePessoa, complementoPessoa, estadoPessoa)
VALUES
(NULL,'90111222334','Caio Henrique Duarte','1998-03-14','M','Rua das Acácias',112,'Centro','37200100','Lavras','Apto 202','MG'),
(NULL,'77889900112','Maria Eduarda Campos','2000-12-09','F','Avenida Brasil',900,'Jardim Glória','30140070','Belo Horizonte','Casa','MG'),
(NULL,'66554477889','Thiago Moreira Souza','1995-07-22','M','Rua do Carmo',55,'Nova Lavras','37200210','Lavras','Fundos','MG'),
(NULL,'11223344991','Juliana Pereira Lemos','2003-01-30','F','Rua São Sebastião',760,'Alto da Boa Vista','39401000','Montes Claros','Apto 301','MG'),
(NULL,'33445566700','Leonardo Alves Ferreira','1999-11-10','M','Rua Amazonas',388,'Centro','35500110','Divinópolis','Casa 1','MG'),
(NULL,'55001122334','Larissa Viviane Gomes','1997-04-05','F','Rua do Sol',14,'Cruzeiro','30110120','Belo Horizonte','Bloco A','MG'),
(NULL,'88997766554','Rafael Barros Oliveira','1986-09-28','M','Rua Paraíso',909,'Jardim Europa','37540090','Varginha','Casa','MG'),
(NULL,'22113344550','Joao Vitor Mané da Silva','2004-05-04','F','Rua da Matriz',402,'Antares','39400000','Montes Claros','Apto 203','MG'),
(NULL,'55443322119','Karyna Krubusli','1940-03-02','M','Rua Venezuela',77,'Cruzeiro','30110120','Belo Horizonte','Cobertura','MG'),
(NULL,'77889911223','Livona Aparacida','1913-10-16','F','Rua Ipê Amarelo',912,'Jardim Primavera','35500000','Divinópolis','Casa 1','MG'),
(NULL,'99001254789','Otávio Mendes Faria','2002-08-11','M','Rua Boa Vista',210,'Jardim das Oliveiras','37130000','Alfenas','Fundos','MG'),
(NULL,'12398745600','Aline Costa Ribeiro','1994-02-07','F','Avenida Tiradentes',1220,'Centro','37701000','Poços de Caldas','Apto 504','MG'),
(NULL,'77553322110','Mateus Vinícius Ramos','1989-06-18','M','Rua Bela Vista',66,'Jardim Santana','39400330','Montes Claros','Casa','MG'),
(NULL,'44662211990','Elisa Moura Diniz','2001-10-01','F','Rua do Ipê','733','Nova Lavras','37200240','Lavras','Bloco C, Apto 301','MG'),
(NULL,'66770022119','Fernando Lucas Prates','1990-12-25','M','Avenida Paulista',1300,'Centro','30130003','Belo Horizonte','Sala 5','MG'),
(NULL,'11882233445','Bruno César Machado','1996-05-19','M','Rua das Violetas',480,'Jardim Europa','37540110','Varginha','Casa','MG'),
(NULL,'55009988776','Isabela Nunes Ferreira','1992-09-03','F','Avenida Santos Dumont',1500,'Centro','39401120','Montes Claros','Apto 804','MG'),
(NULL,'77221133490','Gustavo Almeida Porto','1987-01-27','M','Rua Padre João','220','Centro','37130050','Alfenas','Fundos','MG'),
(NULL,'33114455998','Camila Rafaela Dias','2005-06-14','F','Rua Rio Grande do Sul',77,'Nova Lavras','37200440','Lavras','Casa 2','MG'),
(NULL,'99881122330','Eduardo Ângelo Corrêa','1998-04-29','M','Avenida JK',990,'Savassi','30150330','Belo Horizonte','Apto 1502','MG'),
(NULL,'11294578320','Letícia Mourão Andrade','1997-11-02','F','Rua das Limeiras',155,'Jardim Panorama','35501220','Divinópolis','Apto 204','MG'),
(NULL,'77985412033','Diego César Fontes','1984-08-19','M','Avenida do Contorno',4120,'Savassi','30110050','Belo Horizonte','Casa','MG'),
(NULL,'66451289377','Marcela Duarte Fontana','2000-03-15','F','Rua Ouro Negro',88,'Centro','37704510','Poços de Caldas','Fundos','MG'),
(NULL,'99012377412','André Luiz Peixoto','1992-12-01','M','Rua Projetada 12',520,'Jardim Alvorada','39401800','Montes Claros','Casa 3','MG'),
(NULL,'44598123309','Sofia Helena Barcellos','1999-09-27','F','Rua Dom Pedro II',301,'Centro','37200510','Lavras','Apto 701','MG'),
(NULL, '12345678901', 'Ana Paula Silva', '1990-05-15', 'F', 'Rua das Oliveiras', '100', 'Jardim Florido', '01234567', 'São Paulo', 'Apto 101', 'SP'),
(NULL, '23456789012', 'Bruno Correia Lima', '1985-11-20', 'M', 'Avenida Principal', '1500', 'Centro', '90100010', 'Porto Alegre', 'Sala 203', 'RS'),
(NULL, '34567890123', 'Angela Mendes Ziegler', '2001-08-03', 'F', 'Travessa dos Coqueiros', '25', 'Ponta Verde', '57035000', 'Maceió', 'Casa', 'AL'),
(NULL, '45678901234', 'Daniel Ribeiro Santos', '1976-02-14', 'M', 'Rua da Amizade', '45', 'Boa Viagem', '51020000', 'Recife', 'Casa', 'PE'),
(NULL, '56789012345', 'Elenice Pereira Costa', '1995-09-29', 'F', 'Avenida Rio Branco', '300', 'Santo Antônio', '29010900', 'Vitória', 'Edifício Comercial', 'ES'),
(NULL, '67890123456', 'Fábio Souza Almeida', '1988-04-10', 'M', 'Estrada do Forte', '12', 'Jurerê Internacional', '88053600', 'Florianópolis', 'Lote 01', 'SC');

-- TELEFONES
INSERT INTO telefones (telefone, idPessoa)
VALUES
('(11) 3426-1284', 42),
('(21) 9911-4288', 45),
('(19) 3416-3284', 72),
('(33) 9823-5234', 56),
('(11) 3121-4284', 56),
('(35) 3593-3284', 19),
('(21) 9943-9284', 49),
('(11) 9982-9284', 68),
('(35) 9183-1114', 70),
('(32) 9191-1224', 69);

-- CONVENIO
INSERT INTO convenio (idConvenio, nomeConvenio)
VALUES
(05, 'MedFayer-Beauty'),
(06, 'MedFayer-Basic'),
(07, 'AncaMed'),
(08,'MedFayer-Senior'),
(09,'MedFayer-Origins'),
(10, 'VilmaMed-Plus'),
(11, 'MedFayer-Premium'),
(12,'Unimed');

-- BENEFICIOS CONVENIO
INSERT INTO beneficiosConvenio (idConvenio, beneficio)
VALUES
(12, 'Tramento geral'),
(05, 'Tratamento básico'),
(06, 'Tratamento especializado'),
(09,'Tramento geral e remédios'),
(07,'Tratamento plus'),
(08, 'Tratamento especializado'),
(11, 'Tratamento premium');

-- SALAS-ESPECIALIZADAS
INSERT INTO salasEspecializadas (numeroSalasEspecializadas, descricaoSalasEspecializadas, tipoSalasEspecializadas)
VALUES
(810,'Sala de cirugia','cirurgia'),
(820,'Sala de consulta idosos','consulta'),
(830,'Sala de consulta adultos','consulta'),
(500,'Sala de triagem','triagem'),
(510,'Sala de espera','outro'),
(220,'Almoxarife','outro');

-- EQUIPAMENTO
INSERT INTO equipamento (idEquipamento, nomeEquipamento, numeroSalasEspecializadas)
VALUES
(11,'Bisturi',810),
(12,'Aparelho de endoscopia',810),
(13,'Tubo de oxigenio',810),
(14,'Respirador',810),
(15,'Vassoura',220),
(16,'Balança Digital',500),
(17,'Balança',510),
(18,'Lanterna',820),
(19,'Maca Media',830),
(20,'Estetoscopio',830),
(21,'Maca Grande',820);

-- mudar a partir daqui (pessoas nessa insercao devido ao auto-incremento começam com idPessoa = 42)
-- PACIENTE
INSERT INTO paciente (idPaciente, idConvenio)
VALUES
(42,07),
(43,06),
(44,01),
(47,05),
(46,04),
(45,03),
(48,02),
(49,01),
(50,NULL),
(51,06),
(52,05);

-- LEITO
INSERT INTO leito (numeroQuarto, numeroLeito)
VALUES
(444,01),
(444,02),
(444,03),
(555,01),
(555,02),
(555,03),
(666,01),
(666,02),
(666,03);

INSERT INTO internacao (idPaciente, dataHoraEntradaInternacao, dataHoraSaidaInternacao, numeroQuarto, numeroLeito)
VALUES
(42,'2025-10-20 11:22:20', '2025-10-21 08:24:10',444,01),
(43,'2025-10-21 11:10:00', '2025-10-22 09:20:10',444,02),
(51,'2025-10-24 09:05:00', '2025-10-26 14:24:05',444,03),
(46,'2025-10-20 11:22:00', NULL,555,01),
(48,'2025-10-20 11:00:20', NULL,555,02),
(47,'2025-10-20 11:01:00', NULL,555,03);

-- FUNCIONARIO
INSERT INTO funcionario (idPessoa, salarioFuncionario, dataAdmissaoFuncionario, tipoFuncionario)
VALUES
(53,15000,'2024-11-10','M'),
(54,9000,'2021-12-03','M'),
(55,9500,'2022-08-10','M'),
(56,5000.25,'2022-08-15','M'),
(57,9520.80,'2022-01-10','M'),
(58,1160.10,'2021-07-11','E'),
(59,1160.10,'2022-10-03','E'),
(60,1160.10,'2021-03-12','E'),
(61,1160.10,'2022-10-18','E'),
(62,1160.10,'2021-12-03','E'),
(63,2500.50,'2023-10-09','A'),
(64,2500.50,'2021-10-21','A'),
(65,2500.50,'2023-11-04','A'),
(66,2500.50,'2021-09-10','S'),
(67,2500.50,'2021-11-11','S'),
(68, 2500.50, '2021-09-10', 'S'),
(69, 2500.50, '2021-11-11', 'E'),
(70, 12000.00, '2020-05-20', 'M'),
(71, 1160.10, '2023-01-15', 'E'),
(72, 15000.00, '2024-03-01', 'M');

-- MEDICO
INSERT INTO medico (idMedico, crmMedico, especialidade)
VALUES
(53,'293239','cirurgia'),
(54,'829831','cardiologista'),
(55,'213983','ginecologista'),
(56,'893282','clinico-geral'),
(57,'192111','cirurgia'),
(70,'123999', 'oftamologista'),
(72,'882341', 'obstreta');

-- ENFERMEIRO
INSERT INTO enfermeiro (idEnfermeiro, corenEnfermeiro)
VALUES
(71,1234567),
(69,7654321),
(58,9876543),
(59,3456789),
(60,1120304),
(61,1234780),
(62,8891231);

-- TRIAGEM
INSERT INTO triagem (idPaciente,idEnfermeiro,dataHoraTriagem,numeroSalasEspecializadas)
VALUES
(46,71,'2025-11-20 13:14:00',500),
(47,69,'2025-11-20 14:10:00',500),
(48,58,'2025-11-21 09:00:00',500),
(49,59,'2025-11-21 10:20:00',500),
(50,60,'2025-11-22 15:50:00',500);

-- CONSULTA
INSERT INTO consulta (idPaciente,dataHoraConsulta,numeroSalasEspecializadas,idMedico)
VALUES
(46,'2025-11-20 13:30:00',830,11),
(47,'2025-11-20 14:20:00',830,30),
(48,'2025-11-21 09:15:00',830,53),
(49,'2025-11-21 10:30:00',820,54),
(50,'2025-11-22 16:10:00',820,24);

-- REMEDIO
INSERT INTO remedio (idRemedio,nomeRemedio)
VALUES
(22,"Clonazepiana-Furantoina"),
(33,"Trobiolina"),
(44,"Nitrofurantoina"),
(55,"Fayerzol"),
(77,"Dipirona");

-- REMEDIO-PRESCRICAO
INSERT INTO prescricao (idRemedio, idPaciente, dataInicioPrescricao, dataFimPrescricao, instrucoesPrescricao)
VALUES
(22, 46, '2025-11-20', '2025-11-30', 'Tomar 1 comprimido ao dia'),
(33, 47, '2025-11-21', '2025-12-01', 'Tomar 1 comprimido a cada 12 horas'),
(44, 48, '2025-11-22', '2025-12-02', 'Tomar após as refeições'),
(55, 49, '2025-11-23', '2025-12-03', 'Tomar conforme orientação médica'),
(77, 50, '2025-11-24', '2025-12-04', 'Tomar 1 cápsula antes de dormir');

-- CIRURGIA
INSERT INTO cirurgia (idPaciente,dataHoraCirurgia,descricaoCirurgia, numeroSalasEspecializadas)
VALUES
(42,'2025-10-22 08:20:10','Bariatrica',810),
(43,'2025-10-25 09:00:10','Vasectomia',810),
(44,'2025-10-26 14:00:05','Lipoaspiracao',810),
(45,'2025-10-27 14:50:05','Cirurgia de Hérnia',810),
(46,'2025-10-28 13:05:05','Cirurgia de Catarata',810);


-- CIRURGIA-ENFERMEIRO
INSERT INTO `cirurgia-enfermeiro` (idEnfermeiro,idPaciente,dataHoraCirurgia)
VALUES
(58,42,'2025-10-22 08:20:10'),
(59,43,'2025-10-25 09:00:10'),
(60,44,'2025-10-26 14:00:05'),
(61,45,'2025-10-27 14:50:05'),
(62,46,'2025-10-28 13:05:05');

-- MEDICO-CIRURGIA
INSERT INTO `medico-cirurgia` (idMedico,idPaciente,dataHoraCirurgia)
VALUES
(53,42,'2025-10-22 08:20:10'),
(54,43,'2025-10-25 09:00:10'),
(55,44,'2025-10-26 14:00:05'),
(56,45,'2025-10-27 14:50:05'),
(57,46,'2025-10-28 13:05:05');

-- end c
-- ----------------------------------------------------------------------------------------------------------------------------------------
-- Letra d: Exemplos de modificacoes de dados em 5 tab
-- Aumenta o salário em 10% dos médicos cardiologistas.

SET SQL_SAFE_UPDATES = 0;
UPDATE funcionario
SET salarioFuncionario = salarioFuncionario * 1.1
WHERE idPessoa in (select idMedico from medico where especialidade = 'cardiologista');
SET SQL_SAFE_UPDATES = 1;

-- Modifica o número da sala de triagem que anteriormente era 500 para 400
SET SQL_SAFE_UPDATES = 0;
UPDATE triagem
SET numeroSalasEspecializadas = 400
WHERE numeroSalasEspecializadas = 500;
SET SQL_SAFE_UPDATES = 1;
-- ERRO: Bloqueio ON UPDATE

-- Troca o convênio do paciente de id 33
SET SQL_SAFE_UPDATES = 0;
UPDATE paciente
SET idConvenio = 07
WHERE idPaciente = 33;
SET SQL_SAFE_UPDATES = 1;

SELECT * FROM paciente
WHERE idPaciente = 33;

-- Atualiza o tipo da sala de número 220 para consulta
SET SQL_SAFE_UPDATES = 0;
UPDATE salasEspecializadas
SET  tipoSalasEspecializadas = 'consulta'
WHERE numeroSalasEspecializadas = 220;
SET SQL_SAFE_UPDATES = 1;

-- troca a descricao da sala
SET SQL_SAFE_UPDATES = 0;
UPDATE salasEspecializadas
SET  descricaoSalasEspecializadas = 'consultorio'
WHERE numeroSalasEspecializadas = 220;
SET SQL_SAFE_UPDATES = 1;

-- Atualiza o número de telefone 3426-1284 da pessoa de cpf 90111222334 para o novo número 3592345678
SET SQL_SAFE_UPDATES = 0;
UPDATE telefones
SET telefone = '(35) 9234-5678'
WHERE telefone = '(11) 3426-1284' AND idPessoa = (SELECT idPessoa
FROM pessoa
WHERE cpfPessoa = '90111222334'
);
SET SQL_SAFE_UPDATES = 1;

-- ----------------------------------------------------------------------------------------------------------------------------------------------
-- Letra e: Exemplos de exclusão de dados;
-- Remove todos os convênios que não estejam sendo utilizados por pacientes
SELECT * FROM convenio;
SET SQL_SAFE_UPDATES = 0;
DELETE FROM convenio
WHERE idConvenio NOT IN (SELECT idConvenio FROM paciente);

Select * from convenio;


-- Exclui os funcionários que tenham salário maior do que 2000 reais
DELETE FROM funcionario
WHERE salarioFuncionario > 2000;
-- ERRO: Bloqueio ON DELETE

-- Deleta todos os equipamentos que estejam marcados como pertencentes a sala 1 e sejam bisturi
DELETE FROM equipamento
WHERE numeroSalasEspecializadas = 1 AND nomeEquipamento = 'Bisturi';

-- Remove os leitos que tenham como quarto o de número 104
DELETE FROM leito
WHERE numeroQuarto = '104';

-- Deleta os médicos cuja especialidade seja clínico geral
DELETE FROM medico
WHERE especialidade = 'ginecologista';
-- ERRO: Bloqueio ON DELETE

SET SQL_SAFE_UPDATES = 1;
-- ----------------------------------------------------------------------------------------------------------------------------------------------
-- Letra F: Exemplos de, pelo menos, 12 consultas;

-- f1 e f2
-- Informa os telefones e o respectivo Cpf dos pacientes que moram em São Paulo e possuem telefone cadastrado
SELECT telefone, CpfPessoa
FROM telefones t NATURAL JOIN pessoa P
WHERE P.estadoPessoa = 'SP';

-- Descobre convenios que não prestam serviço a nenhum paciente
SELECT C.nomeConvenio
FROM paciente A RIGHT OUTER JOIN convenio C ON A.idConvenio = C.idConvenio
WHERE A.idpaciente IS NULL;

-- f3 e f4
-- Consulta os estados das pessoas presentes no banco de dados e faz a contagem de quantos indivíduos cada um possui
SELECT estadoPessoa, COUNT(idPessoa) AS totalPessoas
FROM pessoa
GROUP BY estadoPessoa;

-- Consulta os tipos de funcionário e realiza uma média de salários de cada tipo, o que é exposto em ordem decrescente
SELECT tipoFuncionario, ROUND (AVG(salarioFuncionario),2) AS salarioMedio
FROM funcionario
GROUP BY tipoFuncionario
ORDER BY salarioMedio DESC;

-- f5 e f6
-- Tipos de funcionários que tem a média salarial maior que 3.000 ordenados pela média salarial
SELECT tipoFuncionario, COUNT(*) AS qtdeFuncs, ROUND (AVG(salarioFuncionario),2) AS salarioMedio
FROM funcionario
GROUP BY tipoFuncionario
HAVING salarioMedio > 3000
ORDER BY salarioMedio;

-- Pacientes atendidos entre os dias 20/11/2025 e 29/11/2025 pelos médico de id 24 ou pelo enfermeiro de id 69

SELECT P.idPaciente
FROM paciente P NATURAL JOIN consulta C
WHERE C.idMedico = 24 AND C.dataHoraConsulta BETWEEN '2025-11-20 00:00:00' AND '2025-11-29 23:59:00'
UNION
SELECT P.idPaciente
FROM paciente P NATURAL JOIN triagem T
WHERE T.idEnfermeiro = 69 AND T.dataHoraTriagem BETWEEN '2025-11-20 00:00:00' AND '2025-11-29 23:59:00';

-- f7 e f8
-- Seleciona todas as consultas nas quais o médico responsável não aparece na tabela
-- `medico-cirurgia`

SELECT *
FROM consulta
WHERE idMedico NOT IN (SELECT idMedico FROM `medico-cirurgia`);

-- Seleciona os nomes dos convênios com segundo char 'n' ou 'e'
SELECT nomeConvenio
FROM convenio
WHERE nomeConvenio LIKE '_n%' OR nomeConvenio LIKE '_e%';

-- f9 e f10
-- Retorna o cpf de todos os pacientes que não possuem um convênio no hospital
SELECT cpfPessoa FROM pessoa P JOIN (SELECT idPaciente FROM paciente WHERE idConvenio IS NULL) Q ON P.idPessoa = Q.idPaciente;

-- Seleciona todos os funcionarios que não são médicos, mas que ganham mais que algum médico, recupera o seus ids e salários
SELECT idPessoa, salarioFuncionario
FROM funcionario
WHERE salarioFuncionario >SOME (SELECT salarioFuncionario FROM funcionario WHERE tipoFuncionario = 'M') AND tipoFuncionario != 'M';

-- f11 e f12
-- Seleciona o nome e salário do funcionário que trabalha há mais tempo no hospital
SELECT
    p.nomePessoa AS NomeFuncionario,
    f.dataAdmissaoFuncionario AS DataAdmissao
FROM
    hospital.pessoa p
JOIN
    hospital.funcionario f ON p.idPessoa = f.idPessoa
WHERE
    f.dataAdmissaoFuncionario <= ALL (
        SELECT
            dataAdmissaoFuncionario
        FROM
            hospital.funcionario
    );

-- ----------------------------------------------------------------------------------------------------------------------------------------------
-- Letra g: Exemplos de criação de de 3 visões (Views). Também exemplos de como usar
-- cada uma das visões.

-- View 1: dados básicos de funcionários com telefone
-- Aqueles que possuem mais de um telefone aparecem duas vezes
CREATE VIEW vw_funcionario AS
SELECT f.idPessoa, f.salarioFuncionario, t.telefone
FROM funcionario f
JOIN telefones t ON f.idPessoa = t.idPessoa;
-- Ex:
SELECT * FROM vw_funcionario;

-- Filtra funcionários com salário acima de 5000
SELECT *
FROM vw_funcionario
WHERE salarioFuncionario > 5000;

-- View 2: Exibe médicos(nomes) com suas especialidades
CREATE VIEW vw_medico AS
SELECT m.crmMedico, m.idMedico, m.especialidade, p.nomePessoa
FROM medico m
JOIN pessoa p ON m.idMedico = p.idPessoa;

-- Mostra medicos e suas especialidades
SELECT *
FROM vw_medico;

-- Mostra médicos cardiologistas
SELECT *
FROM vw_medico
WHERE especialidade = 'cardiologista';

-- View 3: Mostra equipamentos e em quais salas estão
CREATE VIEW vw_equipamentos_local AS
SELECT e.idEquipamento, e.nomeEquipamento, e.numeroSalasEspecializadas, s.tipoSalasEspecializadas
FROM equipamento e
JOIN salasEspecializadas s ON e.numeroSalasEspecializadas = s.numeroSalasEspecializadas;

-- Equipamento de id = 11 (Bisturi) e o tipo da salaEspecializada que se encontra
SELECT idEquipamento, tipoSalasEspecializadas
FROM vw_equipamentos_local
WHERE idEquipamento = 11;

-- ----------------------------------------------------------------------------------------------------------------------------------------------
-- Letra h: Exemplos de criação de usuários (pelo menos 2), concessão (GRANT) e revocação

-- CRIAÇÃO DE USUÁRIO 1:
CREATE USER 'corpo_clinico'@'localhost' IDENTIFIED BY 'clinico456';
GRANT SELECT ON hospital.* TO 'corpo_clinico'@'localhost';

GRANT UPDATE ON hospital.triagem TO 'corpo_clinico'@'localhost';
GRANT UPDATE ON hospital.consulta TO 'corpo_clinico'@'localhost';
GRANT UPDATE ON hospital.cirurgia TO 'corpo_clinico'@'localhost';
GRANT UPDATE ON hospital.internacao TO 'corpo_clinico'@'localhost';
FLUSH PRIVILEGES;

-- REVOKE
REVOKE UPDATE ON hospital.internacao FROM 'corpo_clinico'@'localhost';
FLUSH PRIVILEGES;


-- CRIAÇÃO DE USUÁRIO 2:
-- Criação de usuário (gestor do hospital) com todas as permissões, exceto a de delete
CREATE USER 'gestor_hospital'@'localhost' IDENTIFIED BY '0001987';
GRANT ALL PRIVILEGES ON hospital TO 'gestor_hospital'@'localhost';
FLUSH PRIVILEGES;

REVOKE DELETE ON hospital FROM 'gestor_hospital'@'localhost';
FLUSH PRIVILEGES;

-- ----------------------------------------------------------------------------------------------------------------------------------------------
-- Letra i: Exemplos de 3 procedimentos/funções, com e sem parâmetros, de entrada e de saída
-- Procedimento 1: Aumentar salário de um funcionário

DELIMITER //
CREATE PROCEDURE aumentar_salario(
    IN p_idPessoa INT,
    IN p_percentual DECIMAL(5,2)
)
BEGIN
    DECLARE salarioAtual DECIMAL(10,2);

    -- Busca o salário atual do funcionário
    SELECT salarioFuncionario
    INTO salarioAtual
    FROM funcionario
    WHERE idPessoa = p_idPessoa;

    -- Se o funcionário existir, aumenta o salário
    IF salarioAtual IS NOT NULL THEN
        UPDATE funcionario
        SET salarioFuncionario = salarioAtual + (salarioAtual * p_percentual / 100)
        WHERE idPessoa = p_idPessoa;
    END IF;
END //

-- Chamada procedure
CALL aumentar_salario(15, 5);

-- Recuperar o aumento do salário
SELECT salarioFuncionario
FROM funcionario
WHERE idPessoa = 15;

-- Procedimento 2:
-- Ajusta o salário de todos os funcionários de com o tipo do funcionário. Se o funcionário é médico ele recebe um reajuste de 20%, se for enfermeiro, da administração ou serviços gerais o reajuste é de 30%.*/

DELIMITER //
CREATE PROCEDURE ReajusteSalario(
    percentMed DECIMAL(5,2),
	percentOutros DECIMAL(5,2)
)
BEGIN

	DECLARE done INT DEFAULT FALSE;
	DECLARE vIdFunc INT;
	DECLARE vSalario decimal(8,2);
	DECLARE VTipo char(1);
    DECLARE TabelaFunc CURSOR FOR
    SELECT F.idPessoa, F.salarioFuncionario, F.tipoFuncionario
    FROM funcionario F;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    OPEN TabelaFunc;

	read_loop: LOOP
    FETCH TabelaFunc
    INTO vIdFunc, vSalario, VTipo;
    IF done THEN
    LEAVE read_loop;
    END IF;
    IF vTipo = 'M' THEN
      UPDATE funcionario
      SET salarioFuncionario = salarioFuncionario * percentMed
      where idPessoa = vIdFunc;
	ELSEIF vTipo = 'E' or vTipo = 'A' or vTipo = 'S' THEN
		UPDATE funcionario
		set salarioFuncionario = salarioFuncionario * percentOutros
		where idPessoa = vIdFunc;
    END IF;
    END LOOP;
    CLOSE TabelaFunc;

END //

CALL ReajusteSalario(1.2, 1.3);
CALL ReajusteSalario(0.8, 1.15);
CALL ReajusteSalario(1.05, 1.02);

-- Recupera os salários dos funcionários após o aumento
SELECT salarioFuncionario, idPessoa
FROM funcionario;

-- Procedimento 3:
-- Verifica se o leito existe e se está disponível para a internação
DELIMITER //
CREATE PROCEDURE inserirInternacao(
	pidPaciente INT,
	pnumeroQuarto INT,
	pnumeroLeito INT
)
BEGIN
	DECLARE leitoStatus INT;

	SELECT numeroLeito INTO leitoStatus
    FROM leito
    WHERE pnumeroLeito = numeroLeito and pnumeroQuarto = numeroQuarto;

    IF leitoStatus IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Erro: Leito não encontrado.';
    END IF;

    if (
    select count(*)
    from internacao I
    where pnumeroQuarto = I.numeroQuarto and pnumeroLeito = I.numeroLeito and I.dataHoraSaidaInternacao is null) != 0 then
		signal sqlstate '45000' set message_text = 'O leito está ocupado!';
	end if;

	INSERT INTO internacao (idPaciente, dataHoraEntradaInternacao, dataHoraSaidaInternacao, numeroQuarto, numeroLeito)
	VALUES (pidPaciente, now(), null, pnumeroQuarto, pnumeroLeito);

END //

CALL inserirInternacao(08, 111, 09); -- Erro: Leito não encontrado
CALL inserirInternacao(08, 999, 09); -- Erro: Leito não encontrado
CALL inserirInternacao(07, 333, 03); -- Erro: O leito está ocupado!
CALL inserirInternacao(07, 333, 03); -- Erro: O leito está ocupado!
CALL inserirInternacao(19, 111, 01); -- O paciente é internado
CALL inserirInternacao(09, 222, 03); -- O paciente é internado


-- ----------------------------------------------------------------------------------------------------------------------------------------------

-- Letra j: Exemplos de 3 triggers, um para cada evento (inserção, alteração e exclusão).
-- Impede que uma tupla seja adicionado a tabela enfermeiro caso o tipo do funcionario referenciado não seja enfermeiro('E')

DELIMITER //
CREATE TRIGGER tipoEnfermeiro
BEFORE INSERT ON enfermeiro
FOR EACH ROW
BEGIN
	IF (SELECT tipoFuncionario FROM funcionario WHERE idPessoa = NEW.idEnfermeiro) != 'E'  THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'O funcionário não foi registrado como enfermeiro!';
	END IF;
END //

INSERT INTO enfermeiro VALUES (39, 1129304) -- exemplo em que o trigger gera um erro
UPDATE funcionario SET tipoFuncionario = 'E' WHERE idPessoa = 39; -- atualização do tipo do funcionario
INSERT INTO enfermeiro VALUES (39, 1129304) -- trigger não gera mais o erro

-- Impede que o tipo do funcionario seja atualizado caso ele esteja cadastrado na tabela de enfermeiros ou medicos
DELIMITER //
CREATE TRIGGER jaEstaREgistradoComoMedicoOuEnfermeiro
BEFORE UPDATE ON funcionario
FOR EACH ROW
BEGIN
	IF OLD.tipoFuncionario = 'E' AND NEW.tipoFuncionario != 'E' THEN
		IF NEW.idPessoa IN (SELECT idEnfermeiro FROM enfermeiro) THEN
			SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'O funcionário está registrado em enfermeiros e não pode ter seu tipo trocado!';
		END IF;
	END IF;
    IF OLD.tipoFuncionario = 'M' AND NEW.tipoFuncionario != 'M' THEN
		IF NEW.idPessoa IN (SELECT idMedico FROM medico) THEN
			SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'O funcionário está registrado em medico e não pode ter seu tipo trocado!';
		END IF;
	END IF;
END //

UPDATE funcionario SET tipoFuncionario = 'A' WHERE idPessoa = 39; -- exemplo em que o trigger gera erro
DELETE FROM enfermeiro WHERE idEnfermeiro = 39; -- remoção do funciorio da tabela de enfermeiros
UPDATE funcionario SET tipoFuncionario = 'A' WHERE idPessoa = 39; -- trigger não gera mais erro

-- Impede que um leito ocupado seja removido
DELIMITER //
CREATE TRIGGER verificaLeitoOcupado
BEFORE DELETE ON leito
FOR EACH ROW
BEGIN
	IF (SELECT count(*) FROM internacao WHERE numeroQuarto = OLD.numeroQuarto AND numeroLeito = OLD.numeroLeito AND dataHoraSaidaInternacao IS NULL) != 0 THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'O leito está ocupado e não pode ser removido!';
	END IF;
END //

DELETE FROM leito WHERE numeroQuarto = 333 and numeroLeito = 2; -- trigger gera erro
DELETE FROM leito WHERE numeroQuarto = 111 and numeroLeito = 3; -- trigger não gera erro
-- ----------------------------------------------------------------------------------------------------------------------------------------------