<?php
include("conexion.php");
if(isset($_GET['usuario']) && isset($_GET['contrasenia'])){
$usu = $_GET['usuario'];
$pass = $_GET['contrasenia'];
$sql = "insert into usuario2026(usuario, password) values ('$usu', '$pass')";
if($conexion->query($sql)){
    echo "insertado";
}else{
    echo "Error";

}  
}else{

echo"Faltan datos en la URL";
}

?>