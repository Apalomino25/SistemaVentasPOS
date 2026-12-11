<?php
session_start();
$vendedor = $_SESSION['usuario'] ?? '';
date_default_timezone_set('America/Lima');
$hoy = date('d/m/Y');
?>

<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Cierre de Caja</title>
<meta name="viewport" content="width=device-width, initial-scale=1">
<link rel="stylesheet" href="../assets/css/cierres2.css">
</head>


<body>

<div class="cierres-container">
    
    <h1 class="titulo"> Cierre de Caja </h1>
    <div>
        <h2 class="subtitulo">Datos Generales</h2>
        <label for="fecha">Fecha:</label>
        <input type="input" name="fecha" value="<?= $hoy ?>">
        <label for="vendedor">Vendedor: </label>
        <input type="text" name="vendedor" value="<?= htmlspecialchars($vendedor, ENT_QUOTES, 'UTF-8') ?>">
        <label for ="caja">Caja: </label>
        <input type="text" name="caja" readonly>
        <label for="inicio">Inicio: </label>
        <input type="text" name="inicio" readonly>
        <label for="cierre">Fin: </label>
        <input type="text" name="cierre" readonly>
    </div>
     
    <div>    
        <h2 class="subtitulo">Detalles</h2>
        <label for="Cant_Ventas">Ventas Realizadas: </label>
        <input type="text" name="Cant_Ventas" readonly>
        <label for="pendientes_cobrados">Pendientes Cobrados: </label>
        <input type="text" name="pendientes_cobrados" readonly>
    </div>


    <div>
        <h2 class="subtitulo">Totales</h2>
        <label for="total_efectivo">Total efectivo: </label>
        <input type="text" name="total_efectivo" readonly>
        <label for="total_yape">Total yape: </label>
        <input type="text" name="total_yape" readonly>
        <label for="total_transferencia">Total transferencia: </label>
        <input type="text" name="total_transferencia" readonly>
    </div>

</div>


</body>
</html>
