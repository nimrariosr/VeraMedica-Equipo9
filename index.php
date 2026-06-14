<?php
require 'config/conexion.php';
include 'includes/header.php';

$productos = $pdo->query("SELECT p.*, c.nombre categoria FROM productos p LEFT JOIN categorias c ON p.id_categoria=c.id_categoria WHERE p.activo=1 AND p.stock>0 ORDER BY RAND() LIMIT 3")->fetchAll();

$diaActual = [
    'Monday' => 'Lunes',
    'Tuesday' => 'Martes',
    'Wednesday' => 'Miércoles',
    'Thursday' => 'Jueves',
    'Friday' => 'Viernes',
    'Saturday' => 'Sábado',
    'Sunday' => 'Domingo'
][date('l')];

$promosStmt = $pdo->query("
    SELECT *
    FROM promociones
    WHERE activo = 1
    AND (fecha_inicio IS NULL OR fecha_inicio = '0000-00-00' OR fecha_inicio <= CURDATE())
    AND (fecha_fin IS NULL OR fecha_fin = '0000-00-00' OR fecha_fin >= CURDATE())
    ORDER BY fecha_fin IS NULL DESC, fecha_fin ASC, id_promocion DESC
    LIMIT 3
");
$promos = $promosStmt->fetchAll();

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

function promoParaProductoInicio($producto, $promos) {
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

$numeroFarmacia = '522291145255';
$mensajeWA = urlencode('Te damos la bienvenida al canal oficial de Farmacia VeraMedica envía este mensaje para continuar.');
$linkWA = "https://wa.me/$numeroFarmacia?text=$mensajeWA";

function srcProductoInicio($imagen) {
    if (!$imagen) return 'assets/img/paracetamol.jpg';
    if (str_starts_with($imagen, 'uploads/')) return htmlspecialchars($imagen);
    return 'assets/img/' . htmlspecialchars($imagen);
}

function formatoFechaPromo($fecha) {
    if (!$fecha || $fecha === '0000-00-00') return 'Sin límite';
    return htmlspecialchars($fecha);
}

function textoAplicacionPromoInicio($promo) {
    if (($promo['tipo_aplicacion'] ?? 'todos') === 'producto') return 'Producto específico';
    if (($promo['tipo_aplicacion'] ?? 'todos') === 'categoria') return 'Categoría seleccionada';
    return 'Todos los productos';
}
?>

<section class="hero">
    <h1>Farmacia VeraMedica</h1>
    <p>Medicamentos genéricos de calidad y servicios médicos profesionales.</p>
</section>

<div class="container">

    <div class="promo-row">

        <?php if($promos): ?>

            <?php foreach($promos as $promo): ?>

                <div class="promo-banner">
                    <div class="promo-discount">
                        <strong><?= (int)$promo['descuento'] ?>%</strong>
                        <span>DESCUENTO</span>
                    </div>

                    <div class="promo-info">
                        <small>PROMOCIÓN ACTIVA</small>
                        <h3><?= htmlspecialchars($promo['titulo']) ?></h3>
                        <p><?= htmlspecialchars($promo['descripcion']) ?></p>

                        <p style="font-size:13px;margin-top:6px;">
                            Vigencia:
                            <?= formatoFechaPromo($promo['fecha_inicio']) ?>
                            al
                            <?= formatoFechaPromo($promo['fecha_fin']) ?>
                        </p>

                        <?php if(!empty($promo['dia_semana'])): ?>
                            
                        <?php else: ?>
                            <p style="font-size:13px;margin-top:6px;">
                                Día de aplicación: Todos los días
                            </p>
                        <?php endif; ?>


                        <?php
                            $diaPromo = trim($promo['dia_semana'] ?? '');
                            $aplicaHoy = ($diaPromo === '' || $diaPromo === $diaActual);
                        ?>

                      

                        <a href="catalogo.php">Ver productos</a>
                    </div>
                </div>

            <?php endforeach; ?>

        <?php else: ?>

            <div class="promo-banner">
                <div class="promo-discount">
                    <strong>0%</strong>
                    <span>PROMO</span>
                </div>

                <div class="promo-info">
                    <small>PROMOCIONES</small>
                    <h3>Sin promociones vigentes</h3>
                    <p>Por el momento no hay promociones activas.</p>
                    <p style="font-size:13px;font-weight:bold;color:#fff;">Estado: Sin promoción activa</p>
                    <a href="catalogo.php">Ver catálogo</a>
                </div>
            </div>

        <?php endif; ?>

        <div class="consulta-banner">
            <div class="consulta-icon">🩺</div>
            <div class="consulta-info">
                <small>CONSULTORIO EN FARMACIA</small>
                <h3>Consulta médica aquí mismo</h3>
                <p>Agenda tu cita y recibe confirmación automática por correo electrónico.</p>

                <div class="banner-actions">
                    <a class="btn-light" href="citas.php">Agendar cita</a>
                    <a class="btn-light" href="<?= $linkWA ?>" target="_blank">WhatsApp</a>
                </div>
            </div>
        </div>

    </div>

    <h1>Productos Destacados</h1>

    <div class="cards">
        <?php foreach($productos as $p): ?>
            <div class="card">
                <img src="<?= srcProductoInicio($p['imagen']) ?>" alt="<?= htmlspecialchars($p['nombre']) ?>">
                <h2><?= htmlspecialchars($p['nombre']) ?></h2>
                <p><?= htmlspecialchars($p['descripcion']) ?></p>

                <?php $promoProducto = promoParaProductoInicio($p, $promosAplicables); ?>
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

                <span class="badge"><?= $p['stock']>0 ? 'Disponible' : 'No Disponible' ?></span>
            </div>
        <?php endforeach; ?>
    </div>

</div>

<?php include 'includes/footer.php'; ?>
