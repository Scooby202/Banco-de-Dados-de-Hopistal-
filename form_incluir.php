<?php
header("Content-Type: text/html; charset=utf-8",true);
?>
<html>
<head><title>Incluir/Editar um Pessoa.</title>
<link rel="stylesheet" href="estilo.css"/>
</head>
<body>
<form name="form1" method="POST" action="incluir.php">
<?php
if(isset($_GET["idPessoa"])){	
  include("./config.php");
  $con = mysqli_connect($host, $login, $senha, $bd);
?>
  <center><h3 class="titulo">Editar Pessoa</h3></center>
<?php
  $sql = "SELECT * FROM pessoa WHERE idPessoa=".$_GET['idPessoa'];
  $result = mysqli_query($con, $sql);
  $vetor = mysqli_fetch_array($result, MYSQLI_ASSOC);
  mysqli_close($con);
?>
  <input type="hidden" name="idPessoa" value="<?php echo $_GET['idPessoa']; ?>">
<?php
}else{
?>
  <center><h3 class="titulo">Cadastrar Nova Pessoa</h3></center>
<?php
}
?>
<table border="0" align="center" width="35%">

<tr><td width="20%">Nome:</td>
    <td colspan="2" width="90%">
	  <input  class="espaco" type="text" name="nomePessoa" value="<?php echo @$vetor['nomePessoa']; ?>" maxlength="50" size="40">
	</td>
</tr>
<tr><td width="20%">CPF:</td>
    <td colspan="2" width="90%">
	  <input  class="espaco" type="text" name="cpfPessoa" value="<?php echo @$vetor['cpfPessoa']; ?>" maxlength="50" size="40">
	</td>
</tr>
<tr><td width="20%">Data de Nascimento:</td>
    <td colspan="2" width="90%">
	  <input  class="espaco" type="text" name="dataNascimentoPessoa" value="<?php echo @$vetor['dataNascimentoPessoa']; ?>" maxlength="50" size="40">
	</td>
</tr>
<tr><td width="20%">Genero:</td>
    <td colspan="2" width="90%">
	  <input  class="espaco" type="text" name="generoPessoa" value="<?php echo @$vetor['generoPessoa']; ?>" maxlength="50" size="40">
	</td>
</tr>
<tr><td width="20%">Logradouro:</td>
    <td colspan="2" width="90%">
	  <input  class="espaco" type="text" name="logradouroPessoa" value="<?php echo @$vetor['logradouroPessoa']; ?>" maxlength="50" size="40">
	</td>
</tr>
<tr><td width="20%">Numero:</td>
    <td colspan="2" width="90%">
	  <input  class="espaco" type="text" name="numeroPessoa" value="<?php echo @$vetor['numeroPessoa']; ?>" maxlength="50" size="40">
	</td>
</tr>
<tr><td width="20%">Bairro:</td>
    <td colspan="2" width="90%">
	  <input  class="espaco" type="text" name="bairroPessoa" value="<?php echo @$vetor['bairroPessoa']; ?>" maxlength="50" size="40">
	</td>
</tr>
<tr><td width="20%">CEP:</td>
    <td colspan="2" width="90%">
	  <input  class="espaco" type="text" name="cepPessoa" value="<?php echo @$vetor['cepPessoa']; ?>" maxlength="50" size="40">
	</td>
</tr>
<tr><td width="20%">Cidade:</td>
    <td colspan="2" width="90%">
	  <input  class="espaco" type="text" name="cidadePessoa" value="<?php echo @$vetor['cidadePessoa']; ?>" maxlength="50" size="40">
	</td>
</tr>
<tr><td width="20%">Complemento:</td>
    <td colspan="2" width="90%">
	  <input  class="espaco" type="text" name="complementoPessoa" value="<?php echo @$vetor['complementoPessoa']; ?>" maxlength="50" size="40">
	</td>
</tr>
<tr><td width="20%">Estado:</td>
    <td colspan="2" width="90%">
	  <input class="espaco" type="text" name="estadoPessoa" value="<?php echo @$vetor['estadoPessoa']; ?>" maxlength="50" size="40">
	</td>
</tr>
<tr><td colspan="3" align="center">
      <input class="btn2" type="button" value="Cancelar" onclick="location.href='index.php'">
      <input class="btn2" type="submit" value="Gravar">
    </td>
</tr>

</table>
</form>
</body>
</html>
