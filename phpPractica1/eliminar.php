<?php
include("conexion.php");
if(isset($_GET['id'])){
$id = $_GET['id'];
$sql = "delete from usuario2026 where id= '$id'";
if($conexion->query($sql)){
    echo 'Usuario eliminado';
}else{
    echo 'Error al eliminar el usuario'.$conexion->error;
}
}else{
    echo 'Datos vacios';
}
?>