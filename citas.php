<?php
require 'config/conexion.php';
require 'config/mail.php';

if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

$msg = '';
$err = '';

$servicios = $pdo->query("
    SELECT s.*, d.id_doctor, u.nombre doctor
    FROM servicios s
    JOIN doctores d ON s.id_doctor=d.id_doctor
    JOIN usuarios u ON d.id_usuario=u.id_usuario
    WHERE s.activo=1
    ORDER BY u.nombre, s.nombre
")->fetchAll();

$usuarioSesion = null;
if (isset($_SESSION['id_usuario'])) {
    $stmtUsuario = $pdo->prepare("
        SELECT id_usuario, nombre, correo, telefono
        FROM usuarios
        WHERE id_usuario=? AND estado=1
    ");
    $stmtUsuario->execute([$_SESSION['id_usuario']]);
    $usuarioSesion = $stmtUsuario->fetch();
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $id_servicio = (int)($_POST['id_servicio'] ?? 0);
    $fecha = $_POST['fecha'] ?? '';
    $hora = $_POST['hora'] ?? '';
    $nombre = trim($_POST['nombre'] ?? '');
    $apPaterno = trim($_POST['ap_paterno'] ?? '');
    $apMaterno = trim($_POST['ap_materno'] ?? '');
    $fechaNacimiento = $_POST['fecha_nacimiento'] ?? '';
    $sexo = $_POST['sexo'] ?? 'Otro';
    $correo = trim($_POST['correo'] ?? '');
    $whatsapp = trim($_POST['whatsapp'] ?? '');

    $serv = $pdo->prepare("
        SELECT s.*, d.id_doctor, u.nombre doctor
        FROM servicios s
        JOIN doctores d ON s.id_doctor=d.id_doctor
        JOIN usuarios u ON d.id_usuario=u.id_usuario
        WHERE s.id_servicio=? AND s.activo=1 AND d.activo=1
    ");
    $serv->execute([$id_servicio]);
    $s = $serv->fetch();

    if (!$s) {
        $err = 'Servicio no válido.';
    } elseif (!$nombre || !$apPaterno || !$apMaterno || !$whatsapp) {
        $err = 'Completa los datos personales obligatorios.';
    } elseif (!preg_match('/^[0-9]{10}$/', $whatsapp)) {
        $err = 'El número de WhatsApp debe tener exactamente 10 dígitos.';
    } elseif (!$fecha || $fecha < date('Y-m-d')) {
        $err = 'La fecha no es válida. No puedes agendar en fechas pasadas.';
    } elseif (!$hora) {
        $err = 'Selecciona un horario disponible.';
    } elseif (!$correo || !filter_var($correo, FILTER_VALIDATE_EMAIL)) {
        $err = 'Ingresa un correo electrónico válido.';
    } elseif ($fechaNacimiento && $fechaNacimiento > date('Y-m-d')) {
        $err = 'La fecha de nacimiento no puede ser futura.';
    } else {
        $diaMap = [
            'Monday'=>'Lunes',
            'Tuesday'=>'Martes',
            'Wednesday'=>'Miércoles',
            'Thursday'=>'Jueves',
            'Friday'=>'Viernes',
            'Saturday'=>'Sábado',
            'Sunday'=>'Domingo'
        ];

        $dia = $diaMap[date('l', strtotime($fecha))];

        $h = $pdo->prepare("
            SELECT *
            FROM horarios_doctores
            WHERE id_doctor=?
            AND dia_semana=?
            AND activo=1
            AND ? >= hora_inicio
            AND ? < hora_fin
        ");
        $h->execute([$s['id_doctor'], $dia, $hora, $hora]);

        $ocup = $pdo->prepare("
            SELECT id_cita
            FROM citas
            WHERE id_doctor=?
            AND fecha=?
            AND hora=?
            AND estado IN('Pendiente','Confirmada')
        ");
        $ocup->execute([$s['id_doctor'], $fecha, $hora]);

        if (!$h->fetch()) {
            $err = 'El doctor '.$s['doctor'].' no está disponible en ese horario.';
        } elseif ($ocup->fetch()) {
            $err = 'Ese horario ya está ocupado. Selecciona otro.';
        } else {
            $idClienteUsuario = $_SESSION['id_usuario'] ?? null;

            $pdo->prepare("
                INSERT INTO citas(
                    id_cliente_usuario,
                    id_doctor,
                    id_servicio,
                    nombre_paciente,
                    apellido_paterno,
                    apellido_materno,
                    fecha_nacimiento,
                    sexo,
                    correo,
                    whatsapp,
                    fecha,
                    hora,
                    estado
                ) VALUES(?,?,?,?,?,?,?,?,?,?,?,?, 'Confirmada')
            ")->execute([
                $idClienteUsuario,
                $s['id_doctor'],
                $id_servicio,
                $nombre,
                $apPaterno,
                $apMaterno,
                $fechaNacimiento ?: null,
                $sexo,
                $correo,
                $whatsapp,
                $fecha,
                $hora
            ]);

            $horaFormateada = date('g:i A', strtotime($hora));

            $mensajeHtml = "
            <div style='font-family:Arial,sans-serif;background:#f4f8fb;padding:30px'>
                <div style='max-width:600px;margin:auto;background:white;border-radius:14px;overflow:hidden;border:1px solid #d8e0e8'>
                    <div style='background:#0960B9;color:white;text-align:center;padding:24px'>
                        <h1 style='margin:0'>VeraMedica</h1>
                        <p style='margin-top:8px'>Confirmación de cita médica</p>
                    </div>

                    <div style='padding:25px'>
                        <h2 style='color:#0960B9'>Tu cita ha sido confirmada</h2>
                        <p>Hola <strong>".htmlspecialchars($nombre)."</strong>,</p>

                        <table style='width:100%;border-collapse:collapse'>
                            <tr>
                                <td style='padding:10px;border-bottom:1px solid #ddd'><strong>Servicio</strong></td>
                                <td style='padding:10px;border-bottom:1px solid #ddd'>".htmlspecialchars($s['nombre'])."</td>
                            </tr>
                            <tr>
                                <td style='padding:10px;border-bottom:1px solid #ddd'><strong>Doctor</strong></td>
                                <td style='padding:10px;border-bottom:1px solid #ddd'>".htmlspecialchars($s['doctor'])."</td>
                            </tr>
                            <tr>
                                <td style='padding:10px;border-bottom:1px solid #ddd'><strong>Fecha</strong></td>
                                <td style='padding:10px;border-bottom:1px solid #ddd'>".htmlspecialchars($fecha)."</td>
                            </tr>
                            <tr>
                                <td style='padding:10px;border-bottom:1px solid #ddd'><strong>Hora</strong></td>
                                <td style='padding:10px;border-bottom:1px solid #ddd'>".$horaFormateada."</td>
                            </tr>
                            <tr>
                                <td style='padding:10px'><strong>Estado</strong></td>
                                <td style='padding:10px'>
                                    <span style='background:#d1fae5;color:#065f46;padding:6px 12px;border-radius:20px;font-weight:bold'>
                                        Confirmada
                                    </span>
                                </td>
                            </tr>
                        </table>

                        <div style='text-align:center;margin-top:25px'>
                            <a href='https://wa.me/522291145255'
                               style='background:#25D366;color:white;padding:12px 22px;text-decoration:none;border-radius:8px;font-weight:bold'>
                               Contactar por WhatsApp
                            </a>
                        </div>
                    </div>

                    <div style='background:#eef4fb;padding:15px;text-align:center;color:#64748b'>
                        Farmacia VeraMedica · Comprometidos con tu salud
                    </div>
                </div>
            </div>";

            $correoEnviado = enviarCorreo(
                $correo,
                'Confirmación de cita VeraMedica',
                $mensajeHtml
            );

            if ($correoEnviado) {
                $msg = 'Cita registrada correctamente. Se envió correo de confirmación.';
            } else {
                $msg = 'Cita registrada correctamente. No se pudo enviar el correo de confirmación por el servidor SMTP.';
            }
        }
    }
}

include 'includes/header.php';

if ($msg) echo "<div class='alert ok'>".htmlspecialchars($msg)."</div>";
if ($err) echo "<div class='alert error'>".htmlspecialchars($err)."</div>";
?>

<form method="post" id="formCita">
<div class="container full-width citas-layout form">
  <div class="box">
    <h1>Detalles de la cita</h1>

    <label>Servicio</label>
    <select name="id_servicio" id="id_servicio" required>
      <option value="">Selecciona un servicio</option>
      <?php foreach($servicios as $s): ?>
        <option value="<?= $s['id_servicio'] ?>">
            <?= htmlspecialchars($s['nombre'].' - '.$s['doctor'].' $'.number_format($s['precio'],0)) ?>
        </option>
      <?php endforeach; ?>
    </select>

    <label>Fecha</label>
    <input type="date" name="fecha" id="fecha" required min="<?= date('Y-m-d') ?>">

    <p id="mensajeHorario" style="font-size:14px;color:#555">
        Primero selecciona un servicio y una fecha para ver únicamente los horarios disponibles del doctor.
    </p>
  </div>

  <div class="box">
    <h1>Horarios</h1>
    <div class="hours-buttons" id="horariosBox">
      <p class="empty-hours">Selecciona servicio y fecha.</p>
    </div>
  </div>

  <div>
    <div class="box">
      <h1>Datos Personales</h1>

      <label>Nombre(s)</label>
      <input name="nombre" required value="<?= htmlspecialchars($usuarioSesion['nombre'] ?? '') ?>">

      <label>Apellido Paterno</label>
      <input name="ap_paterno" required>

      <label>Apellido Materno</label>
      <input name="ap_materno" required>

      <label>Fecha de nacimiento</label>
      <input type="date" name="fecha_nacimiento" max="<?= date('Y-m-d') ?>" required>

      <label>Sexo</label>
      <select name="sexo" required>
        <option>Mujer</option>
        <option>Hombre</option>
        <option>Otro</option>
      </select>

      <label>Correo Electrónico</label>
      <input
        type="email"
        name="correo"
        required
        placeholder="ejemplo@gmail.com"
        value="<?= htmlspecialchars($usuarioSesion['correo'] ?? '') ?>"
      >

      <label>WhatsApp</label>
      <input
        type="tel"
        name="whatsapp"
        required
        maxlength="10"
        placeholder="2291234567"
        value="<?= htmlspecialchars($usuarioSesion['telefono'] ?? '') ?>"
        oninput="this.value=this.value.replace(/[^0-9]/g,'').slice(0,10)"
      >
    </div>

    <div class="box" style="margin-top:22px">
      <h1>Resumen</h1>
      <p>El sistema solo permite agendar si el doctor atiende ese día, a esa hora y el espacio no está ocupado.</p>
      <button type="submit" class="btn" id="btnAgendar" disabled>CONFIRMAR Y AGENDAR</button>
    </div>
  </div>
</div>
</form>

<script>
const servicio = document.getElementById('id_servicio');
const fecha = document.getElementById('fecha');
const box = document.getElementById('horariosBox');
const msg = document.getElementById('mensajeHorario');
const btn = document.getElementById('btnAgendar');

async function cargarHorarios(){
  btn.disabled = true;
  box.innerHTML = '<p class="empty-hours">Cargando horarios...</p>';

  if(!servicio.value || !fecha.value){
    box.innerHTML = '<p class="empty-hours">Selecciona servicio y fecha.</p>';
    msg.textContent = 'Primero selecciona un servicio y una fecha para ver únicamente los horarios reales del doctor.';
    return;
  }

  const r = await fetch(`get_horarios.php?id_servicio=${encodeURIComponent(servicio.value)}&fecha=${encodeURIComponent(fecha.value)}`);
  const data = await r.json();

  msg.textContent = data.msg || '';

  if(!data.horarios || data.horarios.length === 0){
    box.innerHTML = '<p class="empty-hours">No hay horarios disponibles.</p>';
    return;
  }

  box.innerHTML = '';

  data.horarios.forEach((h, i)=>{
    const label = document.createElement('label');
    label.className = 'hour-option';
    label.innerHTML = `<input type="radio" name="hora" value="${h.value}" required ${i===0?'checked':''}><span>${h.label}</span>`;
    box.appendChild(label);
  });

  btn.disabled = !document.querySelector('input[name="hora"]:checked');

  box.querySelectorAll('input[name="hora"]').forEach(radio => {
    radio.addEventListener('change', () => btn.disabled = false);
  });
}

servicio.addEventListener('change', cargarHorarios);
fecha.addEventListener('change', cargarHorarios);

document.getElementById('formCita').addEventListener('submit', function(e){
  if(!document.querySelector('input[name="hora"]:checked')){
    e.preventDefault();
    alert('Selecciona un horario disponible.');
  }
});
</script>

<?php include 'includes/footer.php'; ?>
