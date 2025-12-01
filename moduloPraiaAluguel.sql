/*1.Criar um aluguel de equipamento para o mês de novembro (qualquer data e hora),
 qualquer equipamento, qualquer funcionário e qualquer cliente, mas cujo pagamento não tenha sido feito (ficou em aberto).*/
INSERT INTO Aluguel(idCliente,idFuncionario,dataHoraRetirada,dataHoraDevolucao,valorAPagar,valorPago,pago,formaPagamento,qtVezes)
VALUES (15, 3, '2024-11-28 10:20:00', NULL, 6.00, NULL, NULL, 'Debito', 1);

INSERT INTO AluguelEquipamento(idEquipamento, idAluguel, valorItem, valorUnitario, qtd)
VALUE (4, 13, 3.00, 3.00, 1),
		(5, 13, 1.50, 1.50, 2);
		
UPDATE equipamento
SET qtd = qtd - 1
WHERE idEquipamento = 4;

UPDATE equipamento
SET qtd = qtd - 2
WHERE idEquipamento = 5;

/*2.Listar nome de todos os funcionários, cpf e os aluguéis feitos por ele (apenas a data e que equipamento alugou).*/
SELECT nomeFuncionario,cpf,dataHoraRetirada,idEquipamento
FROM funcionario INNER JOIN aluguel 
ON funcionario.idfuncionario = aluguel.idFuncionario
INNER JOIN aluguelequipamento
ON aluguel.idAluguel = aluguelequipamento.idAluguel

/*3.Listar nome do cliente, cpf, datas que ele esteve na praia, quem atendeu este
cliente, tudo isto, ordenado por data, da mais nova para a mais antiga, apenas no mês de DEZ24.*/  
SELECT nomeCliente, cpf, dataHoraRetirada, idFuncionario 
FROM cliente INNER JOIN aluguel 
ON cliente.idCliente = aluguel.idCliente
WHERE dataHoraRetirada LIKE "2024-12-%"
ORDER BY dataHoraRetirada ASC

/*4.Lista do nome dos equipamentos que foram mais alugados em ordem decrescente, do equipamento mais alugado para o menos alugado.
 Equipamentos não alugados devem sair no relatório.*/
SELECT nomeEquipamento, COUNT(AluguelEquipamento.idEquipamento) AS total_alugado
FROM equipamento LEFT JOIN AluguelEquipamento
ON equipamento.idEquipamento = AluguelEquipamento.idEquipamento
GROUP BY equipamento.nomeEquipamento
ORDER BY total_alugado DESC   

/*5.Listar a arrecadação bruta da barraca de praia entre Natal e Ano Novo.*/
SELECT SUM(aluguel.valorPago) AS total_bruto 
FROM aluguel 
WHERE dataHoraRetirada BETWEEN "2024-12-25" AND "2024-12-31"

/*6.Reajustar preço por hora de todos os equipamentos em 10%.*/
UPDATE Equipamento
SET valorHora = (valorHora*0.1)+valorHora
WHERE idEquipamento = idEquipamento

/*7.Listar a quantidade de clientes que pagaram utilizando determinada forma de pagamento, em ordem crescente,
 do método mais usado para o menos usado. Também é necessário que pagamentos não realizados sejam apontados.*/ 
SELECT COUNT(idCliente) AS "pagantes_credito"
FROM aluguel 
WHERE formaPagamento = "crédito"

/*8.Listar quanto a barraca faturou por dia, em cada um dos dias do mês de dezembro apenas. */
SELECT dataHoraRetirada, SUM(valorPago) AS "valor_dia"
FROM aluguel
WHERE dataHoraRetirada BETWEEN "2024-12-01" AND "2024-12-31" 
GROUP BY DATE(dataHoraRetirada)

/*9.Excluir o pagamento e todas as referências a ele criadas no item 1.
 Se tentar excluir direto da tabela aluguel teremos um problema? Por que isto ocorre? Como resolver (escrever o código usado)?*/
ALTER TABLE AluguelEquipamento
DROP FOREIGN KEY fk_AluguelEquipamento_Aluguel

ALTER TABLE aluguel
DROP COLUMN pago 

/*10.Listar todos os equipamentos que tiveram a quantidade de aluguéis inferiores a 5 unidades, durante o mês de DEZ24.*/
SELECT COUNT(AluguelEquipamento.idEquipamento)
FROM aluguelequipamento INNER JOIN aluguel 
ON aluguelequipamento.idAluguel = aluguel.idAluguel
WHERE dataHoraRetirada BETWEEN "2024-12-01" AND "2024-12-31"
GROUP BY idEquipamento
HAVING COUNT(AluguelEquipamento.idEquipamento)<5