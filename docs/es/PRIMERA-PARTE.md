# Primera parte: el mapa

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
<div class="mapa" id="mapa-a"><div class="plano" style="width:1168px;height:1396px">
<svg width="1168" height="1396"><line x1="1086" y1="508" x2="1086" y2="392" stroke="#6a6aa8" stroke-width="3"/><line x1="1086" y1="508" x2="1086" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="1086" y1="508" x2="918" y2="508" stroke="#b8862f" stroke-width="3"/><line x1="918" y1="508" x2="750" y2="508" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="508" x2="750" y2="392" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="508" x2="750" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="508" x2="582" y2="508" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="508" x2="582" y2="392" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="508" x2="582" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="508" x2="414" y2="508" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="624" x2="750" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="624" x2="582" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="392" x2="582" y2="276" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="392" x2="750" y2="392" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="392" x2="414" y2="392" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="392" x2="414" y2="508" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="392" x2="246" y2="392" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="392" x2="414" y2="276" stroke="#b8862f" stroke-width="3"/><line x1="414" y1="508" x2="918" y2="508" stroke="#b8862f" stroke-width="3" stroke-dasharray="7 6"/><line x1="750" y1="624" x2="750" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="740" x2="750" y2="856" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="392" x2="918" y2="276" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="276" x2="1086" y2="276" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="740" x2="582" y2="856" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="740" x2="414" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="740" x2="246" y2="740" stroke="#b8862f" stroke-width="3"/><line x1="582" y1="856" x2="582" y2="972" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="856" x2="414" y2="856" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="972" x2="414" y2="972" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="972" x2="414" y2="1088" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="972" x2="582" y2="1088" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="972" x2="246" y2="972" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="1088" x2="582" y2="1088" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="1088" x2="750" y2="1088" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="1088" x2="582" y2="1204" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="1204" x2="582" y2="1320" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="276" x2="582" y2="160" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="276" x2="750" y2="276" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="160" x2="582" y2="44" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="44" x2="750" y2="44" stroke="#b8862f" stroke-width="3"/><line x1="246" y1="392" x2="246" y2="276" stroke="#6a6aa8" stroke-width="3"/><line x1="246" y1="392" x2="246" y2="508" stroke="#6a6aa8" stroke-width="3"/><line x1="246" y1="508" x2="78" y2="508" stroke="#6a6aa8" stroke-width="3"/></svg>
<a href="#a16" style="left:1022px;top:478px"><img src="../imagenes/loc_a_16.png" alt="Puerta de las Arañas">16. Puerta de las Arañas</a>
<a href="#a17" style="left:1022px;top:362px"><img src="../imagenes/loc_a_17.png" alt="Bosque de los guamos">17. Bosque de los guamos</a>
<a href="#a18" style="left:1022px;top:594px"><img src="../imagenes/loc_a_18.png" alt="Bosque del cacao">18. Bosque del cacao</a>
<a href="#a19" style="left:854px;top:478px"><img src="../imagenes/loc_a_19.png" alt="Las Mil Columnas">19. Las Mil Columnas</a>
<a href="#a20" style="left:686px;top:478px"><img src="../imagenes/loc_a_20.png" alt="Explanada de Ucyabnal">20. Explanada de Ucyabnal</a>
<a href="#a22" style="left:518px;top:478px"><img src="../imagenes/loc_a_22.png" alt="Templo Superior">22. Templo Superior</a>
<a href="#a23" style="left:518px;top:594px"><img src="../imagenes/loc_a_23.png" alt="Explanada Sur del Castillo">23. Explanada Sur del Castillo</a>
<a href="#a24" style="left:518px;top:362px"><img src="../imagenes/loc_a_24.png" alt="Explanada de los Conos">24. Explanada de los Conos</a>
<a href="#a25" style="left:350px;top:362px"><img src="../imagenes/loc_a_25.png" alt="Tzompantli">25. Tzompantli</a>
<a href="#a26" style="left:350px;top:246px"><img src="../imagenes/loc_a_26.png" alt="La fosa de las Serpientes">26. La fosa de las Serpientes</a>
<a href="#a27" style="left:350px;top:478px"><img src="../imagenes/loc_a_27.png" alt="Explanada de las Águilas">27. Explanada de las Águilas</a>
<a href="#a28" style="left:686px;top:594px"><img src="../imagenes/loc_a_28.png" alt="El antiguo mercado">28. El antiguo mercado</a>
<a href="#a29" style="left:686px;top:710px"><img src="../imagenes/loc_a_29.png" alt="Camino del agua">29. Camino del agua</a>
<a href="#a30" style="left:686px;top:826px"><img src="../imagenes/loc_a_30.png" alt="Cenote de Xtloloc">30. Cenote de Xtloloc</a>
<a href="#a31" style="left:686px;top:362px"><img src="../imagenes/loc_a_31.png" alt="Templo de los Guerreros">31. Templo de los Guerreros</a>
<a href="#a32" style="left:854px;top:246px"><img src="../imagenes/loc_a_32.png" alt="Plataforma Superior">32. Plataforma Superior</a>
<a href="#a33" style="left:1022px;top:246px"><img src="../imagenes/loc_a_33.png" alt="Interior del Templo">33. Interior del Templo</a>
<a href="#a34" style="left:518px;top:710px"><img src="../imagenes/loc_a_34.png" alt="Frente al Sepulcro">34. Frente al Sepulcro</a>
<a href="#a35" style="left:350px;top:710px"><img src="../imagenes/loc_a_35.png" alt="El Sepulcro">35. El Sepulcro</a>
<a href="#a36" style="left:182px;top:710px"><img src="../imagenes/loc_a_36.png" alt="La gruta de cristal">36. La gruta de cristal</a>
<a href="#a37" style="left:518px;top:826px"><img src="../imagenes/loc_a_37.png" alt="Frente al Chichanchob">37. Frente al Chichanchob</a>
<a href="#a38" style="left:350px;top:826px"><img src="../imagenes/loc_a_38.png" alt="El Chichanchob">38. El Chichanchob</a>
<a href="#a39" style="left:518px;top:942px"><img src="../imagenes/loc_a_39.png" alt="Explanada del Observatorio">39. Explanada del Observatorio</a>
<a href="#a40" style="left:350px;top:942px"><img src="../imagenes/loc_a_40.png" alt="La escalera del Caracol">40. La escalera del Caracol</a>
<a href="#a41" style="left:182px;top:942px"><img src="../imagenes/loc_a_41.png" alt="La cúpula">41. La cúpula</a>
<a href="#a42" style="left:350px;top:1058px"><img src="../imagenes/loc_a_42.png" alt="El antiguo jardín">42. El antiguo jardín</a>
<a href="#a43" style="left:518px;top:1058px"><img src="../imagenes/loc_a_43.png" alt="Las Piedras Viejas">43. Las Piedras Viejas</a>
<a href="#a44" style="left:686px;top:1058px"><img src="../imagenes/loc_a_44.png" alt="El Akab D&#x27;zib">44. El Akab D&#x27;zib</a>
<a href="#a45" style="left:518px;top:1174px"><img src="../imagenes/loc_a_45.png" alt="Explanada de las Doncellas">45. Explanada de las Doncellas</a>
<a href="#a46" style="left:518px;top:1290px"><img src="../imagenes/loc_a_46.png" alt="La casa de las doncellas">46. La casa de las doncellas</a>
<a href="#a47" style="left:518px;top:246px"><img src="../imagenes/loc_a_47.png" alt="Los Tres Dinteles">47. Los Tres Dinteles</a>
<a href="#a48" style="left:686px;top:246px"><img src="../imagenes/loc_a_48.png" alt="El altar de Chac Mool">48. El altar de Chac Mool</a>
<a href="#a49" style="left:518px;top:130px"><img src="../imagenes/loc_a_49.png" alt="La Vía Sagrada">49. La Vía Sagrada</a>
<a href="#a50" style="left:518px;top:14px"><img src="../imagenes/loc_a_50.png" alt="El Cenote Sagrado">50. El Cenote Sagrado</a>
<a href="#a51" style="left:686px;top:14px"><img src="../imagenes/loc_a_51.png" alt="Al borde del agua">51. Al borde del agua</a>
<a href="#a52" style="left:182px;top:362px"><img src="../imagenes/loc_a_52.png" alt="El Templo del Jaguar">52. El Templo del Jaguar</a>
<a href="#a53" style="left:182px;top:478px"><img src="../imagenes/loc_a_53.png" alt="El piso inferior">53. El piso inferior</a>
<a href="#a54" style="left:14px;top:478px"><img src="../imagenes/loc_a_54.png" alt="El altar superior">54. El altar superior</a>
<a href="#a55" style="left:182px;top:246px"><img src="../imagenes/loc_a_55.png" alt="El estadio">55. El estadio</a>
</div></div>
<p><button id="todas-a" hidden data-una="Ver una sola pantalla" data-todas="Ver todas las pantallas">Ver todas las pantallas</button></p>
<div id="sitios-a">
<div class="sitio" id="a16"><p><strong>16. Puerta de las Arañas</strong></p>
<p><img src="../imagenes/loc_a_16.png" alt="Puerta de las Arañas"></p>
<p>Este claro ante la Puerta de las Arañas está casi invadido por la selva. Hacia el Sur todavía queda un poco de bosque limítrofe y hacia el Este el Sabke se aleja hacia los Templos Sagrados.</p>
<p>Aquí hay: un plato, una araña tallada (en la puerta).</p>
<p><em>Aquí empieza la primera parte.</em></p>
<p class="salidas"><a href="#a17">Norte: Bosque de los guamos</a><br><a href="#a18">Sur: Bosque del cacao</a><br><a href="#a19">Oeste: Las Mil Columnas</a> <em>(caen arañas venenosas: untado con líquido de guama no pican)</em></p>
</div>
<div class="sitio" id="a17"><p><strong>17. Bosque de los guamos</strong></p>
<p><img src="../imagenes/loc_a_17.png" alt="Bosque de los guamos"></p>
<p>Es una zona boscosa que por el Norte y Este empieza a ser ahogada por el avance de la intrincada maleza selvática y en la que aún resisten, entre las especies cultivadas antaño, algunos elegantes guamos.</p>
<p>Aquí hay: una vaina de guama (moviendo el árbol).</p>
<p class="salidas"><a href="#a16">Sur: Puerta de las Arañas</a></p>
</div>
<div class="sitio" id="a18"><p><strong>18. Bosque del cacao</strong></p>
<p><img src="../imagenes/loc_a_18.png" alt="Bosque del cacao"></p>
<p>Antigua zona de cultivo casi ahogada por el espeso monte y donde subsisten árboles de belché y cacao.</p>
<p>Aquí hay: un fruto de cacao (de su árbol), una corteza de belché (cortándola con la lanceta).</p>
<p class="salidas"><a href="#a16">Norte: Puerta de las Arañas</a></p>
</div>
<div class="sitio" id="a19"><p><strong>19. Las Mil Columnas</strong></p>
<p><img src="../imagenes/loc_a_19.png" alt="Las Mil Columnas"></p>
<p>Esta zona llena de columnas era el sitio de reunión de las órdenes militares y zona de entrada hacia la ciudad.</p>
<p>Aquí hay: un panal abandonado, un cuchillo (lo baja el águila).</p>
<p class="salidas"><a href="#a16">Este: Puerta de las Arañas</a> <em>(arañas venenosas, igual)</em><br><a href="#a20">Oeste: Explanada de Ucyabnal</a></p>
</div>
<div class="sitio" id="a20"><p><strong>20. Explanada de Ucyabnal</strong></p>
<p><img src="../imagenes/loc_a_20.png" alt="Explanada de Ucyabnal"></p>
<p>La explanada de Ucyabnal es una terraza que une las Mil Columnas con la imponente Pirámide central.</p>
<p class="salidas"><a href="#a31">Norte: Templo de los Guerreros</a><br><a href="#a19">Este: Las Mil Columnas</a><br><a href="#a28">Sur: El antiguo mercado</a><br><a href="#a22">Subir: Templo Superior</a><br><a href="#a22">Oeste: Templo Superior</a></p>
</div>
<div class="sitio" id="a22"><p><strong>22. Templo Superior</strong></p>
<p><img src="../imagenes/loc_a_22.png" alt="Templo Superior"></p>
<p>La hábil distribución de la luz resalta el volumen de los pilares, la penumbra de las paredes y el extraño suelo.</p>
<p>Aquí hay: un anillo (a cambio del chocolate).</p>
<p><em>Aquí acaba la primera parte: bajo una de las losas del suelo.</em></p>
<p class="salidas"><a href="#a24">Norte: Explanada de los Conos</a><br><a href="#a20">Este: Explanada de Ucyabnal</a><br><a href="#a23">Sur: Explanada Sur del Castillo</a><br><a href="#a27">Oeste: Explanada de las Águilas</a></p>
</div>
<div class="sitio" id="a23"><p><strong>23. Explanada Sur del Castillo</strong></p>
<p><img src="../imagenes/loc_a_23.png" alt="Explanada Sur del Castillo"></p>
<p>La explanada del Castillo, dominada al norte por la colosal Pirámide, es un amplio patio desde el que arranca la ruta Sur.</p>
<p class="salidas"><a href="#a28">Este: El antiguo mercado</a><br><a href="#a34">Sur: Frente al Sepulcro</a><br><a href="#a22">Subir: Templo Superior</a><br><a href="#a22">Norte: Templo Superior</a></p>
</div>
<div class="sitio" id="a24"><p><strong>24. Explanada de los Conos</strong></p>
<p><img src="../imagenes/loc_a_24.png" alt="Explanada de los Conos"></p>
<p>La explanada de los Conos, al Norte de la Pirámide, tiene cientos de conos de piedra semienterrados.</p>
<p class="salidas"><a href="#a47">Norte: Los Tres Dinteles</a><br><a href="#a31">Este: Templo de los Guerreros</a><br><a href="#a25">Oeste: Tzompantli</a><br><a href="#a22">Subir: Templo Superior</a><br><a href="#a22">Sur: Templo Superior</a></p>
</div>
<div class="sitio" id="a25"><p><strong>25. Tzompantli</strong></p>
<p><img src="../imagenes/loc_a_25.png" alt="Tzompantli"></p>
<p>El Tzompantli, o zona de las calaveras, es llamada así por la multitud de craneos encontrados, tanto de piedra como de hueso. En uno de sus lados hay una fosa.</p>
<p class="salidas"><a href="#a24">Este: Explanada de los Conos</a><br><a href="#a27">Sur: Explanada de las Águilas</a><br><a href="#a52">Oeste: El Templo del Jaguar</a><br><a href="#a26">Bajar: La fosa de las Serpientes</a> <em>(con la serpiente de jade dentro; si no, es la muerte)</em></p>
</div>
<div class="sitio" id="a26"><p><strong>26. La fosa de las Serpientes</strong></p>
<p><img src="../imagenes/loc_a_26.png" alt="La fosa de las Serpientes"></p>
<p>La fosa de las Serpientes es un desagradable, oscuro y maloliente agujero de unos dos metros cuadrados excavado en el duro suelo yucatano. Hay un ondulante nudo de adormecidos reptiles.</p>
<p class="salidas"><a href="#a25">Subir: Tzompantli</a></p>
</div>
<div class="sitio" id="a27"><p><strong>27. Explanada de las Águilas</strong></p>
<p><img src="../imagenes/loc_a_27.png" alt="Explanada de las Águilas"></p>
<p>La explanada de las Aguilas está al Oeste de la Pirámide. Es llamada así porque en ella hay varias representaciones de estas veneradas rapaces.</p>
<p class="salidas"><a href="#a25">Norte: Tzompantli</a><br><a href="#a22">Subir: Templo Superior</a><br><a href="#a22">Este: Templo Superior</a><br><a href="#a19">Comer el botón de mescal: Las Mil Columnas</a> <em>(un águila baja el cuchillo)</em></p>
</div>
<div class="sitio" id="a28"><p><strong>28. El antiguo mercado</strong></p>
<p><img src="../imagenes/loc_a_28.png" alt="El antiguo mercado"></p>
<p>El antaño bullicioso mercado no es hoy más que un amplio recinto vacío. Su suelo ha revelado restos de granos, tintes y especias.</p>
<p>Aquí hay: una cazuela, un frasco (girando el anillo), un tarro (girando el anillo), una ampolla (girando el anillo).</p>
<p class="salidas"><a href="#a20">Norte: Explanada de Ucyabnal</a><br><a href="#a29">Sur: Camino del agua</a><br><a href="#a23">Oeste: Explanada Sur del Castillo</a></p>
</div>
<div class="sitio" id="a29"><p><strong>29. Camino del agua</strong></p>
<p><img src="../imagenes/loc_a_29.png" alt="Camino del agua"></p>
<p>Este sendero unía el centro comercial con el agua.</p>
<p class="salidas"><a href="#a28">Norte: El antiguo mercado</a><br><a href="#a30">Sur: Cenote de Xtloloc</a></p>
</div>
<div class="sitio" id="a30"><p><strong>30. Cenote de Xtloloc</strong></p>
<p><img src="../imagenes/loc_a_30.png" alt="Cenote de Xtloloc"></p>
<p>El cenote de Xtloloc es hoy una apacible laguna rodeada de árboles de copalli, pero antaño cumplía una importantísima función pública y sus cristalinas aguas tenían una merecida fama en toda la región debido al excelente sabor que daban a las ofrendas.</p>
<p class="salidas"><a href="#a29">Norte: Camino del agua</a></p>
</div>
<div class="sitio" id="a31"><p><strong>31. Templo de los Guerreros</strong></p>
<p><img src="../imagenes/loc_a_31.png" alt="Templo de los Guerreros"></p>
<p>El Templo de los Guerreros tiene una escalinata de acceso flanqueada por columnas. Forma la esquina Nororiental del complejo arquitectónico.</p>
<p class="salidas"><a href="#a20">Sur: Explanada de Ucyabnal</a><br><a href="#a24">Oeste: Explanada de los Conos</a><br><a href="#a32">Subir: Plataforma Superior</a></p>
</div>
<div class="sitio" id="a32"><p><strong>32. Plataforma Superior</strong></p>
<p><img src="../imagenes/loc_a_32.png" alt="Plataforma Superior"></p>
<p>La Terraza Superior del Templo de los Guerreros está adornada con una estatua yacente. Al Este está el pórtico que lleva al interior.</p>
<p>Aquí hay: una lanceta, un prisma de metal (a cambio del cuchillo purificado).</p>
<p class="salidas"><a href="#a33">Este: Interior del Templo</a><br><a href="#a33">Entrar: Interior del Templo</a><br><a href="#a31">Bajar: Templo de los Guerreros</a></p>
</div>
<div class="sitio" id="a33"><p><strong>33. Interior del Templo</strong></p>
<p><img src="../imagenes/loc_a_33.png" alt="Interior del Templo"></p>
<p>El interior del Templo es una amplia estancia en semipenumbra en la que destacan varias columnas con evidente función simbólica.</p>
<p>Aquí hay: una escudilla, un mazo.</p>
<p class="salidas"><a href="#a32">Oeste: Plataforma Superior</a><br><a href="#a32">Salir: Plataforma Superior</a></p>
</div>
<div class="sitio" id="a34"><p><strong>34. Frente al Sepulcro</strong></p>
<p><img src="../imagenes/loc_a_34.png" alt="Frente al Sepulcro"></p>
<p>La Ruta Sur pasa frente al Sepulcro del Gran Sacerdote, edificio construido alrededor de un nucleo macizo que es lo único que hoy dia puede visitarse.</p>
<p class="salidas"><a href="#a23">Norte: Explanada Sur del Castillo</a><br><a href="#a37">Sur: Frente al Chichanchob</a><br><a href="#a35">Oeste: El Sepulcro</a><br><a href="#a35">Entrar: El Sepulcro</a></p>
</div>
<div class="sitio" id="a35"><p><strong>35. El Sepulcro</strong></p>
<p><img src="../imagenes/loc_a_35.png" alt="El Sepulcro"></p>
<p>Esta estancia de bajo techo y empedradas paredes ha sido llamada el Sepulcro porque en ella se han encontrado algunas tumbas sacerdotales.</p>
<p class="salidas"><a href="#a34">Este: Frente al Sepulcro</a><br><a href="#a34">Salir: Frente al Sepulcro</a><br><a href="#a36">Bajar: La gruta de cristal</a> <em>(cuando los sacerdotes tienen su pectoral)</em></p>
</div>
<div class="sitio" id="a36"><p><strong>36. La gruta de cristal</strong></p>
<p><img src="../imagenes/loc_a_36.png" alt="La gruta de cristal"></p>
<p>En esta gruta, de paredes enriquecidas por brillantes vetas de cristal de roca, se encontró a principios de siglo un enterramiento con ofrendas de tal calidad que demostraron la importancia que tenía el gran Sacerdote. Posteriormente la entrada fue cegada y, a pesar de varios intentos, no se había vuelto a encontrar.</p>
<p>Aquí hay: un trozo de cristal (picando la pared).</p>
<p class="salidas"><a href="#a35">Subir: El Sepulcro</a></p>
</div>
<div class="sitio" id="a37"><p><strong>37. Frente al Chichanchob</strong></p>
<p><img src="../imagenes/loc_a_37.png" alt="Frente al Chichanchob"></p>
<p>La Ruta Sur pasa frente al Chichanchob o Casa Colorada. Algunas inscripciones en sus paredes sugieren que fue un lugar de curación.</p>
<p class="salidas"><a href="#a34">Norte: Frente al Sepulcro</a><br><a href="#a39">Sur: Explanada del Observatorio</a><br><a href="#a38">Oeste: El Chichanchob</a><br><a href="#a38">Entrar: El Chichanchob</a></p>
</div>
<div class="sitio" id="a38"><p><strong>38. El Chichanchob</strong></p>
<p><img src="../imagenes/loc_a_38.png" alt="El Chichanchob"></p>
<p>En las excavaciones hechas en el interior se han descubierto instrumentos que confirman que fue una especie de hospital.</p>
<p>Aquí hay: una manta.</p>
<p class="salidas"><a href="#a37">Este: Frente al Chichanchob</a><br><a href="#a37">Salir: Frente al Chichanchob</a></p>
</div>
<div class="sitio" id="a39"><p><strong>39. Explanada del Observatorio</strong></p>
<p><img src="../imagenes/loc_a_39.png" alt="Explanada del Observatorio"></p>
<p>Las explanadas reciben nombre según el edificio frente al que se encuentran. Desde la del Observatorio vemos el Caracol, gran torreón circular dedicado a la observación de los astros.</p>
<p><em>Coatlicue roba aquí todo lo que se lleve encima, salvo que esté la serpiente de jade.</em></p>
<p class="salidas"><a href="#a37">Norte: Frente al Chichanchob</a><br><a href="#a40">Oeste: La escalera del Caracol</a><br><a href="#a42">Suroeste: El antiguo jardín</a><br><a href="#a43">Sur: Las Piedras Viejas</a><br><a href="#a40">Entrar: La escalera del Caracol</a></p>
</div>
<div class="sitio" id="a40"><p><strong>40. La escalera del Caracol</strong></p>
<p><img src="../imagenes/loc_a_40.png" alt="La escalera del Caracol"></p>
<p>El oscuro interior está dominado por una escalera helicoidal a la que se debe el sobrenombre del caracol.</p>
<p class="salidas"><a href="#a41">Subir: La cúpula</a><br><a href="#a39">Este: Explanada del Observatorio</a><br><a href="#a39">Salir: Explanada del Observatorio</a></p>
</div>
<div class="sitio" id="a41"><p><strong>41. La cúpula</strong></p>
<p><img src="../imagenes/loc_a_41.png" alt="La cúpula"></p>
<p>La Cúpula tiene paredes semicirculares con ventanas alargadas que permiten una mejor observación.</p>
<p>Aquí hay: un sol de oro, una serpiente de jade.</p>
<p class="salidas"><a href="#a40">Bajar: La escalera del Caracol</a><br><a href="#a40">Salir: La escalera del Caracol</a></p>
</div>
<div class="sitio" id="a42"><p><strong>42. El antiguo jardín</strong></p>
<p><img src="../imagenes/loc_a_42.png" alt="El antiguo jardín"></p>
<p>Aunque la maleza tropical lo ha invadido todo, se sabe que esta zona fue un antiguo vivero, orgullo de los sabios que trabajaban en el Observatorio. Hoy dia han vuelto a nacer, quizá provenientes de antiguas semillas, algunos arbustos de canela y vainilla, así como algunas plantas de tabacl y mahis.</p>
<p>Aquí hay: una calabaza, una rama de canela (de su planta), un fruto de vainilla (de su planta), una hoja de tabaco (de su planta), una mazorca de maíz (de su planta).</p>
<p class="salidas"><a href="#a43">Este: Las Piedras Viejas</a><br><a href="#a39">Noreste: Explanada del Observatorio</a></p>
</div>
<div class="sitio" id="a43"><p><strong>43. Las Piedras Viejas</strong></p>
<p><img src="../imagenes/loc_a_43.png" alt="Las Piedras Viejas"></p>
<p>La explanada de las Piedras Viejas tiene en el centro una pequeña urna.</p>
<p>Aquí hay: una urna.</p>
<p><em>Las piedras que dan las apariciones, metidas en la urna, se hacen gemas.</em></p>
<p class="salidas"><a href="#a39">Norte: Explanada del Observatorio</a><br><a href="#a44">Este: El Akab D&#x27;zib</a><br><a href="#a45">Sur: Explanada de las Doncellas</a><br><a href="#a42">Oeste: El antiguo jardín</a></p>
</div>
<div class="sitio" id="a44"><p><strong>44. El Akab D&#x27;zib</strong></p>
<p><img src="../imagenes/loc_a_44.png" alt="El Akab D&#x27;zib"></p>
<p>Del Akab D&#x27;zib o edificio de las Escrituras Oscuras sólo queda su imponente fachada cubierta de símbolos y un pequeño altar frente a ella.</p>
<p>Aquí hay: un altar.</p>
<p class="salidas"><a href="#a43">Oeste: Las Piedras Viejas</a></p>
</div>
<div class="sitio" id="a45"><p><strong>45. Explanada de las Doncellas</strong></p>
<p><img src="../imagenes/loc_a_45.png" alt="Explanada de las Doncellas"></p>
<p>La última explanada del sur es la de las Doncellas, pequeño patio dominado por el edificio &quot;de las monjas&quot;. Su parte superior se ha derrumbado.</p>
<p class="salidas"><a href="#a43">Norte: Las Piedras Viejas</a><br><a href="#a46">Sur: La casa de las doncellas</a><br><a href="#a46">Entrar: La casa de las doncellas</a></p>
</div>
<div class="sitio" id="a46"><p><strong>46. La casa de las doncellas</strong></p>
<p><img src="../imagenes/loc_a_46.png" alt="La casa de las doncellas"></p>
<p>Un ruinoso interior es todo lo que queda del elegante palacio que antaño albergó a las vírgenes del sol.</p>
<p>Aquí hay: una vasija, una borla de algodón (a cambio de la rosa de piedra).</p>
<p class="salidas"><a href="#a45">Norte: Explanada de las Doncellas</a><br><a href="#a45">Salir: Explanada de las Doncellas</a></p>
</div>
<div class="sitio" id="a47"><p><strong>47. Los Tres Dinteles</strong></p>
<p><img src="../imagenes/loc_a_47.png" alt="Los Tres Dinteles"></p>
<p>En el inicio de la Vía Sagrada está el templo de los Tres Dinteles, copia del de Labná.</p>
<p class="salidas"><a href="#a49">Norte: La Vía Sagrada</a><br><a href="#a48">Este: El altar de Chac Mool</a><br><a href="#a24">Sur: Explanada de los Conos</a><br><a href="#a48">Entrar: El altar de Chac Mool</a></p>
</div>
<div class="sitio" id="a48"><p><strong>48. El altar de Chac Mool</strong></p>
<p><img src="../imagenes/loc_a_48.png" alt="El altar de Chac Mool"></p>
<p>El altar de Chac Mool está dominado por la estatua de su dios. En todo el lugar se percibe una sensación de energía contenida.</p>
<p>Aquí hay: un cuenco del Chac Mool.</p>
<p><em>Lo que se mete en el cuenco, de uno en uno, se transforma.</em></p>
<p class="salidas"><a href="#a47">Oeste: Los Tres Dinteles</a><br><a href="#a47">Salir: Los Tres Dinteles</a></p>
</div>
<div class="sitio" id="a49"><p><strong>49. La Vía Sagrada</strong></p>
<p><img src="../imagenes/loc_a_49.png" alt="La Vía Sagrada"></p>
<p>La Via Sagrada, arteria principal de Chichén Itzá es todavía bastante amplia y está flanqueada por árboles de cahuchtl.</p>
<p>Aquí hay: una rosa.</p>
<p class="salidas"><a href="#a47">Sur: Los Tres Dinteles</a><br><a href="#a50">Norte: El Cenote Sagrado</a></p>
</div>
<div class="sitio" id="a50"><p><strong>50. El Cenote Sagrado</strong></p>
<p><img src="../imagenes/loc_a_50.png" alt="El Cenote Sagrado"></p>
<p>Las turbias aguas del Cenote Sagrado quedan al fondo de un profundo semicírculo arbolado. En la zona alta hay un monumento al disco solar.</p>
<p class="salidas"><a href="#a49">Sur: La Vía Sagrada</a><br><a href="#a51">Bajar: Al borde del agua</a> <em>(cuando la tormenta derriba el árbol)</em></p>
</div>
<div class="sitio" id="a51"><p><strong>51. Al borde del agua</strong></p>
<p><img src="../imagenes/loc_a_51.png" alt="Al borde del agua"></p>
<p>Las sucias aguas del cenote son bastante desagradables si se piensa cual ha podido ser la causa (sacrificios) de la polución.</p>
<p>Aquí hay: un cilindro de madera (flotando, a cambio de la ampolla), un códice (dentro del cilindro).</p>
<p class="salidas"><a href="#a50">Subir: El Cenote Sagrado</a></p>
</div>
<div class="sitio" id="a52"><p><strong>52. El Templo del Jaguar</strong></p>
<p><img src="../imagenes/loc_a_52.png" alt="El Templo del Jaguar"></p>
<p>El Templo del Jaguar tiene dos pisos bien conservados y está situado al Noroeste del complejo.</p>
<p>Aquí hay: una jarra.</p>
<p class="salidas"><a href="#a55">Norte: El estadio</a><br><a href="#a25">Este: Tzompantli</a><br><a href="#a53">Sur: El piso inferior</a></p>
</div>
<div class="sitio" id="a53"><p><strong>53. El piso inferior</strong></p>
<p><img src="../imagenes/loc_a_53.png" alt="El piso inferior"></p>
<p>El piso inferior era un almacén profano donde se guardaban animales y ofrendas para los ritos de la zona superior.</p>
<p>Aquí hay: una pipa (a cambio del cigarro).</p>
<p class="salidas"><a href="#a52">Norte: El Templo del Jaguar</a><br><a href="#a54">Subir: El altar superior</a></p>
</div>
<div class="sitio" id="a54"><p><strong>54. El altar superior</strong></p>
<p><img src="../imagenes/loc_a_54.png" alt="El altar superior"></p>
<p>El misterioso recinto superior era una zona favorable a todo tipo de experiencias místicas.</p>
<p>Aquí hay: un cazo, un escoplo.</p>
<p class="salidas"><a href="#a53">Bajar: El piso inferior</a></p>
</div>
<div class="sitio" id="a55"><p><strong>55. El estadio</strong></p>
<p><img src="../imagenes/loc_a_55.png" alt="El estadio"></p>
<p>El estadio del juego de la pelota o Campo de Tlachtli tiene una cancha en forma de doble T y bancadas laterales formando gradas. Al Norte hay un alto muro y en su árido suelo crecen algunos cactus.</p>
<p>Aquí hay: una flor de peyotl (de los cactus), un panal nuevo (en el muro, con la pipa), un pectoral real (dentro de la bancada hueca), una llave (a cambio de la pelota).</p>
<p class="salidas"><a href="#a52">Sur: El Templo del Jaguar</a></p>
</div>
</div>
<script>
(function(){
var c=document.getElementById('sitios-a'),m=document.getElementById('mapa-a'),b=document.getElementById('todas-a');
function ver(id,mueve){
var s=document.getElementById(id);if(!s||s.parentNode!==c)return false;
c.querySelectorAll('.sitio').forEach(function(x){x.classList.toggle('ver',x===s)});
m.querySelectorAll('a').forEach(function(a){var k=a.getAttribute('href')==='#'+id;a.classList.toggle('aqui',k);
if(k){m.scrollTo({left:a.offsetLeft-m.clientWidth/2+64,top:a.offsetTop-m.clientHeight/2+40,behavior:'smooth'})}});
if(mueve)history.replaceState(null,'','#'+id);
return true}
c.classList.add('uno');b.hidden=false;
b.addEventListener('click',function(){c.classList.toggle('uno');b.textContent=c.classList.contains('uno')?b.dataset.todas:b.dataset.una});
document.addEventListener('click',function(e){var a=e.target.closest('a[href^="#a"]');if(a&&c.classList.contains('uno')&&ver(a.getAttribute('href').slice(1),true))e.preventDefault()});
if(!ver(location.hash.slice(1),false))ver('a16',false);
})();
</script>

Quién sale en cada sitio, y qué quiere, está en [las apariciones](LAS-APARICIONES.html).
