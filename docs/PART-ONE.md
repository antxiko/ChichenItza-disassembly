# Part one: the map

**Click on a place to go there**, then on its ways out to move around the game. In orange, the steps that ask for something; dotted, the ones with no way back. The original text comes first, then the translation.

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
<a href="#a16" style="left:1022px;top:478px"><img src="imagenes/loc_a_16.png" alt="Gate of the Spiders">16. Gate of the Spiders</a>
<a href="#a17" style="left:1022px;top:362px"><img src="imagenes/loc_a_17.png" alt="Guamo wood">17. Guamo wood</a>
<a href="#a18" style="left:1022px;top:594px"><img src="imagenes/loc_a_18.png" alt="Cacao wood">18. Cacao wood</a>
<a href="#a19" style="left:854px;top:478px"><img src="imagenes/loc_a_19.png" alt="The Thousand Columns">19. The Thousand Columns</a>
<a href="#a20" style="left:686px;top:478px"><img src="imagenes/loc_a_20.png" alt="Ucyabnal esplanade">20. Ucyabnal esplanade</a>
<a href="#a22" style="left:518px;top:478px"><img src="imagenes/loc_a_22.png" alt="Upper Temple">22. Upper Temple</a>
<a href="#a23" style="left:518px;top:594px"><img src="imagenes/loc_a_23.png" alt="South esplanade of the Castle">23. South esplanade of the Castle</a>
<a href="#a24" style="left:518px;top:362px"><img src="imagenes/loc_a_24.png" alt="Esplanade of the Cones">24. Esplanade of the Cones</a>
<a href="#a25" style="left:350px;top:362px"><img src="imagenes/loc_a_25.png" alt="Tzompantli">25. Tzompantli</a>
<a href="#a26" style="left:350px;top:246px"><img src="imagenes/loc_a_26.png" alt="The Snake pit">26. The Snake pit</a>
<a href="#a27" style="left:350px;top:478px"><img src="imagenes/loc_a_27.png" alt="Esplanade of the Eagles">27. Esplanade of the Eagles</a>
<a href="#a28" style="left:686px;top:594px"><img src="imagenes/loc_a_28.png" alt="The old market">28. The old market</a>
<a href="#a29" style="left:686px;top:710px"><img src="imagenes/loc_a_29.png" alt="The water path">29. The water path</a>
<a href="#a30" style="left:686px;top:826px"><img src="imagenes/loc_a_30.png" alt="Cenote of Xtloloc">30. Cenote of Xtloloc</a>
<a href="#a31" style="left:686px;top:362px"><img src="imagenes/loc_a_31.png" alt="Temple of the Warriors">31. Temple of the Warriors</a>
<a href="#a32" style="left:854px;top:246px"><img src="imagenes/loc_a_32.png" alt="Upper Platform">32. Upper Platform</a>
<a href="#a33" style="left:1022px;top:246px"><img src="imagenes/loc_a_33.png" alt="Inside the Temple">33. Inside the Temple</a>
<a href="#a34" style="left:518px;top:710px"><img src="imagenes/loc_a_34.png" alt="Facing the Tomb">34. Facing the Tomb</a>
<a href="#a35" style="left:350px;top:710px"><img src="imagenes/loc_a_35.png" alt="The Tomb">35. The Tomb</a>
<a href="#a36" style="left:182px;top:710px"><img src="imagenes/loc_a_36.png" alt="The crystal cave">36. The crystal cave</a>
<a href="#a37" style="left:518px;top:826px"><img src="imagenes/loc_a_37.png" alt="Facing the Chichanchob">37. Facing the Chichanchob</a>
<a href="#a38" style="left:350px;top:826px"><img src="imagenes/loc_a_38.png" alt="The Chichanchob">38. The Chichanchob</a>
<a href="#a39" style="left:518px;top:942px"><img src="imagenes/loc_a_39.png" alt="Esplanade of the Observatory">39. Esplanade of the Observatory</a>
<a href="#a40" style="left:350px;top:942px"><img src="imagenes/loc_a_40.png" alt="The Snail stairway">40. The Snail stairway</a>
<a href="#a41" style="left:182px;top:942px"><img src="imagenes/loc_a_41.png" alt="The dome">41. The dome</a>
<a href="#a42" style="left:350px;top:1058px"><img src="imagenes/loc_a_42.png" alt="The old garden">42. The old garden</a>
<a href="#a43" style="left:518px;top:1058px"><img src="imagenes/loc_a_43.png" alt="The Old Stones">43. The Old Stones</a>
<a href="#a44" style="left:686px;top:1058px"><img src="imagenes/loc_a_44.png" alt="The Akab D&#x27;zib">44. The Akab D&#x27;zib</a>
<a href="#a45" style="left:518px;top:1174px"><img src="imagenes/loc_a_45.png" alt="Esplanade of the Maidens">45. Esplanade of the Maidens</a>
<a href="#a46" style="left:518px;top:1290px"><img src="imagenes/loc_a_46.png" alt="The house of the maidens">46. The house of the maidens</a>
<a href="#a47" style="left:518px;top:246px"><img src="imagenes/loc_a_47.png" alt="The Three Lintels">47. The Three Lintels</a>
<a href="#a48" style="left:686px;top:246px"><img src="imagenes/loc_a_48.png" alt="The altar of Chac Mool">48. The altar of Chac Mool</a>
<a href="#a49" style="left:518px;top:130px"><img src="imagenes/loc_a_49.png" alt="The Sacred Way">49. The Sacred Way</a>
<a href="#a50" style="left:518px;top:14px"><img src="imagenes/loc_a_50.png" alt="The Sacred Cenote">50. The Sacred Cenote</a>
<a href="#a51" style="left:686px;top:14px"><img src="imagenes/loc_a_51.png" alt="At the water&#x27;s edge">51. At the water&#x27;s edge</a>
<a href="#a52" style="left:182px;top:362px"><img src="imagenes/loc_a_52.png" alt="The Temple of the Jaguar">52. The Temple of the Jaguar</a>
<a href="#a53" style="left:182px;top:478px"><img src="imagenes/loc_a_53.png" alt="The lower floor">53. The lower floor</a>
<a href="#a54" style="left:14px;top:478px"><img src="imagenes/loc_a_54.png" alt="The upper altar">54. The upper altar</a>
<a href="#a55" style="left:182px;top:246px"><img src="imagenes/loc_a_55.png" alt="The stadium">55. The stadium</a>
</div></div>
<p><button id="todas-a" hidden data-una="See a single screen" data-todas="See all the screens">See all the screens</button></p>
<div id="sitios-a">
<div class="sitio" id="a16"><p><strong>16. Gate of the Spiders</strong></p>
<p><img src="imagenes/loc_a_16.png" alt="Gate of the Spiders"></p>
<p>Este claro ante la Puerta de las Arañas está casi invadido por la selva. Hacia el Sur todavía queda un poco de bosque limítrofe y hacia el Este el Sabke se aleja hacia los Templos Sagrados.</p>
<p class="trad">This clearing before the Gate of the Spiders is almost overrun by the jungle. To the south there is still a bit of the bordering wood, and to the east the Sabke leads away towards the Sacred Temples.</p>
<p>Here you find: a plate, a carved spider (on the gate).</p>
<p><em>The first part starts here.</em></p>
<p class="salidas"><a href="#a17">North: Guamo wood</a><br><a href="#a18">South: Cacao wood</a><br><a href="#a19">West: The Thousand Columns</a> <em>(poisonous spiders drop on you: smeared with guama liquid they do not bite)</em></p>
</div>
<div class="sitio" id="a17"><p><strong>17. Guamo wood</strong></p>
<p><img src="imagenes/loc_a_17.png" alt="Guamo wood"></p>
<p>Es una zona boscosa que por el Norte y Este empieza a ser ahogada por el avance de la intrincada maleza selvática y en la que aún resisten, entre las especies cultivadas antaño, algunos elegantes guamos.</p>
<p class="trad">A wooded area which to the north and east is starting to be choked by the advance of the tangled jungle undergrowth, and where a few elegant guamo trees still hold out among the species grown here long ago.</p>
<p>Here you find: a guama pod (by shaking the tree).</p>
<p class="salidas"><a href="#a16">South: Gate of the Spiders</a></p>
</div>
<div class="sitio" id="a18"><p><strong>18. Cacao wood</strong></p>
<p><img src="imagenes/loc_a_18.png" alt="Cacao wood"></p>
<p>Antigua zona de cultivo casi ahogada por el espeso monte y donde subsisten árboles de belché y cacao.</p>
<p class="trad">Old farmland almost choked by the thick growth, where belché and cacao trees survive.</p>
<p>Here you find: a cacao fruit (from its tree), a piece of belché bark (by cutting it with the lancet).</p>
<p class="salidas"><a href="#a16">North: Gate of the Spiders</a></p>
</div>
<div class="sitio" id="a19"><p><strong>19. The Thousand Columns</strong></p>
<p><img src="imagenes/loc_a_19.png" alt="The Thousand Columns"></p>
<p>Esta zona llena de columnas era el sitio de reunión de las órdenes militares y zona de entrada hacia la ciudad.</p>
<p class="trad">This area full of columns was the meeting place of the military orders and the way into the city.</p>
<p>Here you find: an abandoned honeycomb, a knife (the eagle brings it down).</p>
<p class="salidas"><a href="#a16">East: Gate of the Spiders</a> <em>(poisonous spiders, the same)</em><br><a href="#a20">West: Ucyabnal esplanade</a></p>
</div>
<div class="sitio" id="a20"><p><strong>20. Ucyabnal esplanade</strong></p>
<p><img src="imagenes/loc_a_20.png" alt="Ucyabnal esplanade"></p>
<p>La explanada de Ucyabnal es una terraza que une las Mil Columnas con la imponente Pirámide central.</p>
<p class="trad">The Ucyabnal esplanade is a terrace that joins the Thousand Columns to the imposing central Pyramid.</p>
<p class="salidas"><a href="#a31">North: Temple of the Warriors</a><br><a href="#a19">East: The Thousand Columns</a><br><a href="#a28">South: The old market</a><br><a href="#a22">Up: Upper Temple</a><br><a href="#a22">West: Upper Temple</a></p>
</div>
<div class="sitio" id="a22"><p><strong>22. Upper Temple</strong></p>
<p><img src="imagenes/loc_a_22.png" alt="Upper Temple"></p>
<p>La hábil distribución de la luz resalta el volumen de los pilares, la penumbra de las paredes y el extraño suelo.</p>
<p class="trad">The skilful play of light brings out the bulk of the pillars, the gloom of the walls and the strange floor.</p>
<p>Here you find: a ring (in return for the chocolate).</p>
<p><em>The first part ends here: under one of the floor slabs.</em></p>
<p class="salidas"><a href="#a24">North: Esplanade of the Cones</a><br><a href="#a20">East: Ucyabnal esplanade</a><br><a href="#a23">South: South esplanade of the Castle</a><br><a href="#a27">West: Esplanade of the Eagles</a></p>
</div>
<div class="sitio" id="a23"><p><strong>23. South esplanade of the Castle</strong></p>
<p><img src="imagenes/loc_a_23.png" alt="South esplanade of the Castle"></p>
<p>La explanada del Castillo, dominada al norte por la colosal Pirámide, es un amplio patio desde el que arranca la ruta Sur.</p>
<p class="trad">The esplanade of the Castle, dominated to the north by the colossal Pyramid, is a wide courtyard where the southern route begins.</p>
<p class="salidas"><a href="#a28">East: The old market</a><br><a href="#a34">South: Facing the Tomb</a><br><a href="#a22">Up: Upper Temple</a><br><a href="#a22">North: Upper Temple</a></p>
</div>
<div class="sitio" id="a24"><p><strong>24. Esplanade of the Cones</strong></p>
<p><img src="imagenes/loc_a_24.png" alt="Esplanade of the Cones"></p>
<p>La explanada de los Conos, al Norte de la Pirámide, tiene cientos de conos de piedra semienterrados.</p>
<p class="trad">The esplanade of the Cones, north of the Pyramid, has hundreds of half-buried stone cones.</p>
<p class="salidas"><a href="#a47">North: The Three Lintels</a><br><a href="#a31">East: Temple of the Warriors</a><br><a href="#a25">West: Tzompantli</a><br><a href="#a22">Up: Upper Temple</a><br><a href="#a22">South: Upper Temple</a></p>
</div>
<div class="sitio" id="a25"><p><strong>25. Tzompantli</strong></p>
<p><img src="imagenes/loc_a_25.png" alt="Tzompantli"></p>
<p>El Tzompantli, o zona de las calaveras, es llamada así por la multitud de craneos encontrados, tanto de piedra como de hueso. En uno de sus lados hay una fosa.</p>
<p class="trad">The Tzompantli, or place of the skulls, is so called because of the many skulls found there, both of stone and of bone. On one of its sides there is a pit.</p>
<p class="salidas"><a href="#a24">East: Esplanade of the Cones</a><br><a href="#a27">South: Esplanade of the Eagles</a><br><a href="#a52">West: The Temple of the Jaguar</a><br><a href="#a26">Down: The Snake pit</a> <em>(with the jade snake inside; otherwise it is death)</em></p>
</div>
<div class="sitio" id="a26"><p><strong>26. The Snake pit</strong></p>
<p><img src="imagenes/loc_a_26.png" alt="The Snake pit"></p>
<p>La fosa de las Serpientes es un desagradable, oscuro y maloliente agujero de unos dos metros cuadrados excavado en el duro suelo yucatano. Hay un ondulante nudo de adormecidos reptiles.</p>
<p class="trad">The Snake pit is an unpleasant, dark and foul-smelling hole some two metres square, dug in the hard ground of Yucatan. There is a writhing knot of drowsy reptiles.</p>
<p class="salidas"><a href="#a25">Up: Tzompantli</a></p>
</div>
<div class="sitio" id="a27"><p><strong>27. Esplanade of the Eagles</strong></p>
<p><img src="imagenes/loc_a_27.png" alt="Esplanade of the Eagles"></p>
<p>La explanada de las Aguilas está al Oeste de la Pirámide. Es llamada así porque en ella hay varias representaciones de estas veneradas rapaces.</p>
<p class="trad">The esplanade of the Eagles is to the west of the Pyramid. It is so called because it holds several images of these revered birds of prey.</p>
<p class="salidas"><a href="#a25">North: Tzompantli</a><br><a href="#a22">Up: Upper Temple</a><br><a href="#a22">East: Upper Temple</a><br><a href="#a19">Eat the mescal button: The Thousand Columns</a> <em>(an eagle brings the knife down)</em></p>
</div>
<div class="sitio" id="a28"><p><strong>28. The old market</strong></p>
<p><img src="imagenes/loc_a_28.png" alt="The old market"></p>
<p>El antaño bullicioso mercado no es hoy más que un amplio recinto vacío. Su suelo ha revelado restos de granos, tintes y especias.</p>
<p class="trad">The once bustling market is now no more than a wide, empty enclosure. Its floor has yielded remains of grain, dyes and spices.</p>
<p>Here you find: a casserole, a flask (by turning the ring), a pot (by turning the ring), an ampoule (by turning the ring).</p>
<p class="salidas"><a href="#a20">North: Ucyabnal esplanade</a><br><a href="#a29">South: The water path</a><br><a href="#a23">West: South esplanade of the Castle</a></p>
</div>
<div class="sitio" id="a29"><p><strong>29. The water path</strong></p>
<p><img src="imagenes/loc_a_29.png" alt="The water path"></p>
<p>Este sendero unía el centro comercial con el agua.</p>
<p class="trad">This path joined the trading centre to the water.</p>
<p class="salidas"><a href="#a28">North: The old market</a><br><a href="#a30">South: Cenote of Xtloloc</a></p>
</div>
<div class="sitio" id="a30"><p><strong>30. Cenote of Xtloloc</strong></p>
<p><img src="imagenes/loc_a_30.png" alt="Cenote of Xtloloc"></p>
<p>El cenote de Xtloloc es hoy una apacible laguna rodeada de árboles de copalli, pero antaño cumplía una importantísima función pública y sus cristalinas aguas tenían una merecida fama en toda la región debido al excelente sabor que daban a las ofrendas.</p>
<p class="trad">The cenote of Xtloloc is now a peaceful lagoon surrounded by copalli trees, but long ago it had a most important public role, and its crystal-clear waters were rightly famous throughout the region for the excellent flavour they gave to the offerings.</p>
<p class="salidas"><a href="#a29">North: The water path</a></p>
</div>
<div class="sitio" id="a31"><p><strong>31. Temple of the Warriors</strong></p>
<p><img src="imagenes/loc_a_31.png" alt="Temple of the Warriors"></p>
<p>El Templo de los Guerreros tiene una escalinata de acceso flanqueada por columnas. Forma la esquina Nororiental del complejo arquitectónico.</p>
<p class="trad">The Temple of the Warriors has a stairway flanked by columns. It forms the north-east corner of the group of buildings.</p>
<p class="salidas"><a href="#a20">South: Ucyabnal esplanade</a><br><a href="#a24">West: Esplanade of the Cones</a><br><a href="#a32">Up: Upper Platform</a></p>
</div>
<div class="sitio" id="a32"><p><strong>32. Upper Platform</strong></p>
<p><img src="imagenes/loc_a_32.png" alt="Upper Platform"></p>
<p>La Terraza Superior del Templo de los Guerreros está adornada con una estatua yacente. Al Este está el pórtico que lleva al interior.</p>
<p class="trad">The Upper Terrace of the Temple of the Warriors is adorned with a reclining statue. To the east is the portico that leads inside.</p>
<p>Here you find: a lancet, a metal prism (in return for the purified knife).</p>
<p class="salidas"><a href="#a33">East: Inside the Temple</a><br><a href="#a33">In: Inside the Temple</a><br><a href="#a31">Down: Temple of the Warriors</a></p>
</div>
<div class="sitio" id="a33"><p><strong>33. Inside the Temple</strong></p>
<p><img src="imagenes/loc_a_33.png" alt="Inside the Temple"></p>
<p>El interior del Templo es una amplia estancia en semipenumbra en la que destacan varias columnas con evidente función simbólica.</p>
<p class="trad">The inside of the Temple is a large room in half-light, with several columns that clearly have a symbolic purpose.</p>
<p>Here you find: a soup bowl, a mallet.</p>
<p class="salidas"><a href="#a32">West: Upper Platform</a><br><a href="#a32">Out: Upper Platform</a></p>
</div>
<div class="sitio" id="a34"><p><strong>34. Facing the Tomb</strong></p>
<p><img src="imagenes/loc_a_34.png" alt="Facing the Tomb"></p>
<p>La Ruta Sur pasa frente al Sepulcro del Gran Sacerdote, edificio construido alrededor de un nucleo macizo que es lo único que hoy dia puede visitarse.</p>
<p class="trad">The Southern Route passes in front of the Tomb of the High Priest, a building raised around a solid core which is all that can be visited today.</p>
<p class="salidas"><a href="#a23">North: South esplanade of the Castle</a><br><a href="#a37">South: Facing the Chichanchob</a><br><a href="#a35">West: The Tomb</a><br><a href="#a35">In: The Tomb</a></p>
</div>
<div class="sitio" id="a35"><p><strong>35. The Tomb</strong></p>
<p><img src="imagenes/loc_a_35.png" alt="The Tomb"></p>
<p>Esta estancia de bajo techo y empedradas paredes ha sido llamada el Sepulcro porque en ella se han encontrado algunas tumbas sacerdotales.</p>
<p class="trad">This low-roofed room with stone walls has been called the Tomb because some priests&#x27; graves were found in it.</p>
<p class="salidas"><a href="#a34">East: Facing the Tomb</a><br><a href="#a34">Out: Facing the Tomb</a><br><a href="#a36">Down: The crystal cave</a> <em>(once the priests have their breastplate)</em></p>
</div>
<div class="sitio" id="a36"><p><strong>36. The crystal cave</strong></p>
<p><img src="imagenes/loc_a_36.png" alt="The crystal cave"></p>
<p>En esta gruta, de paredes enriquecidas por brillantes vetas de cristal de roca, se encontró a principios de siglo un enterramiento con ofrendas de tal calidad que demostraron la importancia que tenía el gran Sacerdote. Posteriormente la entrada fue cegada y, a pesar de varios intentos, no se había vuelto a encontrar.</p>
<p class="trad">In this cave, its walls enriched by gleaming veins of rock crystal, a burial was found at the turn of the century with offerings of such quality that they proved how important the High Priest was. Later the entrance was blocked up and, despite several attempts, it had not been found again.</p>
<p>Here you find: a piece of crystal (by chipping the wall).</p>
<p class="salidas"><a href="#a35">Up: The Tomb</a></p>
</div>
<div class="sitio" id="a37"><p><strong>37. Facing the Chichanchob</strong></p>
<p><img src="imagenes/loc_a_37.png" alt="Facing the Chichanchob"></p>
<p>La Ruta Sur pasa frente al Chichanchob o Casa Colorada. Algunas inscripciones en sus paredes sugieren que fue un lugar de curación.</p>
<p class="trad">The Southern Route passes in front of the Chichanchob or Red House. Some inscriptions on its walls suggest that it was a place of healing.</p>
<p class="salidas"><a href="#a34">North: Facing the Tomb</a><br><a href="#a39">South: Esplanade of the Observatory</a><br><a href="#a38">West: The Chichanchob</a><br><a href="#a38">In: The Chichanchob</a></p>
</div>
<div class="sitio" id="a38"><p><strong>38. The Chichanchob</strong></p>
<p><img src="imagenes/loc_a_38.png" alt="The Chichanchob"></p>
<p>En las excavaciones hechas en el interior se han descubierto instrumentos que confirman que fue una especie de hospital.</p>
<p class="trad">The digs carried out inside have turned up instruments which confirm that it was a kind of hospital.</p>
<p>Here you find: a blanket.</p>
<p class="salidas"><a href="#a37">East: Facing the Chichanchob</a><br><a href="#a37">Out: Facing the Chichanchob</a></p>
</div>
<div class="sitio" id="a39"><p><strong>39. Esplanade of the Observatory</strong></p>
<p><img src="imagenes/loc_a_39.png" alt="Esplanade of the Observatory"></p>
<p>Las explanadas reciben nombre según el edificio frente al que se encuentran. Desde la del Observatorio vemos el Caracol, gran torreón circular dedicado a la observación de los astros.</p>
<p class="trad">The esplanades are named after the building they face. From that of the Observatory we can see the Snail, a great round tower given over to watching the stars.</p>
<p><em>Here Coatlicue steals everything you carry, unless you have the jade snake.</em></p>
<p class="salidas"><a href="#a37">North: Facing the Chichanchob</a><br><a href="#a40">West: The Snail stairway</a><br><a href="#a42">South-west: The old garden</a><br><a href="#a43">South: The Old Stones</a><br><a href="#a40">In: The Snail stairway</a></p>
</div>
<div class="sitio" id="a40"><p><strong>40. The Snail stairway</strong></p>
<p><img src="imagenes/loc_a_40.png" alt="The Snail stairway"></p>
<p>El oscuro interior está dominado por una escalera helicoidal a la que se debe el sobrenombre del caracol.</p>
<p class="trad">The dark interior is dominated by a spiral staircase, from which the Snail takes its nickname.</p>
<p class="salidas"><a href="#a41">Up: The dome</a><br><a href="#a39">East: Esplanade of the Observatory</a><br><a href="#a39">Out: Esplanade of the Observatory</a></p>
</div>
<div class="sitio" id="a41"><p><strong>41. The dome</strong></p>
<p><img src="imagenes/loc_a_41.png" alt="The dome"></p>
<p>La Cúpula tiene paredes semicirculares con ventanas alargadas que permiten una mejor observación.</p>
<p class="trad">The Dome has semicircular walls with long windows that allow better observation.</p>
<p>Here you find: a golden sun, a jade snake.</p>
<p class="salidas"><a href="#a40">Down: The Snail stairway</a><br><a href="#a40">Out: The Snail stairway</a></p>
</div>
<div class="sitio" id="a42"><p><strong>42. The old garden</strong></p>
<p><img src="imagenes/loc_a_42.png" alt="The old garden"></p>
<p>Aunque la maleza tropical lo ha invadido todo, se sabe que esta zona fue un antiguo vivero, orgullo de los sabios que trabajaban en el Observatorio. Hoy dia han vuelto a nacer, quizá provenientes de antiguas semillas, algunos arbustos de canela y vainilla, así como algunas plantas de tabacl y mahis.</p>
<p class="trad">Although the tropical undergrowth has taken it all over, it is known that this area was an old plant nursery, the pride of the wise men who worked in the Observatory. Today, perhaps from ancient seeds, a few cinnamon and vanilla shrubs have grown again, as well as some tobacco and maize plants.</p>
<p>Here you find: a gourd, a cinnamon branch (from its plant), a vanilla fruit (from its plant), a tobacco leaf (from its plant), a corn cob (from its plant).</p>
<p class="salidas"><a href="#a43">East: The Old Stones</a><br><a href="#a39">North-east: Esplanade of the Observatory</a></p>
</div>
<div class="sitio" id="a43"><p><strong>43. The Old Stones</strong></p>
<p><img src="imagenes/loc_a_43.png" alt="The Old Stones"></p>
<p>La explanada de las Piedras Viejas tiene en el centro una pequeña urna.</p>
<p class="trad">The esplanade of the Old Stones has a small urn in the middle.</p>
<p>Here you find: an urn.</p>
<p><em>The stones the apparitions give you turn into gems in the urn.</em></p>
<p class="salidas"><a href="#a39">North: Esplanade of the Observatory</a><br><a href="#a44">East: The Akab D&#x27;zib</a><br><a href="#a45">South: Esplanade of the Maidens</a><br><a href="#a42">West: The old garden</a></p>
</div>
<div class="sitio" id="a44"><p><strong>44. The Akab D&#x27;zib</strong></p>
<p><img src="imagenes/loc_a_44.png" alt="The Akab D&#x27;zib"></p>
<p>Del Akab D&#x27;zib o edificio de las Escrituras Oscuras sólo queda su imponente fachada cubierta de símbolos y un pequeño altar frente a ella.</p>
<p class="trad">Of the Akab D&#x27;zib, or building of the Dark Writings, only its imposing façade covered with symbols is left, with a small altar in front of it.</p>
<p>Here you find: an altar.</p>
<p class="salidas"><a href="#a43">West: The Old Stones</a></p>
</div>
<div class="sitio" id="a45"><p><strong>45. Esplanade of the Maidens</strong></p>
<p><img src="imagenes/loc_a_45.png" alt="Esplanade of the Maidens"></p>
<p>La última explanada del sur es la de las Doncellas, pequeño patio dominado por el edificio &quot;de las monjas&quot;. Su parte superior se ha derrumbado.</p>
<p class="trad">The last esplanade to the south is that of the Maidens, a small courtyard dominated by the building &quot;of the nuns&quot;. Its upper part has collapsed.</p>
<p class="salidas"><a href="#a43">North: The Old Stones</a><br><a href="#a46">South: The house of the maidens</a><br><a href="#a46">In: The house of the maidens</a></p>
</div>
<div class="sitio" id="a46"><p><strong>46. The house of the maidens</strong></p>
<p><img src="imagenes/loc_a_46.png" alt="The house of the maidens"></p>
<p>Un ruinoso interior es todo lo que queda del elegante palacio que antaño albergó a las vírgenes del sol.</p>
<p class="trad">A crumbling interior is all that is left of the elegant palace that once housed the virgins of the sun.</p>
<p>Here you find: a vessel, a cotton tassel (in return for the stone rose).</p>
<p class="salidas"><a href="#a45">North: Esplanade of the Maidens</a><br><a href="#a45">Out: Esplanade of the Maidens</a></p>
</div>
<div class="sitio" id="a47"><p><strong>47. The Three Lintels</strong></p>
<p><img src="imagenes/loc_a_47.png" alt="The Three Lintels"></p>
<p>En el inicio de la Vía Sagrada está el templo de los Tres Dinteles, copia del de Labná.</p>
<p class="trad">At the start of the Sacred Way is the temple of the Three Lintels, a copy of the one at Labná.</p>
<p class="salidas"><a href="#a49">North: The Sacred Way</a><br><a href="#a48">East: The altar of Chac Mool</a><br><a href="#a24">South: Esplanade of the Cones</a><br><a href="#a48">In: The altar of Chac Mool</a></p>
</div>
<div class="sitio" id="a48"><p><strong>48. The altar of Chac Mool</strong></p>
<p><img src="imagenes/loc_a_48.png" alt="The altar of Chac Mool"></p>
<p>El altar de Chac Mool está dominado por la estatua de su dios. En todo el lugar se percibe una sensación de energía contenida.</p>
<p class="trad">The altar of Chac Mool is dominated by the statue of its god. All over the place there is a feeling of pent-up energy.</p>
<p>Here you find: a bowl of Chac Mool.</p>
<p><em>Whatever you put in the bowl, one thing at a time, is transformed.</em></p>
<p class="salidas"><a href="#a47">West: The Three Lintels</a><br><a href="#a47">Out: The Three Lintels</a></p>
</div>
<div class="sitio" id="a49"><p><strong>49. The Sacred Way</strong></p>
<p><img src="imagenes/loc_a_49.png" alt="The Sacred Way"></p>
<p>La Via Sagrada, arteria principal de Chichén Itzá es todavía bastante amplia y está flanqueada por árboles de cahuchtl.</p>
<p class="trad">The Sacred Way, the main artery of Chichén Itzá, is still quite wide and is flanked by cahuchtl trees.</p>
<p>Here you find: a rose.</p>
<p class="salidas"><a href="#a47">South: The Three Lintels</a><br><a href="#a50">North: The Sacred Cenote</a></p>
</div>
<div class="sitio" id="a50"><p><strong>50. The Sacred Cenote</strong></p>
<p><img src="imagenes/loc_a_50.png" alt="The Sacred Cenote"></p>
<p>Las turbias aguas del Cenote Sagrado quedan al fondo de un profundo semicírculo arbolado. En la zona alta hay un monumento al disco solar.</p>
<p class="trad">The murky waters of the Sacred Cenote lie at the bottom of a deep, tree-lined semicircle. In the upper part there is a monument to the sun disc.</p>
<p class="salidas"><a href="#a49">South: The Sacred Way</a><br><a href="#a51">Down: At the water&#x27;s edge</a> <em>(once the storm knocks the tree down)</em></p>
</div>
<div class="sitio" id="a51"><p><strong>51. At the water&#x27;s edge</strong></p>
<p><img src="imagenes/loc_a_51.png" alt="At the water&#x27;s edge"></p>
<p>Las sucias aguas del cenote son bastante desagradables si se piensa cual ha podido ser la causa (sacrificios) de la polución.</p>
<p class="trad">The dirty waters of the cenote are rather unpleasant if you think of what may have caused the pollution (sacrifices).</p>
<p>Here you find: a wooden cylinder (floating, in return for the ampoule), a codex (inside the cylinder).</p>
<p class="salidas"><a href="#a50">Up: The Sacred Cenote</a></p>
</div>
<div class="sitio" id="a52"><p><strong>52. The Temple of the Jaguar</strong></p>
<p><img src="imagenes/loc_a_52.png" alt="The Temple of the Jaguar"></p>
<p>El Templo del Jaguar tiene dos pisos bien conservados y está situado al Noroeste del complejo.</p>
<p class="trad">The Temple of the Jaguar has two well-preserved floors and stands to the north-west of the complex.</p>
<p>Here you find: a jug.</p>
<p class="salidas"><a href="#a55">North: The stadium</a><br><a href="#a25">East: Tzompantli</a><br><a href="#a53">South: The lower floor</a></p>
</div>
<div class="sitio" id="a53"><p><strong>53. The lower floor</strong></p>
<p><img src="imagenes/loc_a_53.png" alt="The lower floor"></p>
<p>El piso inferior era un almacén profano donde se guardaban animales y ofrendas para los ritos de la zona superior.</p>
<p class="trad">The lower floor was a secular storehouse where animals and offerings were kept for the rites of the upper area.</p>
<p>Here you find: a pipe (in return for the cigar).</p>
<p class="salidas"><a href="#a52">North: The Temple of the Jaguar</a><br><a href="#a54">Up: The upper altar</a></p>
</div>
<div class="sitio" id="a54"><p><strong>54. The upper altar</strong></p>
<p><img src="imagenes/loc_a_54.png" alt="The upper altar"></p>
<p>El misterioso recinto superior era una zona favorable a todo tipo de experiencias místicas.</p>
<p class="trad">The mysterious upper chamber was a place favourable to all kinds of mystical experiences.</p>
<p>Here you find: a saucepan, a chisel.</p>
<p class="salidas"><a href="#a53">Down: The lower floor</a></p>
</div>
<div class="sitio" id="a55"><p><strong>55. The stadium</strong></p>
<p><img src="imagenes/loc_a_55.png" alt="The stadium"></p>
<p>El estadio del juego de la pelota o Campo de Tlachtli tiene una cancha en forma de doble T y bancadas laterales formando gradas. Al Norte hay un alto muro y en su árido suelo crecen algunos cactus.</p>
<p class="trad">The stadium for the ball game, or Field of Tlachtli, has a court in the shape of a double T and side benches forming stands. To the north there is a high wall, and a few cacti grow in its arid ground.</p>
<p>Here you find: a peyotl flower (from the cacti), a new honeycomb (in the wall, with the pipe), a royal breastplate (inside the hollow bench), a key (in return for the ball).</p>
<p class="salidas"><a href="#a52">South: The Temple of the Jaguar</a></p>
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

Who turns up in each place, and what they want, is in [the apparitions](THE-APPARITIONS.html).
