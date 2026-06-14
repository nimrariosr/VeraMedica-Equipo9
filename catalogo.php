<?php
require 'config/conexion.php';
include 'includes/header.php';

$q = $_GET['q'] ?? '';

$where = ["p.activo = 1"];
$params = [];

if ($q != '') {
    $where[] = "p.nombre LIKE ?";
    $params[] = "%".$q."%";
}

if (!empty($_GET['categoria'])) {
    $where[] = "p.id_categoria = ?";
    $params[] = $_GET['categoria'];
}

if (isset($_GET['disponibilidad']) && $_GET['disponibilidad'] !== '') {
    if ($_GET['disponibilidad'] == '1') {
        $where[] = "p.stock > 0";
    }

    if ($_GET['disponibilidad'] == '0') {
        $where[] = "p.stock <= 0";
    }
}

$sql = "
SELECT p.*, c.nombre categoria
FROM productos p
LEFT JOIN categorias c
ON p.id_categoria = c.id_categoria
WHERE ".implode(" AND ", $where)."
ORDER BY p.nombre
";

$stmt = $pdo->prepare($sql);
$stmt->execute($params);
$productos = $stmt->fetchAll();

$diaActual = [
    'Monday' => 'Lunes',
    'Tuesday' => 'Martes',
    'Wednesday' => 'Miércoles',
    'Thursday' => 'Jueves',
    'Friday' => 'Viernes',
    'Saturday' => 'Sábado',
    'Sunday' => 'Domingo'
][date('l')];

