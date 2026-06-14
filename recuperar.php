<?php
require 'config/conexion.php';
require 'config/mail.php';

$msg = '';
$err = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $correo = trim($_POST['correo'] ?? '');

    if (!filter_var($correo, FILTER_VALIDATE_EMAIL)) {
        $err = 'Ingresa un correo electrónico válido.';
    } else {
        $stmt = $pdo->prepare("SELECT * FROM usuarios WHERE correo = ? AND estado = 1");
        $stmt->execute([$correo]);
        $u = $stmt->fetch();

        if ($u) {
            $token = bin2hex(random_bytes(32));
            $exp = date('Y-m-d H:i:s', strtotime('+30 minutes'));

            $pdo->prepare("
                INSERT INTO recuperacion_password(id_usuario, token, expira_en)
                VALUES (?, ?, ?)
            ")->execute([$u['id_usuario'], $token, $exp]);

            $protocolo = (!empty($_SERVER['HTTPS']) && $_SERVER['HTTPS'] !== 'off') ? 'https' : 'http';
            $base = $protocolo . '://' . $_SERVER['HTTP_HOST'];
            $link = $base . "/restablecer.php?token=" . $token;

            $nombre = htmlspecialchars($u['nombre']);

            $html = "
            <div style='font-family:Arial,sans-serif;background:#f4f8fb;padding:30px;color:#1f2937;'>
                <div style='max-width:600px;margin:auto;background:white;border-radius:14px;overflow:hidden;border:1px solid #d8e0e8'>
                    <div style='background:#0960B9;color:white;text-align:center;padding:24px'>
                        <h1 style='margin:0'>VeraMedica</h1>
                        <p style='margin-top:8px'>Recuperación de contraseña</p>
                    </div>

                    <div style='padding:25px'>
                        <h2 style='color:#0960B9;margin-top:0'>Restablece tu contraseña</h2>
                        <p>Hola, <b>$nombre</b>.</p>
                        <p>Recibimos una solicitud para restablecer tu contraseña.</p>
                        <p>Haz clic en el siguiente botón:</p>

                        <p style='text-align:center;margin:25px 0'>
                            <a href='$link'
                               style='background:#0960B9;color:white;padding:12px 22px;text-decoration:none;border-radius:8px;display:inline-block;font-weight:bold;'>
                               Restablecer contraseña
                            </a>
                        </p>

                        <p>Si el botón no funciona, copia este enlace:</p>
                        <p><a href='$link'>$link</a></p>

                        <p style='font-size:13px;color:#555;'>
                            Este enlace expira en 30 minutos.
                        </p>
                    </div>
                </div>
            </div>";

            $enviado = enviarCorreo(
                $correo,
                'Recuperación de contraseña - VeraMedica',
                $html
            );

            if ($enviado) {
                $msg = 'Se envió un enlace de recuperación a tu correo. Revisa también Spam o Promociones.';
            } else {
                $err = 'No se pudo enviar el correo. Revisa la configuración SMTP.';
            }

        } else {
            $err = 'El correo ingresado no está registrado.';
        }
    }
}

include 'includes/header.php';

if ($msg) {
    echo "<div class='alert ok'>".htmlspecialchars($msg)."</div>";
}

if ($err) {
    echo "<div class='alert error'>".htmlspecialchars($err)."</div>";
}
?>

<div class="container box form">
    <h1>Recuperar contraseña</h1>

    <form method="post">
        <label>Correo registrado</label>
        <input type="email" name="correo" required placeholder="ejemplo@gmail.com">

        <button class="btn" type="submit">
            Enviar enlace
        </button>
    </form>
</div>

<?php include 'includes/footer.php'; ?>
