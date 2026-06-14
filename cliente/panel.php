<?php
require '../includes/auth.php';
require '../config/conexion.php';
requiereRol('cliente');

$idUsuario = (int)($_SESSION['id_usuario'] ?? 0);

$stmt = $pdo->prepare("SELECT u.*, r.nombre rol FROM usuarios u JOIN roles r ON u.id_rol=r.id_rol WHERE u.id_usuario=? AND u.estado=1");
$stmt->execute([$idUsuario]);
$usuario = $stmt->fetch();

if (!$usuario) {
    session_destroy();
    header('Location: ../login.php');
    exit;
}

$citasStmt = $pdo->prepare("\n    SELECT c.*, s.nombre servicio, s.precio, u.nombre doctor\n    FROM citas c\n    JOIN servicios s ON c.id_servicio = s.id_servicio\n    JOIN doctores d ON c.id_doctor = d.id_doctor\n    JOIN usuarios u ON d.id_usuario = u.id_usuario\n    WHERE c.id_cliente_usuario = ?
AND c.correo = ?
ORDER BY c.fecha DESC, c.hora DESC
");
$citasStmt->execute([$idUsuario, $usuario['correo']]); 
$citas = $citasStmt->fetchAll();

$totalCitas = count($citas);
$proximas = 0;
$atendidas = 0;
$canceladas = 0;

foreach ($citas as $c) {
    if ($c['estado'] === 'Atendida') $atendidas++;
    if ($c['estado'] === 'Cancelada') $canceladas++;
    if (($c['estado'] === 'Pendiente' || $c['estado'] === 'Confirmada') && $c['fecha'] >= date('Y-m-d')) $proximas++;
}

function estadoClase($estado) {
    return match($estado) {
        'Confirmada' => 'status-confirmada',
        'Pendiente' => 'status-pendiente',
        'Atendida' => 'status-atendida',
        'Cancelada' => 'status-cancelada',
        'No asistió' => 'status-noasistio',
        default => 'status-pendiente'
    };
}
?>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mi cuenta - VeraMedica</title>
    <link rel="stylesheet" href="../assets/css/estilos.css">
</head>
<body>
<div class="page">

<header class="topbar">
    <div class="wrap nav">
        <a class="logo" href="../index.php">
            <img src="../assets/img/logo1.png" alt="VeraMedica">
        </a>

        <nav class="nav-links">
            <a href="../index.php">Inicio</a>
            <a href="../catalogo.php">Catálogo</a>
            <a href="../servicios.php">Servicios</a>
            <a href="../citas.php">Citas</a>
            <a href="../contacto.php">Contacto</a>
            <a class="btn-dark" href="../logout.php">Salir</a>
        </nav>
    </div>
</header>

<main class="client-panel-page">
    <section class="client-hero-card">
        <div>
            <span class="client-kicker">Panel de usuario</span>
            <h1>Hola, <?= htmlspecialchars($usuario['nombre']) ?></h1>
            <p>Consulta la información de tu cuenta y el historial de tus citas en VeraMedica.</p>
        </div>
        <div class="client-hero-actions">
            <a class="btn" href="../citas.php">Agendar nueva cita</a>
            <a class="btn btn-outline-client" href="../catalogo.php">Ver catálogo</a>
        </div>
    </section>

    <section class="client-stats-grid">
        <div class="client-stat-card">
            <span>Total de citas</span>
            <strong><?= $totalCitas ?></strong>
        </div>
        <div class="client-stat-card">
            <span>Próximas</span>
            <strong><?= $proximas ?></strong>
        </div>
        <div class="client-stat-card">
            <span>Atendidas</span>
            <strong><?= $atendidas ?></strong>
        </div>
        <div class="client-stat-card">
            <span>Canceladas</span>
            <strong><?= $canceladas ?></strong>
        </div>
    </section>

    <section class="client-layout-grid">
        <aside class="client-account-card">
            <h2>Mi cuenta</h2>

            <div class="account-row">
                <span>Nombre</span>
                <strong><?= htmlspecialchars($usuario['nombre']) ?></strong>
            </div>

            <div class="account-row">
                <span>Correo</span>
                <strong><?= htmlspecialchars($usuario['correo']) ?></strong>
            </div>

            <div class="account-row">
                <span>Teléfono</span>
                <strong><?= htmlspecialchars($usuario['telefono'] ?: 'No registrado') ?></strong>
            </div>

            <div class="account-row">
                <span>Tipo de cuenta</span>
                <strong><?= htmlspecialchars(ucfirst($usuario['rol'])) ?></strong>
            </div>

            <div class="account-row">
                <span>Registrado desde</span>
                <strong><?= htmlspecialchars(date('d/m/Y', strtotime($usuario['creado_en']))) ?></strong>
            </div>
        </aside>

        <section class="client-appointments-card">
            <div class="section-title-line">
                <div>
                    <h2>Mis citas</h2>
                    <p>Estas son las citas registradas directamente con tu cuenta.</p>
                </div>
                <a class="btn" href="../citas.php">Nueva cita</a>
            </div>

            <?php if($citas): ?>
                <div class="client-appointments-list">
                    <?php foreach($citas as $c): ?>
                        <article class="appointment-card">
                            <div class="appointment-main">
                                <h3><?= htmlspecialchars($c['servicio']) ?></h3>
                                <p>Doctor: <?= htmlspecialchars($c['doctor']) ?></p>
                                <p>Paciente: <?= htmlspecialchars(trim($c['nombre_paciente'].' '.$c['apellido_paterno'].' '.$c['apellido_materno'])) ?></p>
                            </div>

                            <div class="appointment-meta">
                                <span class="appointment-date"><?= htmlspecialchars(date('d/m/Y', strtotime($c['fecha']))) ?></span>
                                <span class="appointment-hour"><?= htmlspecialchars(substr($c['hora'], 0, 5)) ?></span>
                                <span class="appointment-status <?= estadoClase($c['estado']) ?>"><?= htmlspecialchars($c['estado']) ?></span>
                            </div>
                        </article>
                    <?php endforeach; ?>
                </div>
            <?php else: ?>
                <div class="empty-client-state">
                    <h3>Aún no tienes citas registradas</h3>
                    <p>Agenda tu primera cita y aparecerá en este panel.</p>
                    <a class="btn" href="../citas.php">Agendar cita</a>
                </div>
            <?php endif; ?>
        </section>
    </section>
</main>

<footer class="footer">
    <div class="wrap footer-inner">
        <span>Farmacia VeraMedica</span>
        <span class="footer-links">Aviso de Privacidad | Términos y Condiciones</span>
    </div>
</footer>

</div>
</body>
</html>
