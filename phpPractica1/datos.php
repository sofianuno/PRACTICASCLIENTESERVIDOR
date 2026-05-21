<?php
include("conexion.php");
$sql = "select * from usuario2026";
$resultado = $conexion->query($sql);
$datos = array();

while($fila=$resultado->fetch_all()){// para mostrar todos los datos de la tabla 
    $datos = $fila;
}
echo json_encode($datos);
?>