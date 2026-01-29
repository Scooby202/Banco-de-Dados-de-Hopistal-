<?php
header("Content-Type: text/html; charset=utf-8",true);
?>
<html>
<head><title>Registro de Pessoas</title>
<link rel="stylesheet" href="estilo.css"/>
<meta charset="UTF-8"> 
</head>
<body>
<center><h3 class="titulo">Registro de Pessoas do Hospital Santa Faier</h3></center>
<form name="form1" method="POST" action="form_incluir.php">
<table border="0" align="center" width="90%">
<?php
include("./config.php");
$con = mysqli_connect($host, $login, $senha, $bd);
$sql = "SELECT * FROM pessoa ORDER BY idPessoa";
$tabela = mysqli_query($con, $sql);
if(mysqli_num_rows($tabela)==0){
?>
  <tbody align="center">
  <tr><td align="center">Nao ha nenhuma pessoa cadastrada.</td></tr>
  <tr><td align="center"><input class="btn2" type="submit" value="Incluir Pessoa"></td></tr>
  </tbody>
<?php
}else{
?>
	<tr bgcolor="white"><td width="15%">Nome</td><td width="20%">CPF</td><td width="15%">Data de Nascimento</td><td width="5%">Genero</td><td width="10%">Logradouro</td><td width="5%">Numero</td><td width="10%">Bairro</td><td width="10%">Cep</td><td width="15%">Cidade</td><td width="10%">Complemento</td><td width="10%">Estado</td><td width="30%"></td></tr>
<?php
  while($dados = mysqli_fetch_row($tabela)){
?>
  <tr><td><?php echo $dados[11]; ?></td>
      <td><?php echo $dados[1]; ?></td>
      <td><?php echo $dados[2]; ?></td>
      <td><?php echo $dados[3]; ?></td>
      <td><?php echo $dados[4]; ?></td>
      <td><?php echo $dados[5]; ?></td>
      <td><?php echo $dados[6]; ?></td>
      <td><?php echo $dados[7]; ?></td>
      <td><?php echo $dados[8]; ?></td>
      <td><?php echo $dados[9]; ?></td>
      <td><?php echo $dados[10]; ?></td>
	  <td align="center">
	    <input class="btn" type="button" value="Excluir" onclick="location.href='excluir.php?idPessoa=<?php echo $dados[0]; ?>'">
	    <input class="btn" type="button" value="Editar" onclick="location.href='form_incluir.php?idPessoa=<?php echo $dados[0]; ?>'">
	  </td>
  </tr>
  <tr bgcolor="white"><td colspan="100" height="5"></td></tr>
<?php
  }
?>
<?php
mysqli_close($con);
?>
<tr><td colspan="100" align="center"><input class="btn2" type="submit" value="Incluir Nova Pessoa"></td></tr>
<?php
}
?>
</table>
</form>
</body>
</html>
