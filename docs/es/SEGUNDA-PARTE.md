# Segunda parte: el mapa

**Pulsa en una localidad para ir a ella**, y luego en sus salidas para moverte por el juego. En naranja, los pasos que piden algo; de puntos, los que no tienen vuelta.

<style>
.mapa{overflow:auto;border:1px solid #333;background:#07070c;max-height:560px}
.mapa .plano{position:relative}
.mapa svg{position:absolute;left:0;top:0}
.mapa a{position:absolute;width:128px;font-size:11px;line-height:1.25;text-align:center;text-decoration:none;color:#cfcfe6;background:#07070c}
.mapa img{display:block;width:128px;height:60px;border:2px solid #444;margin:0;image-rendering:pixelated}
.mapa a:hover img,.mapa a.aqui img{border-color:#ffd75f}
.mapa a.aqui{color:#ffd75f}
.sitio{border-top:1px solid #333;padding:14px 0}
.sitio img{width:512px;max-width:100%;image-rendering:pixelated}
.sitio .trad{color:#9a9ab4;font-style:italic}
.sitio .salidas a{display:inline-block;border:1px solid #555;padding:4px 10px;margin:3px 6px 3px 0;text-decoration:none}
.uno .sitio{display:none}
.uno .sitio.ver{display:block}
</style>
<div class="mapa" id="mapa-b"><div class="plano" style="width:1840px;height:1744px">
<svg width="1840" height="1744"><line x1="582" y1="44" x2="750" y2="44" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="44" x2="582" y2="160" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="44" x2="750" y2="160" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="44" x2="1086" y2="44" stroke="#6a6aa8" stroke-width="3"/><line x1="1086" y1="44" x2="1086" y2="160" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="160" x2="582" y2="160" stroke="#b8862f" stroke-width="3"/><line x1="414" y1="160" x2="414" y2="276" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="160" x2="582" y2="276" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="160" x2="582" y2="624" stroke="#b8862f" stroke-width="3"/><line x1="1086" y1="160" x2="1254" y2="160" stroke="#b8862f" stroke-width="3"/><line x1="1086" y1="160" x2="1086" y2="276" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="160" x2="1254" y2="276" stroke="#6a6aa8" stroke-width="3"/><line x1="246" y1="276" x2="414" y2="276" stroke="#6a6aa8" stroke-width="3"/><line x1="246" y1="276" x2="246" y2="392" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="276" x2="750" y2="276" stroke="#b8862f" stroke-width="3"/><line x1="750" y1="276" x2="750" y2="392" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="276" x2="1086" y2="276" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="276" x2="918" y2="392" stroke="#b8862f" stroke-width="3"/><line x1="1254" y1="276" x2="1422" y2="276" stroke="#b8862f" stroke-width="3"/><line x1="1422" y1="276" x2="1422" y2="392" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="624" x2="750" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="624" x2="414" y2="624" stroke="#b8862f" stroke-width="3" stroke-dasharray="7 6"/><line x1="750" y1="624" x2="918" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="624" x2="750" y2="508" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="624" x2="246" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="624" x2="414" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="740" x2="582" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="740" x2="246" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="740" x2="414" y2="856" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="856" x2="414" y2="972" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="856" x2="246" y2="856" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="972" x2="246" y2="972" stroke="#6a6aa8" stroke-width="3"/><line x1="246" y1="508" x2="246" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="246" y1="624" x2="78" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="246" y1="740" x2="78" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="246" y1="856" x2="78" y2="856" stroke="#6a6aa8" stroke-width="3"/><line x1="246" y1="972" x2="78" y2="972" stroke="#6a6aa8" stroke-width="3"/><line x1="78" y1="856" x2="1254" y2="856" stroke="#b8862f" stroke-width="3" stroke-dasharray="7 6"/><line x1="582" y1="740" x2="582" y2="856" stroke="#6a6aa8" stroke-width="3"/><line x1="1086" y1="856" x2="1254" y2="856" stroke="#6a6aa8" stroke-width="3"/><line x1="1086" y1="856" x2="1422" y2="856" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="856" x2="1422" y2="856" stroke="#6a6aa8" stroke-width="3"/><line x1="1422" y1="856" x2="1422" y2="972" stroke="#6a6aa8" stroke-width="3"/><line x1="1422" y1="1320" x2="1422" y2="1204" stroke="#6a6aa8" stroke-width="3"/><line x1="1422" y1="1320" x2="1590" y2="1320" stroke="#6a6aa8" stroke-width="3"/><line x1="1422" y1="1320" x2="1254" y2="1320" stroke="#b8862f" stroke-width="3"/><line x1="1422" y1="1088" x2="1422" y2="1204" stroke="#6a6aa8" stroke-width="3"/><line x1="1422" y1="1088" x2="1422" y2="972" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="1422" y1="1088" x2="1254" y2="1088" stroke="#6a6aa8" stroke-width="3"/><line x1="1422" y1="972" x2="1254" y2="1088" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="1088" x2="1086" y2="1204" stroke="#6a6aa8" stroke-width="3"/><line x1="1422" y1="1204" x2="1254" y2="1088" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="1422" y1="1204" x2="1422" y2="972" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="1590" y1="1320" x2="1590" y2="1436" stroke="#6a6aa8" stroke-width="3"/><line x1="1590" y1="1436" x2="1590" y2="1552" stroke="#6a6aa8" stroke-width="3"/><line x1="1590" y1="1552" x2="1590" y2="1668" stroke="#b8862f" stroke-width="3"/><line x1="1590" y1="1552" x2="1758" y2="1552" stroke="#b8862f" stroke-width="3"/><line x1="1590" y1="1552" x2="1422" y2="1552" stroke="#b8862f" stroke-width="3"/><line x1="1254" y1="1320" x2="1254" y2="1436" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="1436" x2="1086" y2="1552" stroke="#b8862f" stroke-width="3"/><line x1="1086" y1="1552" x2="918" y2="1668" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="1668" x2="1086" y2="1668" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="1668" x2="750" y2="1668" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="1668" x2="582" y2="1668" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="1668" x2="582" y2="1552" stroke="#b8862f" stroke-width="3"/><line x1="582" y1="1552" x2="582" y2="1436" stroke="#b8862f" stroke-width="3"/><line x1="582" y1="1436" x2="582" y2="1320" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="1320" x2="582" y2="1204" stroke="#b8862f" stroke-width="3" stroke-dasharray="7 6"/></svg>
<a href="#b10" style="left:518px;top:14px"><img src="../imagenes/loc_b_10.png" alt="La cámara de la urna">10. La cámara de la urna</a>
<a href="#b11" style="left:686px;top:14px"><img src="../imagenes/loc_b_11.png" alt="El tronco">11. El tronco</a>
<a href="#b12" style="left:1022px;top:14px"><img src="../imagenes/loc_b_12.png" alt="Los hongos">12. Los hongos</a>
<a href="#b13" style="left:350px;top:130px"><img src="../imagenes/loc_b_13.png" alt="El canalón">13. El canalón</a>
<a href="#b14" style="left:518px;top:130px"><img src="../imagenes/loc_b_14.png" alt="El suelo al rojo">14. El suelo al rojo</a>
<a href="#b15" style="left:686px;top:130px"><img src="../imagenes/loc_b_15.png" alt="Los cuatro nichos">15. Los cuatro nichos</a>
<a href="#b16" style="left:1022px;top:130px"><img src="../imagenes/loc_b_16.png" alt="La puerta de caoba">16. La puerta de caoba</a>
<a href="#b17" style="left:1190px;top:130px"><img src="../imagenes/loc_b_17.png" alt="Detrás de la puerta">17. Detrás de la puerta</a>
<a href="#b18" style="left:182px;top:246px"><img src="../imagenes/loc_b_18.png" alt="El mazo">18. El mazo</a>
<a href="#b19" style="left:350px;top:246px"><img src="../imagenes/loc_b_19.png" alt="La cámara del gas">19. La cámara del gas</a>
<a href="#b20" style="left:518px;top:246px"><img src="../imagenes/loc_b_20.png" alt="Los grabados">20. Los grabados</a>
<a href="#b21" style="left:686px;top:246px"><img src="../imagenes/loc_b_21.png" alt="La cámara de obsidiana">21. La cámara de obsidiana</a>
<a href="#b22" style="left:854px;top:246px"><img src="../imagenes/loc_b_22.png" alt="La trampa de los muros">22. La trampa de los muros</a>
<a href="#b23" style="left:1022px;top:246px"><img src="../imagenes/loc_b_23.png" alt="La alfombrilla">23. La alfombrilla</a>
<a href="#b24" style="left:1190px;top:246px"><img src="../imagenes/loc_b_24.png" alt="La losa y las argollas">24. La losa y las argollas</a>
<a href="#b25" style="left:1358px;top:246px"><img src="../imagenes/loc_b_25.png" alt="La calavera">25. La calavera</a>
<a href="#b26" style="left:182px;top:362px"><img src="../imagenes/loc_b_26.png" alt="El Popol Vuh">26. El Popol Vuh</a>
<a href="#b27" style="left:686px;top:362px"><img src="../imagenes/loc_b_27.png" alt="El Chilan Balam">27. El Chilan Balam</a>
<a href="#b28" style="left:854px;top:362px"><img src="../imagenes/loc_b_28.png" alt="Los Anales">28. Los Anales</a>
<a href="#b29" style="left:1358px;top:362px"><img src="../imagenes/loc_b_29.png" alt="El Libro de Totonicapan">29. El Libro de Totonicapan</a>
<a href="#b30" style="left:518px;top:594px"><img src="../imagenes/loc_b_30.png" alt="El muro de Xibalbá">30. El muro de Xibalbá</a>
<a href="#b31" style="left:686px;top:594px"><img src="../imagenes/loc_b_31.png" alt="El conducto">31. El conducto</a>
<a href="#b32" style="left:854px;top:594px"><img src="../imagenes/loc_b_32.png" alt="La cámara del sol">32. La cámara del sol</a>
<a href="#b33" style="left:686px;top:478px"><img src="../imagenes/loc_b_33.png" alt="El trastero">33. El trastero</a>
<a href="#b34" style="left:350px;top:594px"><img src="../imagenes/loc_b_34.png" alt="La entrada a Xibalbá">34. La entrada a Xibalbá</a>
<a href="#b35" style="left:350px;top:710px"><img src="../imagenes/loc_b_35.png" alt="La caverna, junto al lago">35. La caverna, junto al lago</a>
<a href="#b36" style="left:350px;top:826px"><img src="../imagenes/loc_b_36.png" alt="La caverna central">36. La caverna central</a>
<a href="#b37" style="left:350px;top:942px"><img src="../imagenes/loc_b_37.png" alt="La caverna sur">37. La caverna sur</a>
<a href="#b38" style="left:182px;top:478px"><img src="../imagenes/loc_b_38.png" alt="El rincón de Tezcatlipoca">38. El rincón de Tezcatlipoca</a>
<a href="#b39" style="left:182px;top:594px"><img src="../imagenes/loc_b_39.png" alt="La caverna este-oeste">39. La caverna este-oeste</a>
<a href="#b40" style="left:182px;top:710px"><img src="../imagenes/loc_b_40.png" alt="La cornisa del lago">40. La cornisa del lago</a>
<a href="#b41" style="left:182px;top:826px"><img src="../imagenes/loc_b_41.png" alt="La rampa">41. La rampa</a>
<a href="#b42" style="left:182px;top:942px"><img src="../imagenes/loc_b_42.png" alt="La cuesta">42. La cuesta</a>
<a href="#b43" style="left:14px;top:594px"><img src="../imagenes/loc_b_43.png" alt="El fondo de la caverna">43. El fondo de la caverna</a>
<a href="#b44" style="left:14px;top:710px"><img src="../imagenes/loc_b_44.png" alt="El final de la cornisa">44. El final de la cornisa</a>
<a href="#b45" style="left:14px;top:826px"><img src="../imagenes/loc_b_45.png" alt="La cascada">45. La cascada</a>
<a href="#b46" style="left:14px;top:942px"><img src="../imagenes/loc_b_46.png" alt="La cámara del hielo">46. La cámara del hielo</a>
<a href="#b47" style="left:518px;top:710px"><img src="../imagenes/loc_b_47.png" alt="El túnel lateral">47. El túnel lateral</a>
<a href="#b48" style="left:518px;top:826px"><img src="../imagenes/loc_b_48.png" alt="La cueva de Yum Kcimil">48. La cueva de Yum Kcimil</a>
<a href="#b49" style="left:1022px;top:826px"><img src="../imagenes/loc_b_49.png" alt="El desierto, oeste">49. El desierto, oeste</a>
<a href="#b50" style="left:1190px;top:826px"><img src="../imagenes/loc_b_50.png" alt="El desierto, centro">50. El desierto, centro</a>
<a href="#b51" style="left:1358px;top:826px"><img src="../imagenes/loc_b_51.png" alt="El desierto, este">51. El desierto, este</a>
<a href="#b52" style="left:1358px;top:1290px"><img src="../imagenes/loc_b_52.png" alt="Junto al humo">52. Junto al humo</a>
<a href="#b53" style="left:1358px;top:1058px"><img src="../imagenes/loc_b_53.png" alt="Zona árida, este">53. Zona árida, este</a>
<a href="#b54" style="left:1358px;top:942px"><img src="../imagenes/loc_b_54.png" alt="Zona árida, norte">54. Zona árida, norte</a>
<a href="#b55" style="left:1190px;top:1058px"><img src="../imagenes/loc_b_55.png" alt="Zona árida, oeste">55. Zona árida, oeste</a>
<a href="#b56" style="left:1022px;top:1174px"><img src="../imagenes/loc_b_56.png" alt="La gran roca">56. La gran roca</a>
<a href="#b57" style="left:1358px;top:1174px"><img src="../imagenes/loc_b_57.png" alt="El oasis">57. El oasis</a>
<a href="#b58" style="left:1526px;top:1290px"><img src="../imagenes/loc_b_58.png" alt="La calzada de los Gigantes">58. La calzada de los Gigantes</a>
<a href="#b59" style="left:1526px;top:1406px"><img src="../imagenes/loc_b_59.png" alt="El centro de la calzada">59. El centro de la calzada</a>
<a href="#b60" style="left:1526px;top:1522px"><img src="../imagenes/loc_b_60.png" alt="El extremo sur">60. El extremo sur</a>
<a href="#b61" style="left:1358px;top:1522px"><img src="../imagenes/loc_b_61.png" alt="La guarida de Sipac">61. La guarida de Sipac</a>
<a href="#b62" style="left:1694px;top:1522px"><img src="../imagenes/loc_b_62.png" alt="Las rocas que cantan">62. Las rocas que cantan</a>
<a href="#b63" style="left:1190px;top:1290px"><img src="../imagenes/loc_b_63.png" alt="El Lugar Humeante">63. El Lugar Humeante</a>
<a href="#b64" style="left:1526px;top:1638px"><img src="../imagenes/loc_b_64.png" alt="La ladera del volcán">64. La ladera del volcán</a>
<a href="#b65" style="left:1190px;top:1406px"><img src="../imagenes/loc_b_65.png" alt="La muralla de granito">65. La muralla de granito</a>
<a href="#b66" style="left:1022px;top:1522px"><img src="../imagenes/loc_b_66.png" alt="El paso">66. El paso</a>
<a href="#b67" style="left:854px;top:1638px"><img src="../imagenes/loc_b_67.png" alt="El valle">67. El valle</a>
<a href="#b68" style="left:1022px;top:1638px"><img src="../imagenes/loc_b_68.png" alt="El Árbol de la Vida">68. El Árbol de la Vida</a>
<a href="#b69" style="left:686px;top:1638px"><img src="../imagenes/loc_b_69.png" alt="El sendero frondoso">69. El sendero frondoso</a>
<a href="#b70" style="left:518px;top:1638px"><img src="../imagenes/loc_b_70.png" alt="El sendero yermo">70. El sendero yermo</a>
<a href="#b71" style="left:518px;top:1522px"><img src="../imagenes/loc_b_71.png" alt="El Lugar del Olvido">71. El Lugar del Olvido</a>
<a href="#b72" style="left:518px;top:1406px"><img src="../imagenes/loc_b_72.png" alt="Lo alto de la loma">72. Lo alto de la loma</a>
<a href="#b73" style="left:518px;top:1290px"><img src="../imagenes/loc_b_73.png" alt="La puerta del palacio">73. La puerta del palacio</a>
<a href="#b74" style="left:518px;top:1174px"><img src="../imagenes/loc_b_74.png" alt="Kukulkán">74. Kukulkán</a>
</div></div>
<p><button id="todas-b" hidden data-una="Ver una sola pantalla" data-todas="Ver todas las pantallas">Ver todas las pantallas</button></p>
<div id="sitios-b">
<div class="sitio" id="b10"><p><strong>10. La cámara de la urna</strong></p>
<p><img src="../imagenes/loc_b_10.png" alt="La cámara de la urna"></p>
<p>Estrecha cámara comunicada al Este y con un pasadizo en el suelo. Ves una urna en un rincón y a un metro sobre ella un soporte.</p>
<p>Aquí hay: un soporte, una urna, un cazo (en el soporte).</p>
<p class="salidas"><a href="#b11">Este: El tronco</a><br><a href="#b14">Bajar: El suelo al rojo</a></p>
</div>
<div class="sitio" id="b11"><p><strong>11. El tronco</strong></p>
<p><img src="../imagenes/loc_b_11.png" alt="El tronco"></p>
<p>Cámara comunicada por sus paredes Este y Oeste y con un pasadizo descendente.</p>
<p>Aquí hay: un tronco.</p>
<p><em>Aquí empieza la segunda parte, a oscuras.</em></p>
<p class="salidas"><a href="#b10">Oeste: La cámara de la urna</a><br><a href="#b15">Bajar: Los cuatro nichos</a><br><a href="#b12">Este: Los hongos</a></p>
</div>
<div class="sitio" id="b12"><p><strong>12. Los hongos</strong></p>
<p><img src="../imagenes/loc_b_12.png" alt="Los hongos"></p>
<p>En este lugar hay un pasillo que baja y una salida al Oeste. Las paredes están cubiertas de hongos.</p>
<p>Aquí hay: una esfera, un hongo (en la pared).</p>
<p class="salidas"><a href="#b11">Oeste: El tronco</a><br><a href="#b16">Bajar: La puerta de caoba</a></p>
</div>
<div class="sitio" id="b13"><p><strong>13. El canalón</strong></p>
<p><img src="../imagenes/loc_b_13.png" alt="El canalón"></p>
<p>Estrecha cámara de la que puedes salir al Sur o por un pasadizo que sigue bajando. En una pared ves un canalón por el que se distribuye agua a otras salas.</p>
<p>Aquí hay: un bastón de mando.</p>
<p class="salidas"><a href="#b14">Sur: El suelo al rojo</a> <em>(habiendo comido un hongo hace menos de ocho turnos)</em><br><a href="#b19">Bajar: La cámara del gas</a></p>
</div>
<div class="sitio" id="b14"><p><strong>14. El suelo al rojo</strong></p>
<p><img src="../imagenes/loc_b_14.png" alt="El suelo al rojo"></p>
<p>Esta sala se encuentra en medio de la escalera, que puedes usar para subir o bajar. Al Norte hay otra salida, y el suelo, por acción de algún volcán, está incandescente.</p>
<p class="salidas"><a href="#b13">Norte: El canalón</a> <em>(habiendo comido un hongo hace menos de ocho turnos)</em><br><a href="#b10">Subir: La cámara de la urna</a><br><a href="#b20">Bajar: Los grabados</a></p>
</div>
<div class="sitio" id="b15"><p><strong>15. Los cuatro nichos</strong></p>
<p><img src="../imagenes/loc_b_15.png" alt="Los cuatro nichos"></p>
<p>De esta estancia sólo puedes salir por el pasadizo ascendente. En una pared ves cuatro nichos.</p>
<p>Aquí hay: un estante.</p>
<p class="salidas"><a href="#b11">Subir: El tronco</a><br><a href="#b30">Bajar: El muro de Xibalbá</a> <em>(con los cuatro libros en el estante)</em></p>
</div>
<div class="sitio" id="b16"><p><strong>16. La puerta de caoba</strong></p>
<p><img src="../imagenes/loc_b_16.png" alt="La puerta de caoba"></p>
<p>Desde esta amplia cámara puedes subir o bajar por la escalera que la cruza. Hacia el Sur hay un pasillo, bloqueado por una sólida puerta.</p>
<p>Aquí hay: una llave (puesta por el otro lado de la puerta).</p>
<p class="salidas"><a href="#b17">Sur: Detrás de la puerta</a> <em>(con la puerta abierta)</em><br><a href="#b17">Entrar: Detrás de la puerta</a> <em>(con la puerta abierta)</em><br><a href="#b12">Subir: Los hongos</a><br><a href="#b23">Bajar: La alfombrilla</a></p>
</div>
<div class="sitio" id="b17"><p><strong>17. Detrás de la puerta</strong></p>
<p><img src="../imagenes/loc_b_17.png" alt="Detrás de la puerta"></p>
<p>Cámara estrecha comunicada hacia el Norte y desde cuyo suelo baja un pasillo escalonado.</p>
<p>Aquí hay: una vasija.</p>
<p class="salidas"><a href="#b16">Norte: La puerta de caoba</a><br><a href="#b16">Salir: La puerta de caoba</a><br><a href="#b24">Bajar: La losa y las argollas</a></p>
</div>
<div class="sitio" id="b18"><p><strong>18. El mazo</strong></p>
<p><img src="../imagenes/loc_b_18.png" alt="El mazo"></p>
<p>Cámara comunicada al Este y hacia abajo por un pasadizo.</p>
<p>Aquí hay: un mazo.</p>
<p class="salidas"><a href="#b19">Este: La cámara del gas</a><br><a href="#b26">Bajar: El Popol Vuh</a></p>
</div>
<div class="sitio" id="b19"><p><strong>19. La cámara del gas</strong></p>
<p><img src="../imagenes/loc_b_19.png" alt="La cámara del gas"></p>
<p>De esta sala puedes subir por el habitual pasadizo o salir al Oeste.</p>
<p class="salidas"><a href="#b18">Oeste: El mazo</a> <em>(tapando antes el agujero del canalón; si no, el gas mata)</em><br><a href="#b13">Subir: El canalón</a></p>
</div>
<div class="sitio" id="b20"><p><strong>20. Los grabados</strong></p>
<p><img src="../imagenes/loc_b_20.png" alt="Los grabados"></p>
<p>Ves salidas arriba por un pasadizo escalonado y el Este por un pasaje. Alrededor del pasadizo ves grabados de Tezcatlipoca.</p>
<p>Aquí hay: una cachiporra.</p>
<p class="salidas"><a href="#b21">Este: La cámara de obsidiana</a> <em>(con la esfera tapada)</em><br><a href="#b14">Subir: El suelo al rojo</a></p>
</div>
<div class="sitio" id="b21"><p><strong>21. La cámara de obsidiana</strong></p>
<p><img src="../imagenes/loc_b_21.png" alt="La cámara de obsidiana"></p>
<p>Esta estancia, dedicada a Tezcatlipoca, tiene las paredes formadas de pulida obsidiana. Un pasadizo escalonado conduce hacia abajo.</p>
<p class="salidas"><a href="#b20">Oeste: Los grabados</a><br><a href="#b27">Bajar: El Chilan Balam</a></p>
</div>
<div class="sitio" id="b22"><p><strong>22. La trampa de los muros</strong></p>
<p><img src="../imagenes/loc_b_22.png" alt="La trampa de los muros"></p>
<p>Al igual que otras cámaras, esta tiene salida al Este y abajo, por un pasadizo escalonado.</p>
<p class="salidas"><a href="#b23">Este: La alfombrilla</a><br><a href="#b28">Bajar: Los Anales</a> <em>(con el tronco dentro, o antes de que se cierren los muros)</em></p>
</div>
<div class="sitio" id="b23"><p><strong>23. La alfombrilla</strong></p>
<p><img src="../imagenes/loc_b_23.png" alt="La alfombrilla"></p>
<p>Estancia que puedes abandonar al Oeste o por arriba, a través de un pasadizo.</p>
<p>Aquí hay: una alfombrilla.</p>
<p class="salidas"><a href="#b22">Oeste: La trampa de los muros</a><br><a href="#b16">Subir: La puerta de caoba</a></p>
</div>
<div class="sitio" id="b24"><p><strong>24. La losa y las argollas</strong></p>
<p><img src="../imagenes/loc_b_24.png" alt="La losa y las argollas"></p>
<p>Una nueva sala, pero con la particularidad de tener una losa que sobresale del suelo entre dos argollas.</p>
<p class="salidas"><a href="#b25">Este: La calavera</a> <em>(con la cachiporra entre las argollas)</em><br><a href="#b17">Subir: Detrás de la puerta</a></p>
</div>
<div class="sitio" id="b25"><p><strong>25. La calavera</strong></p>
<p><img src="../imagenes/loc_b_25.png" alt="La calavera"></p>
<p>Esta estrecha cámara está comunicada al Oeste y hacia abajo.</p>
<p>Aquí hay: una calavera.</p>
<p class="salidas"><a href="#b24">Oeste: La losa y las argollas</a><br><a href="#b29">Bajar: El Libro de Totonicapan</a></p>
</div>
<div class="sitio" id="b26"><p><strong>26. El Popol Vuh</strong></p>
<p><img src="../imagenes/loc_b_26.png" alt="El Popol Vuh"></p>
<p>Estrechísima cámara, casi un cubículo, cuya única salida es hacia arriba por una escalerilla tallada en la roca.</p>
<p>Aquí hay: un ejemplar del Popol Vuh.</p>
<p class="salidas"><a href="#b18">Subir: El mazo</a></p>
</div>
<div class="sitio" id="b27"><p><strong>27. El Chilan Balam</strong></p>
<p><img src="../imagenes/loc_b_27.png" alt="El Chilan Balam"></p>
<p>Estrechísima cámara, casi un cubículo, cuya única salida es hacia arriba por una escalerilla tallada en la roca.</p>
<p>Aquí hay: un ejemplar del Chilan Balam.</p>
<p class="salidas"><a href="#b21">Subir: La cámara de obsidiana</a> <em>(con la esfera tapada)</em></p>
</div>
<div class="sitio" id="b28"><p><strong>28. Los Anales</strong></p>
<p><img src="../imagenes/loc_b_28.png" alt="Los Anales"></p>
<p>Estrechísima cámara, casi un cubículo, cuya única salida es hacia arriba por una escalerilla tallada en la roca.</p>
<p>Aquí hay: un ejemplar de los Anales de los Cakchiqueles.</p>
<p class="salidas"><a href="#b22">Subir: La trampa de los muros</a> <em>(con el tronco en la sala de los muros)</em></p>
</div>
<div class="sitio" id="b29"><p><strong>29. El Libro de Totonicapan</strong></p>
<p><img src="../imagenes/loc_b_29.png" alt="El Libro de Totonicapan"></p>
<p>Estrechísima cámara, casi un cubículo, cuya única salida es hacia arriba por una escalerilla tallada en la roca.</p>
<p>Aquí hay: un ejemplar del Libro de los Señores de Totonicapan.</p>
<p class="salidas"><a href="#b25">Subir: La calavera</a></p>
</div>
<div class="sitio" id="b30"><p><strong>30. El muro de Xibalbá</strong></p>
<p><img src="../imagenes/loc_b_30.png" alt="El muro de Xibalbá"></p>
<p>Gran sala con salidas hacia arriba y al Este. Un muro de reciente construcción bloquea la salida Oeste.</p>
<p class="salidas"><a href="#b31">Este: El conducto</a><br><a href="#b34">Oeste: La entrada a Xibalbá</a> <em>(cuando el sol de piedra rueda y rompe el muro)</em><br><a href="#b15">Subir: Los cuatro nichos</a></p>
</div>
<div class="sitio" id="b31"><p><strong>31. El conducto</strong></p>
<p><img src="../imagenes/loc_b_31.png" alt="El conducto"></p>
<p>Conducto inclinado. La parte alta queda al Este y la baja al Oeste. Hay una derivación al Norte.</p>
<p class="salidas"><a href="#b32">Este: La cámara del sol</a><br><a href="#b30">Oeste: El muro de Xibalbá</a><br><a href="#b33">Norte: El trastero</a></p>
</div>
<div class="sitio" id="b32"><p><strong>32. La cámara del sol</strong></p>
<p><img src="../imagenes/loc_b_32.png" alt="La cámara del sol"></p>
<p>Esta cámara tiene las paredes decoradas con el recorrido solar.</p>
<p class="salidas"><a href="#b31">Oeste: El conducto</a></p>
</div>
<div class="sitio" id="b33"><p><strong>33. El trastero</strong></p>
<p><img src="../imagenes/loc_b_33.png" alt="El trastero"></p>
<p>Estás en una pequeñísima habitación, quizá un trastero..</p>
<p class="salidas"><a href="#b31">Sur: El conducto</a></p>
</div>
<div class="sitio" id="b34"><p><strong>34. La entrada a Xibalbá</strong></p>
<p><img src="../imagenes/loc_b_34.png" alt="La entrada a Xibalbá"></p>
<p>Gran caverna que se extiende al Oeste, hacia el Sur baja una rampa rocosa.</p>
<p class="salidas"><a href="#b39">Oeste: La caverna este-oeste</a><br><a href="#b35">Sur: La caverna, junto al lago</a></p>
</div>
<div class="sitio" id="b35"><p><strong>35. La caverna, junto al lago</strong></p>
<p><img src="../imagenes/loc_b_35.png" alt="La caverna, junto al lago"></p>
<p>Gran caverna que se extiende al Sur. Una rampa sube hacia el Norte, al Oeste ves un lago interior y al Este una tenebrosa entrada.</p>
<p class="salidas"><a href="#b47">Este: El túnel lateral</a><br><a href="#b40">Oeste: La cornisa del lago</a><br><a href="#b40">Bajar: La cornisa del lago</a><br><a href="#b34">Norte: La entrada a Xibalbá</a><br><a href="#b36">Sur: La caverna central</a></p>
</div>
<div class="sitio" id="b36"><p><strong>36. La caverna central</strong></p>
<p><img src="../imagenes/loc_b_36.png" alt="La caverna central"></p>
<p>Gran caverna que se extiende de Norte a Sur y baja en pendiente al Oeste.</p>
<p class="salidas"><a href="#b35">Norte: La caverna, junto al lago</a><br><a href="#b37">Sur: La caverna sur</a><br><a href="#b41">Oeste: La rampa</a><br><a href="#b41">Bajar: La rampa</a></p>
</div>
<div class="sitio" id="b37"><p><strong>37. La caverna sur</strong></p>
<p><img src="../imagenes/loc_b_37.png" alt="La caverna sur"></p>
<p>Gran caverna que se extiende al Norte y baja por una cuesta hacia el Oeste.</p>
<p class="salidas"><a href="#b36">Norte: La caverna central</a><br><a href="#b42">Oeste: La cuesta</a><br><a href="#b42">Bajar: La cuesta</a></p>
</div>
<div class="sitio" id="b38"><p><strong>38. El rincón de Tezcatlipoca</strong></p>
<p><img src="../imagenes/loc_b_38.png" alt="El rincón de Tezcatlipoca"></p>
<p>Oscuro rincón de la caverna con una estrecha rampa de subida al Sur.</p>
<p><em>Aquí espera Tezcatlipoca.</em></p>
<p class="salidas"><a href="#b39">Sur: La caverna este-oeste</a><br><a href="#b39">Subir: La caverna este-oeste</a></p>
</div>
<div class="sitio" id="b39"><p><strong>39. La caverna este-oeste</strong></p>
<p><img src="../imagenes/loc_b_39.png" alt="La caverna este-oeste"></p>
<p>Gran caverna que se extiende de Este a Oeste. Al Norte un repecho baja a una zona más oscura. Al Sur, un peligroso desnivel cae hacia una laguna interior.</p>
<p class="salidas"><a href="#b34">Este: La entrada a Xibalbá</a><br><a href="#b43">Oeste: El fondo de la caverna</a><br><a href="#b38">Norte: El rincón de Tezcatlipoca</a><br><a href="#b38">Bajar: El rincón de Tezcatlipoca</a></p>
</div>
<div class="sitio" id="b40"><p><strong>40. La cornisa del lago</strong></p>
<p><img src="../imagenes/loc_b_40.png" alt="La cornisa del lago"></p>
<p>Esta gran cámara esta ocupada por un gélido lago nutrido de un manantial interior y que se prolonga hacia el Oeste. Estás en una cornisa que va de Este a Oeste con el lago al Norte y un peligroso cortado al Sur.</p>
<p class="salidas"><a href="#b35">Este: La caverna, junto al lago</a><br><a href="#b35">Subir: La caverna, junto al lago</a><br><a href="#b44">Oeste: El final de la cornisa</a></p>
</div>
<div class="sitio" id="b41"><p><strong>41. La rampa</strong></p>
<p><img src="../imagenes/loc_b_41.png" alt="La rampa"></p>
<p>Esta parte de la caverna continúa hacia el Oeste y tiene una rampa ascendente al Este.</p>
<p class="salidas"><a href="#b45">Oeste: La cascada</a><br><a href="#b36">Este: La caverna central</a><br><a href="#b36">Subir: La caverna central</a></p>
</div>
<div class="sitio" id="b42"><p><strong>42. La cuesta</strong></p>
<p><img src="../imagenes/loc_b_42.png" alt="La cuesta"></p>
<p>Parte de la caverna muy inclinada, con una subida al Este y un fuerte declive al Noroeste.</p>
<p class="salidas"><a href="#b46">Noroeste: La cámara del hielo</a><br><a href="#b46">Bajar: La cámara del hielo</a><br><a href="#b37">Este: La caverna sur</a><br><a href="#b37">Subir: La caverna sur</a></p>
</div>
<div class="sitio" id="b43"><p><strong>43. El fondo de la caverna</strong></p>
<p><img src="../imagenes/loc_b_43.png" alt="El fondo de la caverna"></p>
<p>Has llegado al final de la gran caverna Este-Oeste.</p>
<p class="salidas"><a href="#b39">Este: La caverna este-oeste</a></p>
</div>
<div class="sitio" id="b44"><p><strong>44. El final de la cornisa</strong></p>
<p><img src="../imagenes/loc_b_44.png" alt="El final de la cornisa"></p>
<p>La cornisa solo alcanza hasta la mitad de esta cámara, donde la pared Oeste bloquea el gélido lago, que al Sur crea una cascada. Al otro lado del lago, en lo alto del cortado Norte, ves la enorme masa del sol de piedra.</p>
<p class="salidas"><a href="#b40">Este: La cornisa del lago</a></p>
</div>
<div class="sitio" id="b45"><p><strong>45. La cascada</strong></p>
<p><img src="../imagenes/loc_b_45.png" alt="La cascada"></p>
<p>El lago se derrama por la pared Norte, formando una cascada interior, cuyas heladas aguas se filtran hacia zonas inferiores.</p>
<p class="salidas"><a href="#b41">Este: La rampa</a><br><a href="#b50">Norte: El desierto, centro</a> <em>(cuando el sol tapona la cascada)</em></p>
</div>
<div class="sitio" id="b46"><p><strong>46. La cámara del hielo</strong></p>
<p><img src="../imagenes/loc_b_46.png" alt="La cámara del hielo"></p>
<p>El agua chorrea por todas las paredes.</p>
<p>Aquí hay: un espejo (cuando Tezcatlipoca se ve en el hielo).</p>
<p class="salidas"><a href="#b42">Sureste: La cuesta</a><br><a href="#b42">Subir: La cuesta</a></p>
</div>
<div class="sitio" id="b47"><p><strong>47. El túnel lateral</strong></p>
<p><img src="../imagenes/loc_b_47.png" alt="El túnel lateral"></p>
<p>Oscuro túnel lateral que comunica con la caverna principal por el Oeste y baja hacia el Sur.</p>
<p class="salidas"><a href="#b35">Oeste: La caverna, junto al lago</a><br><a href="#b48">Sur: La cueva de Yum Kcimil</a><br><a href="#b48">Bajar: La cueva de Yum Kcimil</a></p>
</div>
<div class="sitio" id="b48"><p><strong>48. La cueva de Yum Kcimil</strong></p>
<p><img src="../imagenes/loc_b_48.png" alt="La cueva de Yum Kcimil"></p>
<p>En esta cueva terminal el ambiente está helado y la tristeza es infinita.</p>
<p><em>Aquí espera Yum Kcimil: quien se queda cuatro turnos con él se congela.</em></p>
<p class="salidas"><a href="#b47">Norte: El túnel lateral</a><br><a href="#b47">Subir: El túnel lateral</a></p>
</div>
<div class="sitio" id="b49"><p><strong>49. El desierto, oeste</strong></p>
<p><img src="../imagenes/loc_b_49.png" alt="El desierto, oeste"></p>
<p>En este tórrido purgatorio de arena y sol es en el único lugar donde puedes encontrar cactus de tan extraña especie.</p>
<p>Aquí hay: un puñado de púas de cactus (de los cactus).</p>
<p class="salidas"><a href="#b50">Sur: El desierto, centro</a><br><a href="#b50">Este: El desierto, centro</a><br><a href="#b51">Oeste: El desierto, este</a></p>
</div>
<div class="sitio" id="b50"><p><strong>50. El desierto, centro</strong></p>
<p><img src="../imagenes/loc_b_50.png" alt="El desierto, centro"></p>
<p>En este tórrido purgatorio de arena y sol es en el único lugar donde puedes encontrar cactus de tan extraña especie.</p>
<p>Aquí hay: un puñado de púas de cactus (de los cactus).</p>
<p class="salidas"><a href="#b49">Sur: El desierto, oeste</a><br><a href="#b51">Este: El desierto, este</a><br><a href="#b49">Oeste: El desierto, oeste</a></p>
</div>
<div class="sitio" id="b51"><p><strong>51. El desierto, este</strong></p>
<p><img src="../imagenes/loc_b_51.png" alt="El desierto, este"></p>
<p>En este tórrido purgatorio de arena y sol es en el único lugar donde puedes encontrar cactus de tan extraña especie.</p>
<p>Aquí hay: un puñado de púas de cactus (de los cactus).</p>
<p class="salidas"><a href="#b54">Sur: Zona árida, norte</a><br><a href="#b49">Este: El desierto, oeste</a><br><a href="#b50">Oeste: El desierto, centro</a></p>
</div>
<div class="sitio" id="b52"><p><strong>52. Junto al humo</strong></p>
<p><img src="../imagenes/loc_b_52.png" alt="Junto al humo"></p>
<p>Otra vez el desierto. Hacia el Oeste se ve una columna de humo.</p>
<p class="salidas"><a href="#b57">Norte: El oasis</a><br><a href="#b58">Este: La calzada de los Gigantes</a><br><a href="#b63">Oeste: El Lugar Humeante</a> <em>(con la máscara puesta)</em></p>
</div>
<div class="sitio" id="b53"><p><strong>53. Zona árida, este</strong></p>
<p><img src="../imagenes/loc_b_53.png" alt="Zona árida, este"></p>
<p>Desde esta región árida y desolada, sólo las formaciones rocosas te contemplan.</p>
<p class="salidas"><a href="#b57">Sur: El oasis</a><br><a href="#b54">Este: Zona árida, norte</a><br><a href="#b55">Oeste: Zona árida, oeste</a></p>
</div>
<div class="sitio" id="b54"><p><strong>54. Zona árida, norte</strong></p>
<p><img src="../imagenes/loc_b_54.png" alt="Zona árida, norte"></p>
<p>Desde esta región árida y desolada, sólo las formaciones rocosas te contemplan.</p>
<p class="salidas"><a href="#b51">Norte: El desierto, este</a><br><a href="#b55">Sur: Zona árida, oeste</a><br><a href="#b55">Este: Zona árida, oeste</a></p>
</div>
<div class="sitio" id="b55"><p><strong>55. Zona árida, oeste</strong></p>
<p><img src="../imagenes/loc_b_55.png" alt="Zona árida, oeste"></p>
<p>Desde esta región árida y desolada, sólo las formaciones rocosas te contemplan. Hacia el Suroeste hay una enorme roca.</p>
<p class="salidas"><a href="#b54">Sur: Zona árida, norte</a><br><a href="#b53">Este: Zona árida, este</a><br><a href="#b54">Oeste: Zona árida, norte</a><br><a href="#b56">Suroeste: La gran roca</a></p>
</div>
<div class="sitio" id="b56"><p><strong>56. La gran roca</strong></p>
<p><img src="../imagenes/loc_b_56.png" alt="La gran roca"></p>
<p>Al amparo de la roca se han formado numerosas rosas del desierto.</p>
<p>Aquí hay: una rosa del desierto (junto a la roca).</p>
<p class="salidas"><a href="#b55">Noreste: Zona árida, oeste</a></p>
</div>
<div class="sitio" id="b57"><p><strong>57. El oasis</strong></p>
<p><img src="../imagenes/loc_b_57.png" alt="El oasis"></p>
<p>Las datileras y la verde hierba son muestras de que en este oasis hay bastante humedad.</p>
<p>Aquí hay: un racimo de dátiles (de las palmeras).</p>
<p class="salidas"><a href="#b53">Norte: Zona árida, este</a><br><a href="#b52">Sur: Junto al humo</a><br><a href="#b55">Este: Zona árida, oeste</a><br><a href="#b54">Oeste: Zona árida, norte</a></p>
</div>
<div class="sitio" id="b58"><p><strong>58. La calzada de los Gigantes</strong></p>
<p><img src="../imagenes/loc_b_58.png" alt="La calzada de los Gigantes"></p>
<p>La calzada de los Gigantes está formada por formaciones de basalto amontonadas.</p>
<p class="salidas"><a href="#b52">Oeste: Junto al humo</a><br><a href="#b59">Sur: El centro de la calzada</a></p>
</div>
<div class="sitio" id="b59"><p><strong>59. El centro de la calzada</strong></p>
<p><img src="../imagenes/loc_b_59.png" alt="El centro de la calzada"></p>
<p>Te hallas en el centro de la calzada.</p>
<p class="salidas"><a href="#b58">Norte: La calzada de los Gigantes</a><br><a href="#b60">Sur: El extremo sur</a></p>
</div>
<div class="sitio" id="b60"><p><strong>60. El extremo sur</strong></p>
<p><img src="../imagenes/loc_b_60.png" alt="El extremo sur"></p>
<p>El extremo sur de la calzada presenta la misma configuración geológica.</p>
<p>Aquí hay: un cesto.</p>
<p><em>Aquí aparece el gigante Sipac.</em></p>
<p class="salidas"><a href="#b59">Norte: El centro de la calzada</a><br><a href="#b64">Sur: La ladera del volcán</a> <em>(cuando Sipac se ha comido los dátiles con púas)</em><br><a href="#b62">Este: Las rocas que cantan</a> <em>(cuando Sipac se ha comido los dátiles con púas)</em><br><a href="#b61">Oeste: La guarida de Sipac</a> <em>(cuando Sipac se ha comido los dátiles con púas)</em></p>
</div>
<div class="sitio" id="b61"><p><strong>61. La guarida de Sipac</strong></p>
<p><img src="../imagenes/loc_b_61.png" alt="La guarida de Sipac"></p>
<p>Te has metido en la mismísima guarida de Sipac. Apesta a rancio y todo está muy desordenado.</p>
<p>Aquí hay: una espada, un trozo de cera, una botella, una jarra con miel.</p>
<p class="salidas"><a href="#b60">Este: El extremo sur</a></p>
</div>
<div class="sitio" id="b62"><p><strong>62. Las rocas que cantan</strong></p>
<p><img src="../imagenes/loc_b_62.png" alt="Las rocas que cantan"></p>
<p>En este lugar hay unas extrañísimas formaciones rocosas, algunas en grupos, otras en parejas y alguna que otra solitaria.</p>
<p>Aquí hay: un filtro mágico (lo da Zyanya a cambio de la rosa).</p>
<p><em>Sin los tapones en los oídos, al segundo turno te haces roca.</em></p>
<p class="salidas"><a href="#b60">Oeste: El extremo sur</a></p>
</div>
<div class="sitio" id="b63"><p><strong>63. El Lugar Humeante</strong></p>
<p><img src="../imagenes/loc_b_63.png" alt="El Lugar Humeante"></p>
<p>Por este Lugar Humeante se escapa de la tierra la furia volcánica en forma de tóxicos gases.</p>
<p><em>Aquí se derrite la cera.</em></p>
<p class="salidas"><a href="#b52">Este: Junto al humo</a><br><a href="#b65">Sur: La muralla de granito</a></p>
</div>
<div class="sitio" id="b64"><p><strong>64. La ladera del volcán</strong></p>
<p><img src="../imagenes/loc_b_64.png" alt="La ladera del volcán"></p>
<p>Toda la ladera del volcán Sipác retumba y se estremece con el profundo rugido del gigante.</p>
<p>Aquí hay: una máscara (la da Xiutecutli a cambio de la miel).</p>
<p class="salidas"><a href="#b60">Norte: El extremo sur</a></p>
</div>
<div class="sitio" id="b65"><p><strong>65. La muralla de granito</strong></p>
<p><img src="../imagenes/loc_b_65.png" alt="La muralla de granito"></p>
<p>Una alta muralla granítica se alza ante tí. Negros buitres giran en lo alto.</p>
<p class="salidas"><a href="#b63">Norte: El Lugar Humeante</a> <em>(con la máscara puesta)</em><br><a href="#b66">Seguir a kuill: El paso</a> <em>(EXAMINAR BUITRES lo hace bajar)</em></p>
</div>
<div class="sitio" id="b66"><p><strong>66. El paso</strong></p>
<p><img src="../imagenes/loc_b_66.png" alt="El paso"></p>
<p>Estás en la localidad del paso.</p>
<p class="salidas"><a href="#b65">Noroeste: La muralla de granito</a><br><a href="#b67">Suroeste: El valle</a></p>
</div>
<div class="sitio" id="b67"><p><strong>67. El valle</strong></p>
<p><img src="../imagenes/loc_b_67.png" alt="El valle"></p>
<p>Un paradisiaco valle se abre frente a ti.</p>
<p class="salidas"><a href="#b66">Noreste: El paso</a><br><a href="#b68">Este: El Árbol de la Vida</a><br><a href="#b69">Oeste: El sendero frondoso</a></p>
</div>
<div class="sitio" id="b68"><p><strong>68. El Árbol de la Vida</strong></p>
<p><img src="../imagenes/loc_b_68.png" alt="El Árbol de la Vida"></p>
<p>La imponente masa vegetal de Kappock, el Arbol de la Vida, domina todo este umbrío rincón.</p>
<p>Aquí hay: las frutas de kappok (del árbol).</p>
<p class="salidas"><a href="#b67">Oeste: El valle</a></p>
</div>
<div class="sitio" id="b69"><p><strong>69. El sendero frondoso</strong></p>
<p><img src="../imagenes/loc_b_69.png" alt="El sendero frondoso"></p>
<p>Recorres un frondoso sendero.</p>
<p class="salidas"><a href="#b67">Este: El valle</a><br><a href="#b70">Oeste: El sendero yermo</a></p>
</div>
<div class="sitio" id="b70"><p><strong>70. El sendero yermo</strong></p>
<p><img src="../imagenes/loc_b_70.png" alt="El sendero yermo"></p>
<p>Estás en un yermo sendero.</p>
<p class="salidas"><a href="#b69">Este: El sendero frondoso</a><br><a href="#b71">Norte: El Lugar del Olvido</a> <em>(matando a Huitzilopochtli: espejo encima y espada)</em></p>
</div>
<div class="sitio" id="b71"><p><strong>71. El Lugar del Olvido</strong></p>
<p><img src="../imagenes/loc_b_71.png" alt="El Lugar del Olvido"></p>
<p>Estás en el Lugar del Olvido, donde vagan los &quot;muertos en muerte&quot;.</p>
<p class="salidas"><a href="#b72">Norte: Lo alto de la loma</a> <em>(dándoles a los muertos la fruta de kappok)</em><br><a href="#b70">Sur: El sendero yermo</a></p>
</div>
<div class="sitio" id="b72"><p><strong>72. Lo alto de la loma</strong></p>
<p><img src="../imagenes/loc_b_72.png" alt="Lo alto de la loma"></p>
<p>Estás en lo alto de una pequeña loma desde la cual desciende una rampa hasta la puerta del palacio de Kukulkán.</p>
<p class="salidas"><a href="#b73">Norte: La puerta del palacio</a><br><a href="#b73">Bajar: La puerta del palacio</a><br><a href="#b71">Sur: El Lugar del Olvido</a></p>
</div>
<div class="sitio" id="b73"><p><strong>73. La puerta del palacio</strong></p>
<p><img src="../imagenes/loc_b_73.png" alt="La puerta del palacio"></p>
<p>Estás al final de la rampa, ante la puerta del palacio.</p>
<p class="salidas"><a href="#b74">Norte: Kukulkán</a> <em>(cuando la esfera destroza la puerta)</em><br><a href="#b74">Entrar: Kukulkán</a> <em>(cuando la esfera destroza la puerta)</em><br><a href="#b72">Sur: Lo alto de la loma</a><br><a href="#b72">Subir: Lo alto de la loma</a></p>
</div>
<div class="sitio" id="b74"><p><strong>74. Kukulkán</strong></p>
<p><img src="../imagenes/loc_b_74.png" alt="Kukulkán"></p>
<p>Te encuentras frente al más poderoso dios maya. Tu anhelo de encontrar su tumba se ve más que cumplido al encontrarlo VIVO. Terrible en su magnificencia, pero bondadoso, Kukulkán-Quetzacoatl, con su sonrisa agradece tu valor a lo largo de todo tu camino hasta él y te hace un obsequio. El dios te ofrece un objeto, una pequeña petaca. &quot;Mortal, este objeto contiene todos los males y desdichas que te esperan en tu larga vida.&quot; Con una divina sonrisa, el dios desaparece. Abres la petaca con manos temblorosas para examinar su contenido...</p>
<p><em>Aquí acaba el juego.</em></p>
</div>
</div>
<script>
(function(){
var c=document.getElementById('sitios-b'),m=document.getElementById('mapa-b'),b=document.getElementById('todas-b');
function ver(id,mueve){
var s=document.getElementById(id);if(!s||s.parentNode!==c)return false;
c.querySelectorAll('.sitio').forEach(function(x){x.classList.toggle('ver',x===s)});
m.querySelectorAll('a').forEach(function(a){var k=a.getAttribute('href')==='#'+id;a.classList.toggle('aqui',k);
if(k){m.scrollTo({left:a.offsetLeft-m.clientWidth/2+64,top:a.offsetTop-m.clientHeight/2+40,behavior:'smooth'})}});
if(mueve)history.replaceState(null,'','#'+id);
return true}
c.classList.add('uno');b.hidden=false;
b.addEventListener('click',function(){c.classList.toggle('uno');b.textContent=c.classList.contains('uno')?b.dataset.todas:b.dataset.una});
document.addEventListener('click',function(e){var a=e.target.closest('a[href^="#b"]');if(a&&c.classList.contains('uno')&&ver(a.getAttribute('href').slice(1),true))e.preventDefault()});
if(!ver(location.hash.slice(1),false))ver('b10',false);
})();
</script>

## Los dos dioses

En Xibalbá, Tezcatlipoca absorbe a Yum Kcimil y luego se ve a sí mismo en el hielo. Desde ahí hace todo lo que haces tú, y es quien puede empujar el sol de piedra.

![los dos dioses](../imagenes/los_dos_dioses.gif)
