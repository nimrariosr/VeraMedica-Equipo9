<?php
include '_top.php';

$msg = '';
$err = '';

function diaActualEsp() {
    return [
        'Monday' => 'Lunes',
        'Tuesday' => 'Martes',
        'Wednesday' => 'Miércoles',
        'Thursday' => 'Jueves',
        'Friday' => 'Viernes',
        'Saturday' => 'Sábado',
        'Sunday' => 'Domingo'
    ][date('l')];
}

function estadoPromocion($p) {
    $hoy = date('Y-m-d');
    $diaHoy = diaActualEsp();

    if ((int)$p['activo'] !== 1) {
        return ['Inactiva', 'bad'];
    }

    if (!empty($p['fecha_inicio']) && $p['fecha_inicio'] !== '0000-00-00' && $p['fecha_inicio'] > $hoy) {
        return ['Programada por fecha', 'warn'];
    }

    if (!empty($p['fecha_fin']) && $p['fecha_fin'] !== '0000-00-00' && $p['fecha_fin'] < $hoy) {
        return ['Vencida', 'bad'];
    }

    if (!empty($p['dia_semana']) && $p['dia_semana'] !== $diaHoy) {
        return ['Visible, no aplica hoy', 'warn'];
    }

    return ['Activa hoy', 'ok'];
}

function textoAplicacion($p) {
    if (($p['tipo_aplicacion'] ?? 'todos') === 'producto') {
        return 'Producto: ' . ($p['producto_nombre'] ?? 'No seleccionado');
    }

    if (($p['tipo_aplicacion'] ?? 'todos') === 'categoria') {
        return 'Categoría: ' . ($p['categoria_nombre'] ?? 'No seleccionada');
    }

    return 'Todos los productos';
}

if (isset($_GET['desactivar'])) {
    $id = (int)$_GET['desactivar'];
    $pdo->prepare("UPDATE promociones SET activo=0 WHERE id_promocion=?")->execute([$id]);
    $msg = 'Promoción desactivada correctamente.';
}

if (isset($_GET['activar'])) {
    $id = (int)$_GET['activar'];
    $pdo->prepare("UPDATE promociones SET activo=1 WHERE id_promocion=?")->execute([$id]);
    $msg = 'Promoción activada correctamente.';
}

if (isset($_GET['eliminar'])) {
    $id = (int)$_GET['eliminar'];
    $pdo->prepare("DELETE FROM promociones WHERE id_promocion=?")->execute([$id]);
    $msg = 'Promoción eliminada correctamente.';
}

$editar = null;
if (isset($_GET['editar'])) {
    $stmt = $pdo->prepare("SELECT * FROM promociones WHERE id_promocion=?");
    $stmt->execute([(int)$_GET['editar']]);
    $editar = $stmt->fetch();
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $titulo = trim($_POST['titulo'] ?? '');
    $descripcion = trim($_POST['descripcion'] ?? '');
    $descuento = (int)($_POST['descuento'] ?? 0);
    $dia_semana = trim($_POST['dia_semana'] ?? '');
    $tipo_aplicacion = trim($_POST['tipo_aplicacion'] ?? 'todos');
    $id_categoria = !empty($_POST['id_categoria']) ? (int)$_POST['id_categoria'] : null;
    $id_producto = !empty($_POST['id_producto']) ? (int)$_POST['id_producto'] : null;
    $diasPermitidos = ['', 'Lunes', 'Martes', 'Miércoles', 'Jueves', 'Viernes', 'Sábado', 'Domingo'];
    $tiposPermitidos = ['todos', 'categoria', 'producto'];
    $inicio = !empty($_POST['inicio']) ? $_POST['inicio'] : null;
    $fin = !empty($_POST['fin']) ? $_POST['fin'] : null;
    $activo = isset($_POST['activo']) ? 1 : 0;
    $id = (int)($_POST['id_promocion'] ?? 0);

    if ($titulo === '') {
        $err = 'El título de la promoción es obligatorio.';
    } elseif ($descuento < 0 || $descuento > 100) {
        $err = 'El descuento debe estar entre 0 y 100.';
    } elseif (!in_array($dia_semana, $diasPermitidos, true)) {
        $err = 'Selecciona un día de aplicación válido.';
    } elseif (!in_array($tipo_aplicacion, $tiposPermitidos, true)) {
        $err = 'Selecciona a qué productos aplica la promoción.';
    } elseif ($tipo_aplicacion === 'categoria' && !$id_categoria) {
        $err = 'Selecciona una categoría para esta promoción.';
    } elseif ($tipo_aplicacion === 'producto' && !$id_producto) {
        $err = 'Selecciona un producto para esta promoción.';
    } elseif ($inicio && $fin && $inicio > $fin) {
        $err = 'La fecha de inicio no puede ser mayor que la fecha final.';
    } else {
        if ($tipo_aplicacion !== 'categoria') $id_categoria = null;
        if ($tipo_aplicacion !== 'producto') $id_producto = null;

        if ($id > 0) {
            $stmt = $pdo->prepare("UPDATE promociones SET titulo=?, descripcion=?, descuento=?, dia_semana=?, tipo_aplicacion=?, id_categoria=?, id_producto=?, fecha_inicio=?, fecha_fin=?, activo=? WHERE id_promocion=?");
            $stmt->execute([$titulo, $descripcion, $descuento, ($dia_semana !== '' ? $dia_semana : null), $tipo_aplicacion, $id_categoria, $id_producto, $inicio, $fin, $activo, $id]);
            $msg = 'Promoción actualizada correctamente.';
            $editar = null;
        } else {
            $stmt = $pdo->prepare("INSERT INTO promociones(titulo, descripcion, descuento, dia_semana, tipo_aplicacion, id_categoria, id_producto, fecha_inicio, fecha_fin, activo) VALUES(?,?,?,?,?,?,?,?,?,?)");
            $stmt->execute([$titulo, $descripcion, $descuento, ($dia_semana !== '' ? $dia_semana : null), $tipo_aplicacion, $id_categoria, $id_producto, $inicio, $fin, $activo]);
            $msg = 'Promoción agregada correctamente.';
        }
    }
}

