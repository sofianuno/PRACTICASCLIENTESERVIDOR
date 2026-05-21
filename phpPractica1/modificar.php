<?php
include("conexion.php");
if(isset($_GET['id']) && isset($_GET['usuario']) && isset($_GET['password'])){
$id = $_GET['id'];
$usuario = $_GET['usuario'];
$password = $_GET['password'];
$sql = "update  usuario2026 set usuario='$usuario', password='$password'  where id='$id'";
if($conexion->query($sql)){
    echo 'Usuario modificado';
}else{
    echo 'Error al modificar el usuario'.$conexion->error;
}
}else{
    echo'Datos vacios';
}
?>