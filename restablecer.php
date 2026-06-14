<?php
require 'config/conexion.php';

$token = $_GET['token'] ?? '';
$err = '';
$msg = '';

$stmt = $pdo->prepare("SELECT * FROM recuperacion_password WHERE token=? AND usado=0 AND expira_en > NOW()");
$stmt->execute([$token]);
$r = $stmt->fetch();

if(!$r){
    $err = 'El enlace no existe, ya fue usado o expiró.';
}

if($_SERVER['REQUEST_METHOD'] === 'POST' && $r){

    $p = $_POST['password'] ?? '';
    $p2 = $_POST['password_confirm'] ?? '';

    if(strlen($p) < 8){
        $err = 'La contraseña debe tener mínimo 8 caracteres.';
    } elseif($p !== $p2){
        $err = 'Las contraseñas no coinciden.';
    } else {
        $pdo->prepare("UPDATE usuarios SET password_hash=? WHERE id_usuario=?")
            ->execute([password_hash($p, PASSWORD_DEFAULT), $r['id_usuario']]);

        $pdo->prepare("UPDATE recuperacion_password SET usado=1 WHERE id_recuperacion=?")
            ->execute([$r['id_recuperacion']]);

        $msg = 'Contraseña actualizada. Ya puedes iniciar sesión.';
    }
}

include 'includes/header.php';

if($err) echo "<div class='alert error'>$err</div>";
if($msg) echo "<div class='alert ok'>$msg</div>";
?>

<?php if($r && !$msg): ?>

<div class="container box form">
    <h1>Nueva contraseña</h1>

    <form method="post">

        <label>Nueva contraseña</label>
        <div style="position:relative;">
            <input 
                type="password" 
                name="password" 
                id="password" 
                required 
                minlength="8"
                placeholder="Mínimo 8 caracteres"
                style="padding-right:45px;"
            >

            <span 
                onclick="togglePassword('password', this)"
                style="position:absolute;right:12px;top:50%;transform:translateY(-50%);cursor:pointer;">
                👁
            </span>
        </div>

        <label>Confirmar contraseña</label>
        <div style="position:relative;">
            <input 
                type="password" 
                name="password_confirm" 
                id="password_confirm" 
                required 
                minlength="8"
                placeholder="Vuelve a escribir la contraseña"
                style="padding-right:45px;"
            >

            <span 
                onclick="togglePassword('password_confirm', this)"
                style="position:absolute;right:12px;top:50%;transform:translateY(-50%);cursor:pointer;">
                👁
            </span>
        </div>

        <button class="btn" type="submit">Guardar contraseña</button>

    </form>
</div>

<script>
function togglePassword(id, icon){
    const input = document.getElementById(id);

    if(input.type === 'password'){
        input.type = 'text';
        icon.textContent = '🙈';
    } else {
        input.type = 'password';
        icon.textContent = '👁';
    }
}
</script>

<?php endif; ?>

<?php include 'includes/footer.php'; ?>