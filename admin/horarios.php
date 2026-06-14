<?php
include '_top.php';

$msg = '';
$err = '';

if (isset($_GET['eliminar'])) {
    $id = (int)$_GET['eliminar'];
    $pdo->prepare("UPDATE horarios_doctores SET activo=0 WHERE id_horario=?")->execute([$id]);
    $msg = 'Horario eliminado correctamente.';
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $accion = $_POST['accion'] ?? 'crear';
    $idHorario = (int)($_POST['id_horario'] ?? 0);
    $idDoctor = (int)($_POST['id_doctor'] ?? 0);
    $dia = $_POST['dia'] ?? '';
    $inicio = $_POST['inicio'] ?? '';
    $fin = $_POST['fin'] ?? '';

    if (!$idDoctor || !$dia || !$inicio || !$fin) {
        $err = 'Completa todos los campos del horario.';
    } elseif ($fin <= $inicio) {
        $err = 'La hora fin debe ser mayor que la hora inicio.';
    } else {
        $diasValidos = ['Lunes','Martes','Miércoles','Jueves','Viernes','Sábado','Domingo'];
        if (!in_array($dia, $diasValidos, true)) {
            $err = 'Día de la semana no válido.';
        } else {
            $duplicado = $pdo->prepare("SELECT id_horario FROM horarios_doctores WHERE id_doctor=? AND dia_semana=? AND activo=1 AND id_horario<>? AND (? < hora_fin AND ? > hora_inicio)");
            $duplicado->execute([$idDoctor, $dia, $idHorario, $inicio, $fin]);

            if ($duplicado->fetch()) {
                $err = 'El horario se cruza con otro horario activo del mismo doctor.';
            } elseif ($accion === 'editar' && $idHorario) {
                $pdo->prepare("UPDATE horarios_doctores SET id_doctor=?, dia_semana=?, hora_inicio=?, hora_fin=? WHERE id_horario=?")
                    ->execute([$idDoctor, $dia, $inicio, $fin, $idHorario]);
                $msg = 'Horario actualizado correctamente.';
            } else {
                $pdo->prepare("INSERT INTO horarios_doctores(id_doctor,dia_semana,hora_inicio,hora_fin,activo) VALUES(?,?,?,?,1)")
                    ->execute([$idDoctor, $dia, $inicio, $fin]);
                $msg = 'Horario agregado correctamente.';
            }
        }
    }
}

$docs = $pdo->query("SELECT d.id_doctor,u.nombre FROM doctores d JOIN usuarios u ON d.id_usuario=u.id_usuario WHERE d.activo=1 ORDER BY u.nombre")->fetchAll();
$hor = $pdo->query("SELECT h.*,u.nombre doctor FROM horarios_doctores h JOIN doctores d ON h.id_doctor=d.id_doctor JOIN usuarios u ON d.id_usuario=u.id_usuario WHERE h.activo=1 ORDER BY doctor,dia_semana,hora_inicio")->fetchAll();
$dias = ['Lunes','Martes','Miércoles','Jueves','Viernes','Sábado','Domingo'];
?>

<h1>Horarios de doctores</h1>

<?php if($msg): ?><div class="alert ok"><?= htmlspecialchars($msg) ?></div><?php endif; ?>
<?php if($err): ?><div class="alert error"><?= htmlspecialchars($err) ?></div><?php endif; ?>

<div class="box form">
    <h2>Agregar horario</h2>
    <form method="post">
        <input type="hidden" name="accion" value="crear">

        <label>Doctor</label>
        <select name="id_doctor" required>
            <option value="">Selecciona un doctor</option>
            <?php foreach($docs as $d): ?>
                <option value="<?= $d['id_doctor'] ?>"><?= htmlspecialchars($d['nombre']) ?></option>
            <?php endforeach; ?>
        </select>

        <label>Día</label>
        <select name="dia" required>
            <?php foreach($dias as $dia): ?>
                <option><?= htmlspecialchars($dia) ?></option>
            <?php endforeach; ?>
        </select>

        <label>Hora inicio</label>
        <input type="time" name="inicio" required>

        <label>Hora fin</label>
        <input type="time" name="fin" required>

        <button class="btn">Agregar</button>
    </form>
</div>

<table>
<tr>
    <th>Doctor</th>
    <th>Día</th>
    <th>Inicio</th>
    <th>Fin</th>
    <th>Acciones</th>
</tr>
<?php foreach($hor as $h): ?>
<tr>
    <td><?= htmlspecialchars($h['doctor']) ?></td>
    <td><?= htmlspecialchars($h['dia_semana']) ?></td>
    <td><?= htmlspecialchars(substr($h['hora_inicio'],0,5)) ?></td>
    <td><?= htmlspecialchars(substr($h['hora_fin'],0,5)) ?></td>
    <td class="acciones">
        <a href="#editar<?= $h['id_horario'] ?>">Editar</a>
        <a href="?eliminar=<?= $h['id_horario'] ?>" onclick="return confirm('¿Eliminar este horario?')">Eliminar</a>
    </td>
</tr>
<?php endforeach; ?>
</table>

<?php foreach($hor as $h): ?>
<div class="modal" id="editar<?= $h['id_horario'] ?>">
    <div class="modal-card">
        <a class="modal-close" href="#">×</a>
        <h2>Editar horario</h2>
        <form method="post" class="form">
            <input type="hidden" name="accion" value="editar">
            <input type="hidden" name="id_horario" value="<?= $h['id_horario'] ?>">

            <label>Doctor</label>
            <select name="id_doctor" required>
                <?php foreach($docs as $d): ?>
                    <option value="<?= $d['id_doctor'] ?>" <?= $d['id_doctor']==$h['id_doctor'] ? 'selected' : '' ?>><?= htmlspecialchars($d['nombre']) ?></option>
                <?php endforeach; ?>
            </select>

            <label>Día</label>
            <select name="dia" required>
                <?php foreach($dias as $dia): ?>
                    <option <?= $dia==$h['dia_semana'] ? 'selected' : '' ?>><?= htmlspecialchars($dia) ?></option>
                <?php endforeach; ?>
            </select>

            <label>Hora inicio</label>
            <input type="time" name="inicio" value="<?= htmlspecialchars(substr($h['hora_inicio'],0,5)) ?>" required>

            <label>Hora fin</label>
            <input type="time" name="fin" value="<?= htmlspecialchars(substr($h['hora_fin'],0,5)) ?>" required>

            <button class="btn">Guardar cambios</button>
        </form>
    </div>
</div>
<?php endforeach; ?>

<?php include '_bottom.php'; ?>
