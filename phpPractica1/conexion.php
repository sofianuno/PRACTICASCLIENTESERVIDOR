<?php
$conexion =  new mysqli("localhost", "root", "Aifos15","bdpractica1");
if($conexion->connect_error){
    die("Error");
}
?>