$categorias = $pdo->query("SELECT * FROM categorias ORDER BY nombre")->fetchAll();
$productos = $pdo->query("SELECT id_producto, nombre FROM productos WHERE activo=1 ORDER BY nombre")->fetchAll();

$promos = $pdo->query("
    SELECT pr.*, c.nombre categoria_nombre, p.nombre producto_nombre
    FROM promociones pr
    LEFT JOIN categorias c ON pr.id_categoria = c.id_categoria
    LEFT JOIN productos p ON pr.id_producto = p.id_producto
    ORDER BY pr.activo DESC, pr.fecha_fin IS NULL DESC, pr.fecha_fin DESC, pr.id_promocion DESC
")->fetchAll();

if ($msg) echo "<div class='alert ok'>$msg</div>";
if ($err) echo "<div class='alert error'>$err</div>";
?>

<h1>Promociones</h1>
<p>Las promociones se pueden aplicar a todos los productos, a una categoría o a un producto específico. Si un producto coincide con dos promociones, gana la promoción más específica del producto.</p>

<div class="box form">
    <h2><?= $editar ? 'Editar promoción' : 'Agregar promoción' ?></h2>

    <form method="post">
        <?php if($editar): ?>
            <input type="hidden" name="id_promocion" value="<?= (int)$editar['id_promocion'] ?>">
        <?php endif; ?>

        <label>Título</label>
        <input name="titulo" placeholder="Ejemplo: Domingos de ahorro" required value="<?= htmlspecialchars($editar['titulo'] ?? '') ?>">

        <label>Descripción</label>
        <textarea name="descripcion" placeholder="Describe la promoción"><?= htmlspecialchars($editar['descripcion'] ?? '') ?></textarea>

        <label>Descuento (%)</label>
        <input type="number" name="descuento" min="0" max="100" required value="<?= htmlspecialchars($editar['descuento'] ?? '0') ?>">

        <label>Día de aplicación</label>
        <select name="dia_semana">
            <?php
            $diasPromo = ['', 'Lunes', 'Martes', 'Miércoles', 'Jueves', 'Viernes', 'Sábado', 'Domingo'];
            $diaSeleccionado = $editar['dia_semana'] ?? '';
            foreach($diasPromo as $dia):
                $textoDia = $dia === '' ? 'Todos los días' : $dia;
            ?>
                <option value="<?= htmlspecialchars($dia) ?>" <?= $diaSeleccionado === $dia ? 'selected' : '' ?>>
                    <?= htmlspecialchars($textoDia) ?>
                </option>
            <?php endforeach; ?>
        </select>

        <label>¿A qué aplica?</label>
        <?php $tipoSeleccionado = $editar['tipo_aplicacion'] ?? 'todos'; ?>
        <select name="tipo_aplicacion" id="tipo_aplicacion">
            <option value="todos" <?= $tipoSeleccionado === 'todos' ? 'selected' : '' ?>>Todos los productos</option>
            <option value="categoria" <?= $tipoSeleccionado === 'categoria' ? 'selected' : '' ?>>Una categoría</option>
            <option value="producto" <?= $tipoSeleccionado === 'producto' ? 'selected' : '' ?>>Un producto específico</option>
        </select>

        <div id="campo_categoria">
            <label>Categoría</label>
            <select name="id_categoria">
                <option value="">Selecciona categoría</option>
                <?php foreach($categorias as $cat): ?>
                    <option value="<?= (int)$cat['id_categoria'] ?>" <?= ((int)($editar['id_categoria'] ?? 0) === (int)$cat['id_categoria']) ? 'selected' : '' ?>>
                        <?= htmlspecialchars($cat['nombre']) ?>
                    </option>
                <?php endforeach; ?>
            </select>
        </div>

        <div id="campo_producto">
            <label>Producto</label>
            <select name="id_producto">
                <option value="">Selecciona producto</option>
                <?php foreach($productos as $prod): ?>
                    <option value="<?= (int)$prod['id_producto'] ?>" <?= ((int)($editar['id_producto'] ?? 0) === (int)$prod['id_producto']) ? 'selected' : '' ?>>
                        <?= htmlspecialchars($prod['nombre']) ?>
                    </option>
                <?php endforeach; ?>
            </select>
        </div>

        <div class="grid2">
            <div>
                <label>Fecha inicio</label>
                <input type="date" name="inicio" value="<?= htmlspecialchars($editar['fecha_inicio'] ?? '') ?>">
            </div>

            <div>
                <label>Fecha fin</label>
                <input type="date" name="fin" value="<?= htmlspecialchars($editar['fecha_fin'] ?? '') ?>">
            </div>
        </div>

        <label style="display:flex;gap:8px;align-items:center;margin:8px 0 14px">
            <input type="checkbox" name="activo" value="1" style="width:auto" <?= (!$editar || (int)$editar['activo'] === 1) ? 'checked' : '' ?>>
            Promoción activa
        </label>

        <button class="btn">Guardar promoción</button>

        <?php if($editar): ?>
            <a class="btn" href="promociones.php">Cancelar edición</a>
        <?php endif; ?>
    </form>
</div>

<div class="table-responsive" style="margin-top:22px">
<table>
    <tr>
        <th>Título</th>
        <th>Descuento</th>
        <th>Día</th>
        <th>Aplica a</th>
        <th>Vigencia</th>
        <th>Estado real</th>
        <th>Acciones</th>
    </tr>

    <?php if(count($promos) > 0): ?>
        <?php foreach($promos as $p): ?>
            <?php [$estadoTxt, $estadoClass] = estadoPromocion($p); ?>
            <tr>
                <td>
                    <b><?= htmlspecialchars($p['titulo']) ?></b><br>
                    <small><?= htmlspecialchars($p['descripcion']) ?></small>
                </td>
                <td><?= (int)$p['descuento'] ?>%</td>
                <td><?= !empty($p['dia_semana']) ? htmlspecialchars($p['dia_semana']) : 'Todos' ?></td>
                <td><?= htmlspecialchars(textoAplicacion($p)) ?></td>
                <td>
                    <?= $p['fecha_inicio'] ? htmlspecialchars($p['fecha_inicio']) : 'Sin inicio' ?>
                    a
                    <?= $p['fecha_fin'] ? htmlspecialchars($p['fecha_fin']) : 'Sin fin' ?>
                </td>
                <td>
                    <span class="badge <?= $estadoClass === 'bad' ? 'bad' : '' ?>">
                        <?= htmlspecialchars($estadoTxt) ?>
                    </span>
                </td>
                <td class="acciones">
                    <a href="?editar=<?= (int)$p['id_promocion'] ?>">Editar</a>

                    <?php if((int)$p['activo'] === 1): ?>
                        <a href="?desactivar=<?= (int)$p['id_promocion'] ?>" onclick="return confirm('¿Desactivar promoción?')">Desactivar</a>
                    <?php else: ?>
                        <a href="?activar=<?= (int)$p['id_promocion'] ?>">Activar</a>
                    <?php endif; ?>

                    <a href="?eliminar=<?= (int)$p['id_promocion'] ?>" onclick="return confirm('¿Seguro que deseas eliminar esta promoción?')">Eliminar</a>
                </td>
            </tr>
        <?php endforeach; ?>
    <?php else: ?>
        <tr><td colspan="7">No hay promociones registradas.</td></tr>
    <?php endif; ?>
</table>
</div>

<script>
function mostrarCamposPromo(){
    const tipo = document.getElementById('tipo_aplicacion').value;
    document.getElementById('campo_categoria').style.display = tipo === 'categoria' ? 'block' : 'none';
    document.getElementById('campo_producto').style.display = tipo === 'producto' ? 'block' : 'none';
}
document.getElementById('tipo_aplicacion').addEventListener('change', mostrarCamposPromo);
mostrarCamposPromo();
</script>

<?php include '_bottom.php'; ?>
