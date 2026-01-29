<?php
  include("./config.php");
  $con = mysqli_connect($host, $login, $senha, $bd);
  if(isset($_POST["idPessoa"])){
    $sql = "SELECT idPessoa FROM pessoa WHERE idPessoa=".$_POST["idPessoa"];
    $result = mysqli_query($con, $sql);
    if(mysqli_num_rows($result)!=0){
      $sql = "UPDATE pessoa SET 
    cpfPessoa = '".$_POST["cpfPessoa"]."',
    nomePessoa = '".$_POST["nomePessoa"]."',
    dataNascimentoPessoa = '".$_POST["dataNascimentoPessoa"]."',
    generoPessoa = '".$_POST["generoPessoa"]."',
    logradouroPessoa = '".$_POST["logradouroPessoa"]."',
    numeroPessoa = ".$_POST["numeroPessoa"].",
    bairroPessoa = '".$_POST["bairroPessoa"]."',
    cepPessoa = '".$_POST["cepPessoa"]."',
    cidadePessoa = '".$_POST["cidadePessoa"]."',
    complementoPessoa = '".$_POST["complementoPessoa"]."',
    estadoPessoa = '".$_POST["estadoPessoa"]."' 
    WHERE idPessoa = ".$_POST["idPessoa"];    }
  }else{
    $sql = "INSERT INTO pessoa VALUES (
    null,
    '".$_POST["cpfPessoa"]."',
    '".$_POST["dataNascimentoPessoa"]."',
    '".$_POST['generoPessoa']."',
    '".$_POST['logradouroPessoa']."',
    ".$_POST["numeroPessoa"].",
    '".$_POST['bairroPessoa']."',
    '".$_POST["cepPessoa"]."',
    '".$_POST['cidadePessoa']."',
    '".$_POST['complementoPessoa']."',
    '".$_POST["estadoPessoa"]."',
    '".$_POST["nomePessoa"]."')";  
  }
  mysqli_query($con, $sql);
  mysqli_close($con);
  header("location: ./index.php");
?>Y
