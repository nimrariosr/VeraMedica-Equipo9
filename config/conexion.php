<?php
/*
 * Conexión para InfinityFree.
 * IMPORTANTE: reemplaza $pass por la contraseña real de MySQL de tu cuenta.
 */
$host = 'sql103.infinityfree.com';
$db = 'if0_42071068_veramedica';
$user = 'if0_42071068';
$pass = 'tXwxRREW42';
$charset = 'utf8mb4';

try{
    $pdo = new PDO(
        "mysql:host=$host;port=3306;dbname=$db;charset=$charset",
        $user,
        $pass,
        [
            PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
            PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC
        ]
    );
}catch(PDOException $e){
    die('Error de conexión a MySQL: '.$e->getMessage());
}
?>