$promosAplicablesStmt = $pdo->prepare("
    SELECT *
    FROM promociones
    WHERE activo = 1
    AND (fecha_inicio IS NULL OR fecha_inicio = '0000-00-00' OR fecha_inicio <= CURDATE())
    AND (fecha_fin IS NULL OR fecha_fin = '0000-00-00' OR fecha_fin >= CURDATE())
    AND (dia_semana IS NULL OR dia_semana = '' OR dia_semana = ?)
    ORDER BY descuento DESC, id_promocion DESC
");
$promosAplicablesStmt->execute([$diaActual]);
$promosAplicables = $promosAplicablesStmt->fetchAll();

function promoParaProducto($producto, $promos) {
    $mejor = null;
    $mejorPrioridad = 0;

    foreach ($promos as $promo) {
        $tipo = $promo['tipo_aplicacion'] ?? 'todos';
        $prioridad = 0;

        if ($tipo === 'producto' && (int)($promo['id_producto'] ?? 0) === (int)$producto['id_producto']) {
            $prioridad = 3;
        } elseif ($tipo === 'categoria' && (int)($promo['id_categoria'] ?? 0) === (int)$producto['id_categoria']) {
            $prioridad = 2;
        } elseif ($tipo === 'todos') {
            $prioridad = 1;
        }

        if ($prioridad > 0) {
            if (!$mejor || $prioridad > $mejorPrioridad || ($prioridad === $mejorPrioridad && (int)$promo['descuento'] > (int)$mejor['descuento'])) {
                $mejor = $promo;
                $mejorPrioridad = $prioridad;
            }
        }
    }

    return $mejor;
}

function srcProducto($imagen) {
    if (!$imagen) return 'assets/img/paracetamol.jpg';

    if (str_starts_with($imagen, 'uploads/')) {
        return $imagen;
    }

    return 'assets/img/' . $imagen;
}
?>

<div class="searchbar">
    <h1>Buscador de Medicamentos</h1>

    <form method="GET">
        <input
            name="q"
            placeholder="Buscar medicamento"
            value="<?= htmlspecialchars($q) ?>"
        >
    </form>
</div>

<div class="container full-width catalogo-layout">

    <aside class="filtros box">

        <form method="GET">

            <h1>Filtros</h1>

            <p><b>Categoría</b></p>

            <select name="categoria">
                <option value="">Todas</option>

                <?php
                $cats = $pdo->query("
                    SELECT *
                    FROM categorias
                    ORDER BY nombre
                ");

                foreach($cats as $c){
                    $selected = (($_GET['categoria'] ?? '') == $c['id_categoria'])
                    ? 'selected'
                    : '';

                    echo "
                    <option value='{$c['id_categoria']}' $selected>
                        {$c['nombre']}
                    </option>";
                }
                ?>
            </select>

            <p><b>Disponibilidad</b></p>

            <select name="disponibilidad">
                <option value="">Todos</option>

                <option value="1"
                <?= (($_GET['disponibilidad'] ?? '') == '1') ? 'selected' : '' ?>>
                    Disponibles
                </option>

                <option value="0"
                <?= (($_GET['disponibilidad'] ?? '') == '0') ? 'selected' : '' ?>>
                    No disponibles
                </option>
            </select>

            <br><br>

            <button type="submit" class="btn">
                Buscar
            </button>

            <a href="catalogo.php" class="btn">
                Ver todos
            </a>
        </form>

    </aside>

    <section>
        <div class="cards">

        <?php if(count($productos) > 0): ?>

            <?php foreach($productos as $p): ?>

                <a class="card product-card"
                   href="#producto<?= $p['id_producto'] ?>">

                    <img
                        src="<?= htmlspecialchars(srcProducto($p['imagen'])) ?>"
                        alt="<?= htmlspecialchars($p['nombre']) ?>"
                    >

                    <h2><?= htmlspecialchars($p['nombre']) ?></h2>

                    <p><?= htmlspecialchars($p['descripcion']) ?></p>

                    <?php $promoProducto = promoParaProducto($p, $promosAplicables); ?>
                    <?php if($promoProducto): ?>
                        <?php
                            $descuentoProducto = max(0, min(100, (int)$promoProducto['descuento']));
                            $precioDescuento = $p['precio'] - ($p['precio'] * $descuentoProducto / 100);
                        ?>
                        <p><del>$<?= number_format($p['precio'],2) ?> MXN</del></p>
                        <p><b>$<?= number_format($precioDescuento,2) ?> MXN</b></p>
                        <span class="badge"><?= htmlspecialchars($promoProducto['titulo']) ?> <?= $descuentoProducto ?>% OFF</span>
                    <?php else: ?>
                        <p>$<?= number_format($p['precio'],2) ?> MXN</p>
                    <?php endif; ?>

                    <span class="badge <?= $p['stock']<=0?'bad':'' ?>">
                        <?= $p['stock']>0 ? 'Disponible' : 'No Disponible' ?>
                    </span>

                </a>

                <div class="modal" id="producto<?= $p['id_producto'] ?>">
                    <div class="modal-card">

                        <a class="modal-close" href="#">×</a>

                        <img
                            src="<?= htmlspecialchars(srcProducto($p['imagen'])) ?>"
                            style="width:100%;height:220px;object-fit:contain;"
                        >

                        <h2>
                            <?= htmlspecialchars($p['nombre']) ?>
                        </h2>

                        <p>
                            <b>Descripción:</b>
                            <?= htmlspecialchars($p['descripcion']) ?>
                        </p>

                        <p>
                            <b>Categoría:</b>
                            <?= htmlspecialchars($p['categoria'] ?? 'Sin categoría') ?>
                        </p>

                        <?php $promoProductoModal = promoParaProducto($p, $promosAplicables); ?>
                        <?php if($promoProductoModal): ?>
                            <?php
                                $descuentoProductoModal = max(0, min(100, (int)$promoProductoModal['descuento']));
                                $precioDescuento = $p['precio'] - ($p['precio'] * $descuentoProductoModal / 100);
                            ?>
                            <p><b>Precio original:</b> <del>$<?= number_format($p['precio'],2) ?> MXN</del></p>
                            <p><b>Precio con descuento:</b> $<?= number_format($precioDescuento,2) ?> MXN</p>
                            <p><b>Promoción activa:</b> <?= htmlspecialchars($promoProductoModal['titulo']) ?> (<?= $descuentoProductoModal ?>% de descuento)</p>
                        <?php else: ?>
                            <p><b>Precio:</b> $<?= number_format($p['precio'],2) ?> MXN</p>
                        <?php endif; ?>

                        <p>
                            <b>Stock:</b>
                            <?= $p['stock'] ?>
                        </p>

                        <span class="badge <?= $p['stock']<=0?'bad':'' ?>">
                            <?= $p['stock']>0 ? 'Disponible' : 'No Disponible' ?>
                        </span>

                    </div>
                </div>

            <?php endforeach; ?>

        <?php else: ?>

            <div class="box" style="grid-column:1/-1;text-align:center;padding:35px;">
                <h2>No se encontraron medicamentos</h2>

                <?php if($q): ?>
                    <p>No hay resultados para: <b><?= htmlspecialchars($q) ?></b></p>
                <?php else: ?>
                    <p>No hay productos que coincidan con los filtros seleccionados.</p>
                <?php endif; ?>

                <a href="catalogo.php" class="btn">
                    Ver todos los productos
                </a>
            </div>

        <?php endif; ?>

        </div>
    </section>

</div>

<?php include 'includes/footer.php'; ?>