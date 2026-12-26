# Part two: the map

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
<div class="mapa" id="mapa-b"><div class="plano" style="width:1840px;height:1744px">
<svg width="1840" height="1744"><line x1="582" y1="44" x2="750" y2="44" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="44" x2="582" y2="160" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="44" x2="750" y2="160" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="44" x2="1086" y2="44" stroke="#6a6aa8" stroke-width="3"/><line x1="1086" y1="44" x2="1086" y2="160" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="160" x2="582" y2="160" stroke="#b8862f" stroke-width="3"/><line x1="414" y1="160" x2="414" y2="276" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="160" x2="582" y2="276" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="160" x2="582" y2="624" stroke="#b8862f" stroke-width="3"/><line x1="1086" y1="160" x2="1254" y2="160" stroke="#b8862f" stroke-width="3"/><line x1="1086" y1="160" x2="1086" y2="276" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="160" x2="1254" y2="276" stroke="#6a6aa8" stroke-width="3"/><line x1="246" y1="276" x2="414" y2="276" stroke="#6a6aa8" stroke-width="3"/><line x1="246" y1="276" x2="246" y2="392" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="276" x2="750" y2="276" stroke="#b8862f" stroke-width="3"/><line x1="750" y1="276" x2="750" y2="392" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="276" x2="1086" y2="276" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="276" x2="918" y2="392" stroke="#b8862f" stroke-width="3"/><line x1="1254" y1="276" x2="1422" y2="276" stroke="#b8862f" stroke-width="3"/><line x1="1422" y1="276" x2="1422" y2="392" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="624" x2="750" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="624" x2="414" y2="624" stroke="#b8862f" stroke-width="3" stroke-dasharray="7 6"/><line x1="750" y1="624" x2="918" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="624" x2="750" y2="508" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="624" x2="246" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="624" x2="414" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="740" x2="582" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="740" x2="246" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="740" x2="414" y2="856" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="856" x2="414" y2="972" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="856" x2="246" y2="856" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="972" x2="246" y2="972" stroke="#6a6aa8" stroke-width="3"/><line x1="246" y1="508" x2="246" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="246" y1="624" x2="78" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="246" y1="740" x2="78" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="246" y1="856" x2="78" y2="856" stroke="#6a6aa8" stroke-width="3"/><line x1="246" y1="972" x2="78" y2="972" stroke="#6a6aa8" stroke-width="3"/><line x1="78" y1="856" x2="1254" y2="856" stroke="#b8862f" stroke-width="3" stroke-dasharray="7 6"/><line x1="582" y1="740" x2="582" y2="856" stroke="#6a6aa8" stroke-width="3"/><line x1="1086" y1="856" x2="1254" y2="856" stroke="#6a6aa8" stroke-width="3"/><line x1="1086" y1="856" x2="1422" y2="856" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="856" x2="1422" y2="856" stroke="#6a6aa8" stroke-width="3"/><line x1="1422" y1="856" x2="1422" y2="972" stroke="#6a6aa8" stroke-width="3"/><line x1="1422" y1="1320" x2="1422" y2="1204" stroke="#6a6aa8" stroke-width="3"/><line x1="1422" y1="1320" x2="1590" y2="1320" stroke="#6a6aa8" stroke-width="3"/><line x1="1422" y1="1320" x2="1254" y2="1320" stroke="#b8862f" stroke-width="3"/><line x1="1422" y1="1088" x2="1422" y2="1204" stroke="#6a6aa8" stroke-width="3"/><line x1="1422" y1="1088" x2="1422" y2="972" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="1422" y1="1088" x2="1254" y2="1088" stroke="#6a6aa8" stroke-width="3"/><line x1="1422" y1="972" x2="1254" y2="1088" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="1088" x2="1086" y2="1204" stroke="#6a6aa8" stroke-width="3"/><line x1="1422" y1="1204" x2="1254" y2="1088" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="1422" y1="1204" x2="1422" y2="972" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="1590" y1="1320" x2="1590" y2="1436" stroke="#6a6aa8" stroke-width="3"/><line x1="1590" y1="1436" x2="1590" y2="1552" stroke="#6a6aa8" stroke-width="3"/><line x1="1590" y1="1552" x2="1590" y2="1668" stroke="#b8862f" stroke-width="3"/><line x1="1590" y1="1552" x2="1758" y2="1552" stroke="#b8862f" stroke-width="3"/><line x1="1590" y1="1552" x2="1422" y2="1552" stroke="#b8862f" stroke-width="3"/><line x1="1254" y1="1320" x2="1254" y2="1436" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="1436" x2="1086" y2="1552" stroke="#b8862f" stroke-width="3"/><line x1="1086" y1="1552" x2="918" y2="1668" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="1668" x2="1086" y2="1668" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="1668" x2="750" y2="1668" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="1668" x2="582" y2="1668" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="1668" x2="582" y2="1552" stroke="#b8862f" stroke-width="3"/><line x1="582" y1="1552" x2="582" y2="1436" stroke="#b8862f" stroke-width="3"/><line x1="582" y1="1436" x2="582" y2="1320" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="1320" x2="582" y2="1204" stroke="#b8862f" stroke-width="3" stroke-dasharray="7 6"/></svg>
<a href="#b10" style="left:518px;top:14px"><img src="imagenes/loc_b_10.png" alt="The urn chamber">10. The urn chamber</a>
<a href="#b11" style="left:686px;top:14px"><img src="imagenes/loc_b_11.png" alt="The log">11. The log</a>
<a href="#b12" style="left:1022px;top:14px"><img src="imagenes/loc_b_12.png" alt="The mushrooms">12. The mushrooms</a>
<a href="#b13" style="left:350px;top:130px"><img src="imagenes/loc_b_13.png" alt="The water channel">13. The water channel</a>
<a href="#b14" style="left:518px;top:130px"><img src="imagenes/loc_b_14.png" alt="The red-hot floor">14. The red-hot floor</a>
<a href="#b15" style="left:686px;top:130px"><img src="imagenes/loc_b_15.png" alt="The four niches">15. The four niches</a>
<a href="#b16" style="left:1022px;top:130px"><img src="imagenes/loc_b_16.png" alt="The mahogany door">16. The mahogany door</a>
<a href="#b17" style="left:1190px;top:130px"><img src="imagenes/loc_b_17.png" alt="Behind the door">17. Behind the door</a>
<a href="#b18" style="left:182px;top:246px"><img src="imagenes/loc_b_18.png" alt="The mallet">18. The mallet</a>
<a href="#b19" style="left:350px;top:246px"><img src="imagenes/loc_b_19.png" alt="The gas chamber">19. The gas chamber</a>
<a href="#b20" style="left:518px;top:246px"><img src="imagenes/loc_b_20.png" alt="The engravings">20. The engravings</a>
<a href="#b21" style="left:686px;top:246px"><img src="imagenes/loc_b_21.png" alt="The obsidian chamber">21. The obsidian chamber</a>
<a href="#b22" style="left:854px;top:246px"><img src="imagenes/loc_b_22.png" alt="The trap of the walls">22. The trap of the walls</a>
<a href="#b23" style="left:1022px;top:246px"><img src="imagenes/loc_b_23.png" alt="The mat">23. The mat</a>
<a href="#b24" style="left:1190px;top:246px"><img src="imagenes/loc_b_24.png" alt="The slab and the rings">24. The slab and the rings</a>
<a href="#b25" style="left:1358px;top:246px"><img src="imagenes/loc_b_25.png" alt="The skull">25. The skull</a>
<a href="#b26" style="left:182px;top:362px"><img src="imagenes/loc_b_26.png" alt="The Popol Vuh">26. The Popol Vuh</a>
<a href="#b27" style="left:686px;top:362px"><img src="imagenes/loc_b_27.png" alt="The Chilan Balam">27. The Chilan Balam</a>
<a href="#b28" style="left:854px;top:362px"><img src="imagenes/loc_b_28.png" alt="The Annals">28. The Annals</a>
<a href="#b29" style="left:1358px;top:362px"><img src="imagenes/loc_b_29.png" alt="The Book of Totonicapan">29. The Book of Totonicapan</a>
<a href="#b30" style="left:518px;top:594px"><img src="imagenes/loc_b_30.png" alt="The wall of Xibalbá">30. The wall of Xibalbá</a>
<a href="#b31" style="left:686px;top:594px"><img src="imagenes/loc_b_31.png" alt="The conduit">31. The conduit</a>
<a href="#b32" style="left:854px;top:594px"><img src="imagenes/loc_b_32.png" alt="The chamber of the sun">32. The chamber of the sun</a>
<a href="#b33" style="left:686px;top:478px"><img src="imagenes/loc_b_33.png" alt="The box room">33. The box room</a>
<a href="#b34" style="left:350px;top:594px"><img src="imagenes/loc_b_34.png" alt="The way into Xibalbá">34. The way into Xibalbá</a>
<a href="#b35" style="left:350px;top:710px"><img src="imagenes/loc_b_35.png" alt="The cavern, by the lake">35. The cavern, by the lake</a>
<a href="#b36" style="left:350px;top:826px"><img src="imagenes/loc_b_36.png" alt="The central cavern">36. The central cavern</a>
<a href="#b37" style="left:350px;top:942px"><img src="imagenes/loc_b_37.png" alt="The southern cavern">37. The southern cavern</a>
<a href="#b38" style="left:182px;top:478px"><img src="imagenes/loc_b_38.png" alt="Tezcatlipoca&#x27;s corner">38. Tezcatlipoca&#x27;s corner</a>
<a href="#b39" style="left:182px;top:594px"><img src="imagenes/loc_b_39.png" alt="The east-west cavern">39. The east-west cavern</a>
<a href="#b40" style="left:182px;top:710px"><img src="imagenes/loc_b_40.png" alt="The lake ledge">40. The lake ledge</a>
<a href="#b41" style="left:182px;top:826px"><img src="imagenes/loc_b_41.png" alt="The ramp">41. The ramp</a>
<a href="#b42" style="left:182px;top:942px"><img src="imagenes/loc_b_42.png" alt="The slope">42. The slope</a>
<a href="#b43" style="left:14px;top:594px"><img src="imagenes/loc_b_43.png" alt="The end of the cavern">43. The end of the cavern</a>
<a href="#b44" style="left:14px;top:710px"><img src="imagenes/loc_b_44.png" alt="The end of the ledge">44. The end of the ledge</a>
<a href="#b45" style="left:14px;top:826px"><img src="imagenes/loc_b_45.png" alt="The waterfall">45. The waterfall</a>
<a href="#b46" style="left:14px;top:942px"><img src="imagenes/loc_b_46.png" alt="The ice chamber">46. The ice chamber</a>
<a href="#b47" style="left:518px;top:710px"><img src="imagenes/loc_b_47.png" alt="The side tunnel">47. The side tunnel</a>
<a href="#b48" style="left:518px;top:826px"><img src="imagenes/loc_b_48.png" alt="Yum Kcimil&#x27;s cave">48. Yum Kcimil&#x27;s cave</a>
<a href="#b49" style="left:1022px;top:826px"><img src="imagenes/loc_b_49.png" alt="The desert, west">49. The desert, west</a>
<a href="#b50" style="left:1190px;top:826px"><img src="imagenes/loc_b_50.png" alt="The desert, centre">50. The desert, centre</a>
<a href="#b51" style="left:1358px;top:826px"><img src="imagenes/loc_b_51.png" alt="The desert, east">51. The desert, east</a>
<a href="#b52" style="left:1358px;top:1290px"><img src="imagenes/loc_b_52.png" alt="Near the smoke">52. Near the smoke</a>
<a href="#b53" style="left:1358px;top:1058px"><img src="imagenes/loc_b_53.png" alt="Arid region, east">53. Arid region, east</a>
<a href="#b54" style="left:1358px;top:942px"><img src="imagenes/loc_b_54.png" alt="Arid region, north">54. Arid region, north</a>
<a href="#b55" style="left:1190px;top:1058px"><img src="imagenes/loc_b_55.png" alt="Arid region, west">55. Arid region, west</a>
<a href="#b56" style="left:1022px;top:1174px"><img src="imagenes/loc_b_56.png" alt="The great rock">56. The great rock</a>
<a href="#b57" style="left:1358px;top:1174px"><img src="imagenes/loc_b_57.png" alt="The oasis">57. The oasis</a>
<a href="#b58" style="left:1526px;top:1290px"><img src="imagenes/loc_b_58.png" alt="The Giants&#x27; causeway">58. The Giants&#x27; causeway</a>
<a href="#b59" style="left:1526px;top:1406px"><img src="imagenes/loc_b_59.png" alt="The middle of the causeway">59. The middle of the causeway</a>
<a href="#b60" style="left:1526px;top:1522px"><img src="imagenes/loc_b_60.png" alt="The southern end">60. The southern end</a>
<a href="#b61" style="left:1358px;top:1522px"><img src="imagenes/loc_b_61.png" alt="Sipac&#x27;s lair">61. Sipac&#x27;s lair</a>
<a href="#b62" style="left:1694px;top:1522px"><img src="imagenes/loc_b_62.png" alt="The singing rocks">62. The singing rocks</a>
<a href="#b63" style="left:1190px;top:1290px"><img src="imagenes/loc_b_63.png" alt="The Smoking Place">63. The Smoking Place</a>
<a href="#b64" style="left:1526px;top:1638px"><img src="imagenes/loc_b_64.png" alt="The side of the volcano">64. The side of the volcano</a>
<a href="#b65" style="left:1190px;top:1406px"><img src="imagenes/loc_b_65.png" alt="The granite wall">65. The granite wall</a>
<a href="#b66" style="left:1022px;top:1522px"><img src="imagenes/loc_b_66.png" alt="The pass">66. The pass</a>
<a href="#b67" style="left:854px;top:1638px"><img src="imagenes/loc_b_67.png" alt="The valley">67. The valley</a>
<a href="#b68" style="left:1022px;top:1638px"><img src="imagenes/loc_b_68.png" alt="The Tree of Life">68. The Tree of Life</a>
<a href="#b69" style="left:686px;top:1638px"><img src="imagenes/loc_b_69.png" alt="The leafy path">69. The leafy path</a>
<a href="#b70" style="left:518px;top:1638px"><img src="imagenes/loc_b_70.png" alt="The barren path">70. The barren path</a>
<a href="#b71" style="left:518px;top:1522px"><img src="imagenes/loc_b_71.png" alt="The Place of Oblivion">71. The Place of Oblivion</a>
<a href="#b72" style="left:518px;top:1406px"><img src="imagenes/loc_b_72.png" alt="The top of the hill">72. The top of the hill</a>
<a href="#b73" style="left:518px;top:1290px"><img src="imagenes/loc_b_73.png" alt="The palace door">73. The palace door</a>
<a href="#b74" style="left:518px;top:1174px"><img src="imagenes/loc_b_74.png" alt="Kukulkán">74. Kukulkán</a>
</div></div>
<p><button id="todas-b" hidden data-una="See a single screen" data-todas="See all the screens">See all the screens</button></p>
<div id="sitios-b">
<div class="sitio" id="b10"><p><strong>10. The urn chamber</strong></p>
<p><img src="imagenes/loc_b_10.png" alt="The urn chamber"></p>
<p>Estrecha cámara comunicada al Este y con un pasadizo en el suelo. Ves una urna en un rincón y a un metro sobre ella un soporte.</p>
<p class="trad">A narrow chamber connected to the east and with a passage in the floor. You see an urn in a corner and, a metre above it, a stand.</p>
<p>Here you find: a stand, an urn, a saucepan (on the stand).</p>
<p class="salidas"><a href="#b11">East: The log</a><br><a href="#b14">Down: The red-hot floor</a></p>
</div>
<div class="sitio" id="b11"><p><strong>11. The log</strong></p>
<p><img src="imagenes/loc_b_11.png" alt="The log"></p>
<p>Cámara comunicada por sus paredes Este y Oeste y con un pasadizo descendente.</p>
<p class="trad">A chamber with openings in its east and west walls and a passage going down.</p>
<p>Here you find: a log.</p>
<p><em>The second part starts here, in the dark.</em></p>
<p class="salidas"><a href="#b10">West: The urn chamber</a><br><a href="#b15">Down: The four niches</a><br><a href="#b12">East: The mushrooms</a></p>
</div>
<div class="sitio" id="b12"><p><strong>12. The mushrooms</strong></p>
<p><img src="imagenes/loc_b_12.png" alt="The mushrooms"></p>
<p>En este lugar hay un pasillo que baja y una salida al Oeste. Las paredes están cubiertas de hongos.</p>
<p class="trad">In this place there is a corridor going down and an exit to the west. The walls are covered with mushrooms.</p>
<p>Here you find: a sphere, a mushroom (on the wall).</p>
<p class="salidas"><a href="#b11">West: The log</a><br><a href="#b16">Down: The mahogany door</a></p>
</div>
<div class="sitio" id="b13"><p><strong>13. The water channel</strong></p>
<p><img src="imagenes/loc_b_13.png" alt="The water channel"></p>
<p>Estrecha cámara de la que puedes salir al Sur o por un pasadizo que sigue bajando. En una pared ves un canalón por el que se distribuye agua a otras salas.</p>
<p class="trad">A narrow chamber which you can leave to the south or by a passage that goes on down. On one wall you see a channel that carries water to other rooms.</p>
<p>Here you find: a staff of office.</p>
<p class="salidas"><a href="#b14">South: The red-hot floor</a> <em>(having eaten a mushroom less than eight turns before)</em><br><a href="#b19">Down: The gas chamber</a></p>
</div>
<div class="sitio" id="b14"><p><strong>14. The red-hot floor</strong></p>
<p><img src="imagenes/loc_b_14.png" alt="The red-hot floor"></p>
<p>Esta sala se encuentra en medio de la escalera, que puedes usar para subir o bajar. Al Norte hay otra salida, y el suelo, por acción de algún volcán, está incandescente.</p>
<p class="trad">This room is halfway along the stairway, which you can use to go up or down. To the north there is another exit, and the floor, through the action of some volcano, is red-hot.</p>
<p class="salidas"><a href="#b13">North: The water channel</a> <em>(having eaten a mushroom less than eight turns before)</em><br><a href="#b10">Up: The urn chamber</a><br><a href="#b20">Down: The engravings</a></p>
</div>
<div class="sitio" id="b15"><p><strong>15. The four niches</strong></p>
<p><img src="imagenes/loc_b_15.png" alt="The four niches"></p>
<p>De esta estancia sólo puedes salir por el pasadizo ascendente. En una pared ves cuatro nichos.</p>
<p class="trad">You can only leave this room by the passage going up. On one wall you see four niches.</p>
<p>Here you find: a shelf.</p>
<p class="salidas"><a href="#b11">Up: The log</a><br><a href="#b30">Down: The wall of Xibalbá</a> <em>(with the four books on the shelf)</em></p>
</div>
<div class="sitio" id="b16"><p><strong>16. The mahogany door</strong></p>
<p><img src="imagenes/loc_b_16.png" alt="The mahogany door"></p>
<p>Desde esta amplia cámara puedes subir o bajar por la escalera que la cruza. Hacia el Sur hay un pasillo, bloqueado por una sólida puerta.</p>
<p class="trad">From this large chamber you can go up or down the stairway that crosses it. To the south there is a corridor, blocked by a solid door.</p>
<p>Here you find: a key (on the other side of the door).</p>
<p class="salidas"><a href="#b17">South: Behind the door</a> <em>(with the door open)</em><br><a href="#b17">In: Behind the door</a> <em>(with the door open)</em><br><a href="#b12">Up: The mushrooms</a><br><a href="#b23">Down: The mat</a></p>
</div>
<div class="sitio" id="b17"><p><strong>17. Behind the door</strong></p>
<p><img src="imagenes/loc_b_17.png" alt="Behind the door"></p>
<p>Cámara estrecha comunicada hacia el Norte y desde cuyo suelo baja un pasillo escalonado.</p>
<p class="trad">A narrow chamber connected to the north, from whose floor a stepped corridor goes down.</p>
<p>Here you find: a vessel.</p>
<p class="salidas"><a href="#b16">North: The mahogany door</a><br><a href="#b16">Out: The mahogany door</a><br><a href="#b24">Down: The slab and the rings</a></p>
</div>
<div class="sitio" id="b18"><p><strong>18. The mallet</strong></p>
<p><img src="imagenes/loc_b_18.png" alt="The mallet"></p>
<p>Cámara comunicada al Este y hacia abajo por un pasadizo.</p>
<p class="trad">A chamber connected to the east and, by a passage, downwards.</p>
<p>Here you find: a mallet.</p>
<p class="salidas"><a href="#b19">East: The gas chamber</a><br><a href="#b26">Down: The Popol Vuh</a></p>
</div>
<div class="sitio" id="b19"><p><strong>19. The gas chamber</strong></p>
<p><img src="imagenes/loc_b_19.png" alt="The gas chamber"></p>
<p>De esta sala puedes subir por el habitual pasadizo o salir al Oeste.</p>
<p class="trad">From this room you can go up by the usual passage or leave to the west.</p>
<p class="salidas"><a href="#b18">West: The mallet</a> <em>(after plugging the hole in the channel; otherwise the gas kills)</em><br><a href="#b13">Up: The water channel</a></p>
</div>
<div class="sitio" id="b20"><p><strong>20. The engravings</strong></p>
<p><img src="imagenes/loc_b_20.png" alt="The engravings"></p>
<p>Ves salidas arriba por un pasadizo escalonado y el Este por un pasaje. Alrededor del pasadizo ves grabados de Tezcatlipoca.</p>
<p class="trad">You see ways out upwards by a stepped passage and to the east by a corridor. Around the passage you see engravings of Tezcatlipoca.</p>
<p>Here you find: a club.</p>
<p class="salidas"><a href="#b21">East: The obsidian chamber</a> <em>(with the sphere covered)</em><br><a href="#b14">Up: The red-hot floor</a></p>
</div>
<div class="sitio" id="b21"><p><strong>21. The obsidian chamber</strong></p>
<p><img src="imagenes/loc_b_21.png" alt="The obsidian chamber"></p>
<p>Esta estancia, dedicada a Tezcatlipoca, tiene las paredes formadas de pulida obsidiana. Un pasadizo escalonado conduce hacia abajo.</p>
<p class="trad">This room, dedicated to Tezcatlipoca, has walls made of polished obsidian. A stepped passage leads down.</p>
<p class="salidas"><a href="#b20">West: The engravings</a><br><a href="#b27">Down: The Chilan Balam</a></p>
</div>
<div class="sitio" id="b22"><p><strong>22. The trap of the walls</strong></p>
<p><img src="imagenes/loc_b_22.png" alt="The trap of the walls"></p>
<p>Al igual que otras cámaras, esta tiene salida al Este y abajo, por un pasadizo escalonado.</p>
<p class="trad">Like other chambers, this one has an exit to the east and another downwards, by a stepped passage.</p>
<p class="salidas"><a href="#b23">East: The mat</a><br><a href="#b28">Down: The Annals</a> <em>(with the log inside, or before the walls close)</em></p>
</div>
<div class="sitio" id="b23"><p><strong>23. The mat</strong></p>
<p><img src="imagenes/loc_b_23.png" alt="The mat"></p>
<p>Estancia que puedes abandonar al Oeste o por arriba, a través de un pasadizo.</p>
<p class="trad">A room you can leave to the west or upwards, through a passage.</p>
<p>Here you find: a mat.</p>
<p class="salidas"><a href="#b22">West: The trap of the walls</a><br><a href="#b16">Up: The mahogany door</a></p>
</div>
<div class="sitio" id="b24"><p><strong>24. The slab and the rings</strong></p>
<p><img src="imagenes/loc_b_24.png" alt="The slab and the rings"></p>
<p>Una nueva sala, pero con la particularidad de tener una losa que sobresale del suelo entre dos argollas.</p>
<p class="trad">One more room, but with the peculiarity of having a slab that sticks out of the floor between two rings.</p>
<p class="salidas"><a href="#b25">East: The skull</a> <em>(with the club through the rings)</em><br><a href="#b17">Up: Behind the door</a></p>
</div>
<div class="sitio" id="b25"><p><strong>25. The skull</strong></p>
<p><img src="imagenes/loc_b_25.png" alt="The skull"></p>
<p>Esta estrecha cámara está comunicada al Oeste y hacia abajo.</p>
<p class="trad">This narrow chamber is connected to the west and downwards.</p>
<p>Here you find: a skull.</p>
<p class="salidas"><a href="#b24">West: The slab and the rings</a><br><a href="#b29">Down: The Book of Totonicapan</a></p>
</div>
<div class="sitio" id="b26"><p><strong>26. The Popol Vuh</strong></p>
<p><img src="imagenes/loc_b_26.png" alt="The Popol Vuh"></p>
<p>Estrechísima cámara, casi un cubículo, cuya única salida es hacia arriba por una escalerilla tallada en la roca.</p>
<p class="trad">A very narrow chamber, almost a cubicle, whose only way out is up a little stairway carved in the rock.</p>
<p>Here you find: a copy of the Popol Vuh.</p>
<p class="salidas"><a href="#b18">Up: The mallet</a></p>
</div>
<div class="sitio" id="b27"><p><strong>27. The Chilan Balam</strong></p>
<p><img src="imagenes/loc_b_27.png" alt="The Chilan Balam"></p>
<p>Estrechísima cámara, casi un cubículo, cuya única salida es hacia arriba por una escalerilla tallada en la roca.</p>
<p class="trad">A very narrow chamber, almost a cubicle, whose only way out is up a little stairway carved in the rock.</p>
<p>Here you find: a copy of the Chilan Balam.</p>
<p class="salidas"><a href="#b21">Up: The obsidian chamber</a> <em>(with the sphere covered)</em></p>
</div>
<div class="sitio" id="b28"><p><strong>28. The Annals</strong></p>
<p><img src="imagenes/loc_b_28.png" alt="The Annals"></p>
<p>Estrechísima cámara, casi un cubículo, cuya única salida es hacia arriba por una escalerilla tallada en la roca.</p>
<p class="trad">A very narrow chamber, almost a cubicle, whose only way out is up a little stairway carved in the rock.</p>
<p>Here you find: a copy of the Annals of the Cakchiquels.</p>
<p class="salidas"><a href="#b22">Up: The trap of the walls</a> <em>(with the log in the room of the walls)</em></p>
</div>
<div class="sitio" id="b29"><p><strong>29. The Book of Totonicapan</strong></p>
<p><img src="imagenes/loc_b_29.png" alt="The Book of Totonicapan"></p>
<p>Estrechísima cámara, casi un cubículo, cuya única salida es hacia arriba por una escalerilla tallada en la roca.</p>
<p class="trad">A very narrow chamber, almost a cubicle, whose only way out is up a little stairway carved in the rock.</p>
<p>Here you find: a copy of the Book of the Lords of Totonicapan.</p>
<p class="salidas"><a href="#b25">Up: The skull</a></p>
</div>
<div class="sitio" id="b30"><p><strong>30. The wall of Xibalbá</strong></p>
<p><img src="imagenes/loc_b_30.png" alt="The wall of Xibalbá"></p>
<p>Gran sala con salidas hacia arriba y al Este. Un muro de reciente construcción bloquea la salida Oeste.</p>
<p class="trad">A large room with ways out upwards and to the east. A recently built wall blocks the west exit.</p>
<p class="salidas"><a href="#b31">East: The conduit</a><br><a href="#b34">West: The way into Xibalbá</a> <em>(once the stone sun rolls and breaks the wall)</em><br><a href="#b15">Up: The four niches</a></p>
</div>
<div class="sitio" id="b31"><p><strong>31. The conduit</strong></p>
<p><img src="imagenes/loc_b_31.png" alt="The conduit"></p>
<p>Conducto inclinado. La parte alta queda al Este y la baja al Oeste. Hay una derivación al Norte.</p>
<p class="trad">A sloping conduit. The high end is to the east and the low one to the west. There is a branch to the north.</p>
<p class="salidas"><a href="#b32">East: The chamber of the sun</a><br><a href="#b30">West: The wall of Xibalbá</a><br><a href="#b33">North: The box room</a></p>
</div>
<div class="sitio" id="b32"><p><strong>32. The chamber of the sun</strong></p>
<p><img src="imagenes/loc_b_32.png" alt="The chamber of the sun"></p>
<p>Esta cámara tiene las paredes decoradas con el recorrido solar.</p>
<p class="trad">The walls of this chamber are decorated with the path of the sun.</p>
<p class="salidas"><a href="#b31">West: The conduit</a></p>
</div>
<div class="sitio" id="b33"><p><strong>33. The box room</strong></p>
<p><img src="imagenes/loc_b_33.png" alt="The box room"></p>
<p>Estás en una pequeñísima habitación, quizá un trastero..</p>
<p class="trad">You are in a tiny room, perhaps a box room.</p>
<p class="salidas"><a href="#b31">South: The conduit</a></p>
</div>
<div class="sitio" id="b34"><p><strong>34. The way into Xibalbá</strong></p>
<p><img src="imagenes/loc_b_34.png" alt="The way into Xibalbá"></p>
<p>Gran caverna que se extiende al Oeste, hacia el Sur baja una rampa rocosa.</p>
<p class="trad">A great cavern that stretches to the west; to the south a rocky ramp goes down.</p>
<p class="salidas"><a href="#b39">West: The east-west cavern</a><br><a href="#b35">South: The cavern, by the lake</a></p>
</div>
<div class="sitio" id="b35"><p><strong>35. The cavern, by the lake</strong></p>
<p><img src="imagenes/loc_b_35.png" alt="The cavern, by the lake"></p>
<p>Gran caverna que se extiende al Sur. Una rampa sube hacia el Norte, al Oeste ves un lago interior y al Este una tenebrosa entrada.</p>
<p class="trad">A great cavern that stretches to the south. A ramp goes up to the north, to the west you see an underground lake and to the east a gloomy entrance.</p>
<p class="salidas"><a href="#b47">East: The side tunnel</a><br><a href="#b40">West: The lake ledge</a><br><a href="#b40">Down: The lake ledge</a><br><a href="#b34">North: The way into Xibalbá</a><br><a href="#b36">South: The central cavern</a></p>
</div>
<div class="sitio" id="b36"><p><strong>36. The central cavern</strong></p>
<p><img src="imagenes/loc_b_36.png" alt="The central cavern"></p>
<p>Gran caverna que se extiende de Norte a Sur y baja en pendiente al Oeste.</p>
<p class="trad">A great cavern that stretches from north to south and slopes down to the west.</p>
<p class="salidas"><a href="#b35">North: The cavern, by the lake</a><br><a href="#b37">South: The southern cavern</a><br><a href="#b41">West: The ramp</a><br><a href="#b41">Down: The ramp</a></p>
</div>
<div class="sitio" id="b37"><p><strong>37. The southern cavern</strong></p>
<p><img src="imagenes/loc_b_37.png" alt="The southern cavern"></p>
<p>Gran caverna que se extiende al Norte y baja por una cuesta hacia el Oeste.</p>
<p class="trad">A great cavern that stretches to the north and slopes down to the west.</p>
<p class="salidas"><a href="#b36">North: The central cavern</a><br><a href="#b42">West: The slope</a><br><a href="#b42">Down: The slope</a></p>
</div>
<div class="sitio" id="b38"><p><strong>38. Tezcatlipoca&#x27;s corner</strong></p>
<p><img src="imagenes/loc_b_38.png" alt="Tezcatlipoca&#x27;s corner"></p>
<p>Oscuro rincón de la caverna con una estrecha rampa de subida al Sur.</p>
<p class="trad">A dark corner of the cavern with a narrow ramp going up to the south.</p>
<p><em>Tezcatlipoca waits here.</em></p>
<p class="salidas"><a href="#b39">South: The east-west cavern</a><br><a href="#b39">Up: The east-west cavern</a></p>
</div>
<div class="sitio" id="b39"><p><strong>39. The east-west cavern</strong></p>
<p><img src="imagenes/loc_b_39.png" alt="The east-west cavern"></p>
<p>Gran caverna que se extiende de Este a Oeste. Al Norte un repecho baja a una zona más oscura. Al Sur, un peligroso desnivel cae hacia una laguna interior.</p>
<p class="trad">A great cavern that stretches from east to west. To the north a slope goes down to a darker area. To the south, a dangerous drop falls to an underground lagoon.</p>
<p class="salidas"><a href="#b34">East: The way into Xibalbá</a><br><a href="#b43">West: The end of the cavern</a><br><a href="#b38">North: Tezcatlipoca&#x27;s corner</a><br><a href="#b38">Down: Tezcatlipoca&#x27;s corner</a></p>
</div>
<div class="sitio" id="b40"><p><strong>40. The lake ledge</strong></p>
<p><img src="imagenes/loc_b_40.png" alt="The lake ledge"></p>
<p>Esta gran cámara esta ocupada por un gélido lago nutrido de un manantial interior y que se prolonga hacia el Oeste. Estás en una cornisa que va de Este a Oeste con el lago al Norte y un peligroso cortado al Sur.</p>
<p class="trad">This great chamber is taken up by an icy lake fed by an underground spring, which goes on to the west. You are on a ledge running east to west, with the lake to the north and a dangerous precipice to the south.</p>
<p class="salidas"><a href="#b35">East: The cavern, by the lake</a><br><a href="#b35">Up: The cavern, by the lake</a><br><a href="#b44">West: The end of the ledge</a></p>
</div>
<div class="sitio" id="b41"><p><strong>41. The ramp</strong></p>
<p><img src="imagenes/loc_b_41.png" alt="The ramp"></p>
<p>Esta parte de la caverna continúa hacia el Oeste y tiene una rampa ascendente al Este.</p>
<p class="trad">This part of the cavern goes on to the west and has a ramp going up to the east.</p>
<p class="salidas"><a href="#b45">West: The waterfall</a><br><a href="#b36">East: The central cavern</a><br><a href="#b36">Up: The central cavern</a></p>
</div>
<div class="sitio" id="b42"><p><strong>42. The slope</strong></p>
<p><img src="imagenes/loc_b_42.png" alt="The slope"></p>
<p>Parte de la caverna muy inclinada, con una subida al Este y un fuerte declive al Noroeste.</p>
<p class="trad">A very steep part of the cavern, going up to the east and sharply down to the north-west.</p>
<p class="salidas"><a href="#b46">North-west: The ice chamber</a><br><a href="#b46">Down: The ice chamber</a><br><a href="#b37">East: The southern cavern</a><br><a href="#b37">Up: The southern cavern</a></p>
</div>
<div class="sitio" id="b43"><p><strong>43. The end of the cavern</strong></p>
<p><img src="imagenes/loc_b_43.png" alt="The end of the cavern"></p>
<p>Has llegado al final de la gran caverna Este-Oeste.</p>
<p class="trad">You have reached the end of the great east-west cavern.</p>
<p class="salidas"><a href="#b39">East: The east-west cavern</a></p>
</div>
<div class="sitio" id="b44"><p><strong>44. The end of the ledge</strong></p>
<p><img src="imagenes/loc_b_44.png" alt="The end of the ledge"></p>
<p>La cornisa solo alcanza hasta la mitad de esta cámara, donde la pared Oeste bloquea el gélido lago, que al Sur crea una cascada. Al otro lado del lago, en lo alto del cortado Norte, ves la enorme masa del sol de piedra.</p>
<p class="trad">The ledge only reaches halfway along this chamber, where the west wall holds back the icy lake, which makes a waterfall to the south. On the far side of the lake, high up on the north precipice, you see the huge mass of the stone sun.</p>
<p class="salidas"><a href="#b40">East: The lake ledge</a></p>
</div>
<div class="sitio" id="b45"><p><strong>45. The waterfall</strong></p>
<p><img src="imagenes/loc_b_45.png" alt="The waterfall"></p>
<p>El lago se derrama por la pared Norte, formando una cascada interior, cuyas heladas aguas se filtran hacia zonas inferiores.</p>
<p class="trad">The lake spills over the north wall, forming an underground waterfall whose icy waters seep down to lower areas.</p>
<p class="salidas"><a href="#b41">East: The ramp</a><br><a href="#b50">North: The desert, centre</a> <em>(once the sun plugs the waterfall)</em></p>
</div>
<div class="sitio" id="b46"><p><strong>46. The ice chamber</strong></p>
<p><img src="imagenes/loc_b_46.png" alt="The ice chamber"></p>
<p>El agua chorrea por todas las paredes.</p>
<p class="trad">Water runs down all the walls.</p>
<p>Here you find: a mirror (when Tezcatlipoca sees himself in the ice).</p>
<p class="salidas"><a href="#b42">South-east: The slope</a><br><a href="#b42">Up: The slope</a></p>
</div>
<div class="sitio" id="b47"><p><strong>47. The side tunnel</strong></p>
<p><img src="imagenes/loc_b_47.png" alt="The side tunnel"></p>
<p>Oscuro túnel lateral que comunica con la caverna principal por el Oeste y baja hacia el Sur.</p>
<p class="trad">A dark side tunnel that joins the main cavern to the west and goes down to the south.</p>
<p class="salidas"><a href="#b35">West: The cavern, by the lake</a><br><a href="#b48">South: Yum Kcimil&#x27;s cave</a><br><a href="#b48">Down: Yum Kcimil&#x27;s cave</a></p>
</div>
<div class="sitio" id="b48"><p><strong>48. Yum Kcimil&#x27;s cave</strong></p>
<p><img src="imagenes/loc_b_48.png" alt="Yum Kcimil&#x27;s cave"></p>
<p>En esta cueva terminal el ambiente está helado y la tristeza es infinita.</p>
<p class="trad">In this last cave the air is frozen and the sadness is endless.</p>
<p><em>Yum Kcimil waits here: stay four turns with him and you freeze.</em></p>
<p class="salidas"><a href="#b47">North: The side tunnel</a><br><a href="#b47">Up: The side tunnel</a></p>
</div>
<div class="sitio" id="b49"><p><strong>49. The desert, west</strong></p>
<p><img src="imagenes/loc_b_49.png" alt="The desert, west"></p>
<p>En este tórrido purgatorio de arena y sol es en el único lugar donde puedes encontrar cactus de tan extraña especie.</p>
<p class="trad">In this scorching purgatory of sand and sun is the only place where you can find cacti of such a strange species.</p>
<p>Here you find: a handful of cactus spines (from the cacti).</p>
<p class="salidas"><a href="#b50">South: The desert, centre</a><br><a href="#b50">East: The desert, centre</a><br><a href="#b51">West: The desert, east</a></p>
</div>
<div class="sitio" id="b50"><p><strong>50. The desert, centre</strong></p>
<p><img src="imagenes/loc_b_50.png" alt="The desert, centre"></p>
<p>En este tórrido purgatorio de arena y sol es en el único lugar donde puedes encontrar cactus de tan extraña especie.</p>
<p class="trad">In this scorching purgatory of sand and sun is the only place where you can find cacti of such a strange species.</p>
<p>Here you find: a handful of cactus spines (from the cacti).</p>
<p class="salidas"><a href="#b49">South: The desert, west</a><br><a href="#b51">East: The desert, east</a><br><a href="#b49">West: The desert, west</a></p>
</div>
<div class="sitio" id="b51"><p><strong>51. The desert, east</strong></p>
<p><img src="imagenes/loc_b_51.png" alt="The desert, east"></p>
<p>En este tórrido purgatorio de arena y sol es en el único lugar donde puedes encontrar cactus de tan extraña especie.</p>
<p class="trad">In this scorching purgatory of sand and sun is the only place where you can find cacti of such a strange species.</p>
<p>Here you find: a handful of cactus spines (from the cacti).</p>
<p class="salidas"><a href="#b54">South: Arid region, north</a><br><a href="#b49">East: The desert, west</a><br><a href="#b50">West: The desert, centre</a></p>
</div>
<div class="sitio" id="b52"><p><strong>52. Near the smoke</strong></p>
<p><img src="imagenes/loc_b_52.png" alt="Near the smoke"></p>
<p>Otra vez el desierto. Hacia el Oeste se ve una columna de humo.</p>
<p class="trad">The desert again. To the west you can see a column of smoke.</p>
<p class="salidas"><a href="#b57">North: The oasis</a><br><a href="#b58">East: The Giants&#x27; causeway</a><br><a href="#b63">West: The Smoking Place</a> <em>(wearing the mask)</em></p>
</div>
<div class="sitio" id="b53"><p><strong>53. Arid region, east</strong></p>
<p><img src="imagenes/loc_b_53.png" alt="Arid region, east"></p>
<p>Desde esta región árida y desolada, sólo las formaciones rocosas te contemplan.</p>
<p class="trad">From this arid and desolate region, only the rock formations gaze at you.</p>
<p class="salidas"><a href="#b57">South: The oasis</a><br><a href="#b54">East: Arid region, north</a><br><a href="#b55">West: Arid region, west</a></p>
</div>
<div class="sitio" id="b54"><p><strong>54. Arid region, north</strong></p>
<p><img src="imagenes/loc_b_54.png" alt="Arid region, north"></p>
<p>Desde esta región árida y desolada, sólo las formaciones rocosas te contemplan.</p>
<p class="trad">From this arid and desolate region, only the rock formations gaze at you.</p>
<p class="salidas"><a href="#b51">North: The desert, east</a><br><a href="#b55">South: Arid region, west</a><br><a href="#b55">East: Arid region, west</a></p>
</div>
<div class="sitio" id="b55"><p><strong>55. Arid region, west</strong></p>
<p><img src="imagenes/loc_b_55.png" alt="Arid region, west"></p>
<p>Desde esta región árida y desolada, sólo las formaciones rocosas te contemplan. Hacia el Suroeste hay una enorme roca.</p>
<p class="trad">From this arid and desolate region, only the rock formations gaze at you. To the south-west there is a huge rock.</p>
<p class="salidas"><a href="#b54">South: Arid region, north</a><br><a href="#b53">East: Arid region, east</a><br><a href="#b54">West: Arid region, north</a><br><a href="#b56">South-west: The great rock</a></p>
</div>
<div class="sitio" id="b56"><p><strong>56. The great rock</strong></p>
<p><img src="imagenes/loc_b_56.png" alt="The great rock"></p>
<p>Al amparo de la roca se han formado numerosas rosas del desierto.</p>
<p class="trad">In the shelter of the rock many desert roses have formed.</p>
<p>Here you find: a desert rose (by the rock).</p>
<p class="salidas"><a href="#b55">North-east: Arid region, west</a></p>
</div>
<div class="sitio" id="b57"><p><strong>57. The oasis</strong></p>
<p><img src="imagenes/loc_b_57.png" alt="The oasis"></p>
<p>Las datileras y la verde hierba son muestras de que en este oasis hay bastante humedad.</p>
<p class="trad">The date palms and the green grass show that there is plenty of moisture in this oasis.</p>
<p>Here you find: a bunch of dates (from the palm trees).</p>
<p class="salidas"><a href="#b53">North: Arid region, east</a><br><a href="#b52">South: Near the smoke</a><br><a href="#b55">East: Arid region, west</a><br><a href="#b54">West: Arid region, north</a></p>
</div>
<div class="sitio" id="b58"><p><strong>58. The Giants&#x27; causeway</strong></p>
<p><img src="imagenes/loc_b_58.png" alt="The Giants&#x27; causeway"></p>
<p>La calzada de los Gigantes está formada por formaciones de basalto amontonadas.</p>
<p class="trad">The Giants&#x27; causeway is made of piled-up basalt formations.</p>
<p class="salidas"><a href="#b52">West: Near the smoke</a><br><a href="#b59">South: The middle of the causeway</a></p>
</div>
<div class="sitio" id="b59"><p><strong>59. The middle of the causeway</strong></p>
<p><img src="imagenes/loc_b_59.png" alt="The middle of the causeway"></p>
<p>Te hallas en el centro de la calzada.</p>
<p class="trad">You are in the middle of the causeway.</p>
<p class="salidas"><a href="#b58">North: The Giants&#x27; causeway</a><br><a href="#b60">South: The southern end</a></p>
</div>
<div class="sitio" id="b60"><p><strong>60. The southern end</strong></p>
<p><img src="imagenes/loc_b_60.png" alt="The southern end"></p>
<p>El extremo sur de la calzada presenta la misma configuración geológica.</p>
<p class="trad">The southern end of the causeway shows the same geological pattern.</p>
<p>Here you find: a basket.</p>
<p><em>The giant Sipac turns up here.</em></p>
<p class="salidas"><a href="#b59">North: The middle of the causeway</a><br><a href="#b64">South: The side of the volcano</a> <em>(once Sipac has eaten the dates with the spines)</em><br><a href="#b62">East: The singing rocks</a> <em>(once Sipac has eaten the dates with the spines)</em><br><a href="#b61">West: Sipac&#x27;s lair</a> <em>(once Sipac has eaten the dates with the spines)</em></p>
</div>
<div class="sitio" id="b61"><p><strong>61. Sipac&#x27;s lair</strong></p>
<p><img src="imagenes/loc_b_61.png" alt="Sipac&#x27;s lair"></p>
<p>Te has metido en la mismísima guarida de Sipac. Apesta a rancio y todo está muy desordenado.</p>
<p class="trad">You have walked right into Sipac&#x27;s lair. It reeks and everything is in a great mess.</p>
<p>Here you find: a sword, a piece of wax, a bottle, a jar of honey.</p>
<p class="salidas"><a href="#b60">East: The southern end</a></p>
</div>
<div class="sitio" id="b62"><p><strong>62. The singing rocks</strong></p>
<p><img src="imagenes/loc_b_62.png" alt="The singing rocks"></p>
<p>En este lugar hay unas extrañísimas formaciones rocosas, algunas en grupos, otras en parejas y alguna que otra solitaria.</p>
<p class="trad">In this place there are some very strange rock formations, some in groups, others in pairs and the odd one on its own.</p>
<p>Here you find: a magic philtre (Zyanya gives it in return for the rose).</p>
<p><em>Without the plugs in your ears, on the second turn you become a rock.</em></p>
<p class="salidas"><a href="#b60">West: The southern end</a></p>
</div>
<div class="sitio" id="b63"><p><strong>63. The Smoking Place</strong></p>
<p><img src="imagenes/loc_b_63.png" alt="The Smoking Place"></p>
<p>Por este Lugar Humeante se escapa de la tierra la furia volcánica en forma de tóxicos gases.</p>
<p class="trad">Through this Smoking Place the fury of the volcano escapes from the earth in the form of toxic gases.</p>
<p><em>Wax melts here.</em></p>
<p class="salidas"><a href="#b52">East: Near the smoke</a><br><a href="#b65">South: The granite wall</a></p>
</div>
<div class="sitio" id="b64"><p><strong>64. The side of the volcano</strong></p>
<p><img src="imagenes/loc_b_64.png" alt="The side of the volcano"></p>
<p>Toda la ladera del volcán Sipác retumba y se estremece con el profundo rugido del gigante.</p>
<p class="trad">The whole side of the Sipac volcano rumbles and shakes with the deep roar of the giant.</p>
<p>Here you find: a mask (Xiutecutli gives it in return for the honey).</p>
<p class="salidas"><a href="#b60">North: The southern end</a></p>
</div>
<div class="sitio" id="b65"><p><strong>65. The granite wall</strong></p>
<p><img src="imagenes/loc_b_65.png" alt="The granite wall"></p>
<p>Una alta muralla granítica se alza ante tí. Negros buitres giran en lo alto.</p>
<p class="trad">A high granite wall rises before you. Black vultures circle high above.</p>
<p class="salidas"><a href="#b63">North: The Smoking Place</a> <em>(wearing the mask)</em><br><a href="#b66">Follow kuill: The pass</a> <em>(EXAMINAR BUITRES makes him come down)</em></p>
</div>
<div class="sitio" id="b66"><p><strong>66. The pass</strong></p>
<p><img src="imagenes/loc_b_66.png" alt="The pass"></p>
<p>Estás en la localidad del paso.</p>
<p class="trad">You are at the pass.</p>
<p class="salidas"><a href="#b65">North-west: The granite wall</a><br><a href="#b67">South-west: The valley</a></p>
</div>
<div class="sitio" id="b67"><p><strong>67. The valley</strong></p>
<p><img src="imagenes/loc_b_67.png" alt="The valley"></p>
<p>Un paradisiaco valle se abre frente a ti.</p>
<p class="trad">A heavenly valley opens before you.</p>
<p class="salidas"><a href="#b66">North-east: The pass</a><br><a href="#b68">East: The Tree of Life</a><br><a href="#b69">West: The leafy path</a></p>
</div>
<div class="sitio" id="b68"><p><strong>68. The Tree of Life</strong></p>
<p><img src="imagenes/loc_b_68.png" alt="The Tree of Life"></p>
<p>La imponente masa vegetal de Kappock, el Arbol de la Vida, domina todo este umbrío rincón.</p>
<p class="trad">The imposing green mass of Kappock, the Tree of Life, dominates all of this shady corner.</p>
<p>Here you find: the kappok fruits (from the tree).</p>
<p class="salidas"><a href="#b67">West: The valley</a></p>
</div>
<div class="sitio" id="b69"><p><strong>69. The leafy path</strong></p>
<p><img src="imagenes/loc_b_69.png" alt="The leafy path"></p>
<p>Recorres un frondoso sendero.</p>
<p class="trad">You walk along a leafy path.</p>
<p class="salidas"><a href="#b67">East: The valley</a><br><a href="#b70">West: The barren path</a></p>
</div>
<div class="sitio" id="b70"><p><strong>70. The barren path</strong></p>
<p><img src="imagenes/loc_b_70.png" alt="The barren path"></p>
<p>Estás en un yermo sendero.</p>
<p class="trad">You are on a barren path.</p>
<p class="salidas"><a href="#b69">East: The leafy path</a><br><a href="#b71">North: The Place of Oblivion</a> <em>(by killing Huitzilopochtli: carry the mirror and the sword)</em></p>
</div>
<div class="sitio" id="b71"><p><strong>71. The Place of Oblivion</strong></p>
<p><img src="imagenes/loc_b_71.png" alt="The Place of Oblivion"></p>
<p>Estás en el Lugar del Olvido, donde vagan los &quot;muertos en muerte&quot;.</p>
<p class="trad">You are in the Place of Oblivion, where the &quot;dead in death&quot; wander.</p>
<p class="salidas"><a href="#b72">North: The top of the hill</a> <em>(by giving the dead the kappok fruit)</em><br><a href="#b70">South: The barren path</a></p>
</div>
<div class="sitio" id="b72"><p><strong>72. The top of the hill</strong></p>
<p><img src="imagenes/loc_b_72.png" alt="The top of the hill"></p>
<p>Estás en lo alto de una pequeña loma desde la cual desciende una rampa hasta la puerta del palacio de Kukulkán.</p>
<p class="trad">You are at the top of a small hill from which a ramp goes down to the door of Kukulkán&#x27;s palace.</p>
<p class="salidas"><a href="#b73">North: The palace door</a><br><a href="#b73">Down: The palace door</a><br><a href="#b71">South: The Place of Oblivion</a></p>
</div>
<div class="sitio" id="b73"><p><strong>73. The palace door</strong></p>
<p><img src="imagenes/loc_b_73.png" alt="The palace door"></p>
<p>Estás al final de la rampa, ante la puerta del palacio.</p>
<p class="trad">You are at the foot of the ramp, before the door of the palace.</p>
<p class="salidas"><a href="#b74">North: Kukulkán</a> <em>(once the sphere smashes the door)</em><br><a href="#b74">In: Kukulkán</a> <em>(once the sphere smashes the door)</em><br><a href="#b72">South: The top of the hill</a><br><a href="#b72">Up: The top of the hill</a></p>
</div>
<div class="sitio" id="b74"><p><strong>74. Kukulkán</strong></p>
<p><img src="imagenes/loc_b_74.png" alt="Kukulkán"></p>
<p>Te encuentras frente al más poderoso dios maya. Tu anhelo de encontrar su tumba se ve más que cumplido al encontrarlo VIVO. Terrible en su magnificencia, pero bondadoso, Kukulkán-Quetzacoatl, con su sonrisa agradece tu valor a lo largo de todo tu camino hasta él y te hace un obsequio. El dios te ofrece un objeto, una pequeña petaca. &quot;Mortal, este objeto contiene todos los males y desdichas que te esperan en tu larga vida.&quot; Con una divina sonrisa, el dios desaparece. Abres la petaca con manos temblorosas para examinar su contenido...</p>
<p class="trad">You stand before the most powerful Mayan god. Your longing to find his tomb is more than fulfilled when you find him ALIVE. Terrible in his splendour, but kind, Kukulkán-Quetzacoatl thanks you with his smile for your courage all along your way to him, and gives you a present. The god offers you an object, a small pouch. &quot;Mortal, this object holds all the ills and misfortunes that await you in your long life.&quot; With a divine smile, the god vanishes. You open the pouch with trembling hands to look at what is inside...</p>
<p><em>The game ends here.</em></p>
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

## The two gods

In Xibalbá, Tezcatlipoca absorbs Yum Kcimil and then sees himself in the ice. From then on he does everything you do, and he is the one who can push the stone sun.

![the two gods](imagenes/los_dos_dioses.gif)
