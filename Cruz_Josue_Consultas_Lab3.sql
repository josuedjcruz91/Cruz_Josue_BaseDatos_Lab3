-- 8 consultas del negocio (PostgreSQL)
-- 1. Declaraciones de importacion en octubre 2026 por pais
SELECT p.nombre AS pais, COUNT(*) AS declaraciones FROM declaracion d JOIN pais p ON p.id_pais=d.id_pais WHERE d.regimen='Importacion' AND d.fecha >= DATE '2026-10-01' AND d.fecha < DATE '2026-11-01' GROUP BY p.nombre ORDER BY declaraciones DESC;
-- 2. Productos retenidos y su bodega
SELECT b.nombre AS bodega, p.descripcion AS producto, SUM(i.cantidad) AS unidades FROM inventario i JOIN bodega b ON b.id_bodega=i.id_bodega JOIN producto p ON p.id_producto=i.id_producto WHERE i.estado='Retenido' GROUP BY b.nombre,p.descripcion ORDER BY b.nombre,p.descripcion;
-- 3. Pais con mayor numero de declaraciones (no contenedores: el modelo de 9 tablas no los registra)
SELECT p.nombre,COUNT(*) AS total FROM declaracion d JOIN pais p ON p.id_pais=d.id_pais GROUP BY p.nombre ORDER BY total DESC,p.nombre LIMIT 1;
-- 4. Importador con mayor valor declarado
SELECT imp.nombre,SUM(dd.valor_declarado) AS valor_total FROM declaracion d JOIN importador imp ON imp.id_importador=d.id_importador JOIN detalle_declaracion dd ON dd.id_declaracion=d.id_declaracion GROUP BY imp.nombre ORDER BY valor_total DESC LIMIT 1;
-- 5. Detalle de declaraciones retenidas
SELECT d.numero,d.fecha,p.descripcion,dd.cantidad,dd.valor_declarado FROM declaracion d JOIN detalle_declaracion dd ON dd.id_declaracion=d.id_declaracion JOIN producto p ON p.id_producto=dd.id_producto WHERE d.estado='Retenida' ORDER BY d.fecha,d.numero;
-- 6. Existencias por producto en todas las bodegas
SELECT p.descripcion,SUM(i.cantidad) AS stock_total FROM inventario i JOIN producto p ON p.id_producto=i.id_producto GROUP BY p.descripcion ORDER BY stock_total DESC;
-- 7. Mercancias por categoria y estado de inventario
SELECT c.descripcion AS categoria,i.estado,SUM(i.cantidad) AS unidades FROM inventario i JOIN producto p ON p.id_producto=i.id_producto JOIN categoria c ON c.id_categoria=p.id_categoria GROUP BY c.descripcion,i.estado ORDER BY c.descripcion,i.estado;
-- 8. Declaraciones y agente aduanal responsable
SELECT a.nombre AS agente,d.regimen,COUNT(*) AS total FROM declaracion d JOIN agente_aduanal a ON a.id_agente=d.id_agente WHERE d.fecha >= DATE '2026-10-01' GROUP BY a.nombre,d.regimen ORDER BY total DESC,a.nombre;
