# Las caras

Cuando alguien habla, el juego abre una ventana con su cara. La pone el guion de la sala con la orden `codigo 0x021B N`
(motor 0x021B: A = el argumento y salta a partida 0x8021 = 0x9C2A `cuadro_sala`, que pone el cuadro N de la lista
de la sala, el puntero en +0x10 del fichero de sala; N = 0 lo quita). Cada cuadro son piezas (destino, tama&ntilde;o,
origen y p&aacute;gina, 7 bytes): la cara se monta en la p&aacute;gina 2 o 3 de la VRAM y una tarea de la
interrupci&oacute;n la abre en la pantalla l&iacute;nea a l&iacute;nea (motor 0x28EE); las otras piezas son los ojos y
la boca, que se cambian mientras sale el texto (partida 0x8024).

Estas caras las **pinta el propio juego** (`tools/caras_web.py`): el juego corriendo en `tools/sds_run.py` se lleva al
&aacute;rea (como una salida de sala), se llama a 0x8021 con cada N que usan los guiones y se recorta la cara de donde
la monta, en la VRAM. Si el dibujo no lo trae la lista del &aacute;rea, se carga el de la lista de parte o del grupo
del guion que lo escribe en ese sitio, y entre varios, el que trae su paleta en el gr&aacute;fico (los de caras la
traen; los de enemigos no). Qui&eacute;n es cada uno sale de la frase que va detr&aacute;s. Las que son iguales en
varias salas van juntas.

|  | Qui&eacute;n | &Aacute;rea / cuadro | Frase que acompa&ntilde;a |
|---|---|---|---|
| ![Jeff (Jeffrey Tonegawa)](../imagenes/caras/cara_a03_01.png) | Jeff (Jeffrey Tonegawa) | 0x03 / 1, 0x03 / 9 | 「はじめまして、{nombre}さん。おやじさんの/アシスタントをしている、ジェフリー・トネガワです。// ジェフって呼んでください。 ▼ ...<br>«Encantado, señor Gillian. Soy Jeffrey Tonegawa, / el ayudante del abuelo. // Llámeme Jeff... |
| ![Mika Slayton](../imagenes/caras/cara_a03_02.png) | Mika Slayton | 0x03 / 2, 0x03 / 10 | 「まぁ・・・あなたが、{nombre}・シードさん?/おまちしておりましたわ。/ わたしは、JUNKERのオペレーターをしている/ミカ・スレ...<br>«Vaya... ¿es usted el señor Gillian Seed? / Le estábamos esperando. / Soy Mika Slayton, / ... |
| ![Benson Cunningham](../imagenes/caras/cara_a03_03.png) | Benson Cunningham | 0x03 / 3, 0x03 / 11 | 「まずは、JUNKERにようこそ、/ {nombre}・シードくん。/ わたしがJUNKERの局長、/ ベンソン・カニンガムだ。 ▼  では...<br>«Antes que nada, bienvenido a JUNKER, / Gillian Seed. / Soy el jefe de JUNKER, / Benson Cu... |
| ![Jamie](../imagenes/caras/cara_a03_04.png) | Jamie | 0x03 / 4, 0x03 / 12 | 「JUNKERへようこそ、{nombre}。おどろいた?/ここのクリニック・ロボットのかんりに、/『コウベやっか研』から、はけんされてるの。...<br>«Bienvenido a JUNKER, Gillian. ¿Sorprendido? / Me ha enviado el "Laboratorio Farmacéutico ... |
| ![Harry Benson](../imagenes/caras/cara_a03_05.png) | Harry Benson | 0x03 / 5, 0x03 / 13 | 「おまえさんがあたらしいRUNNERか・・・/ わしは、メカニックをやっておるハリー・ベンソンじゃ。 ▼  みんなには『おやじさん』と呼ばれ...<br>«Así que tú eres el nuevo RUNNER... / Yo soy Harry Benson, el mecánico. ▼ Todos me llaman ... |
| ![Robin, el robot de la cl&iacute;nica](../imagenes/caras/cara_a03_06.png) | Robin, el robot de la cl&iacute;nica | 0x03 / 6, 0x03 / 14 | 「ろびんハ じゃんかーセンヨウの/ チリョウろぼっとデス。/ アナタノ チリョウハ デキマセン」 ▼<br>«ROBIN ES UN ROBOT DE CURA / SOLO PARA JUNKERS. / NO PUEDO CURARLE.» ▼ |
| ![el Petit Metal](../imagenes/caras/cara_a03_07.png) | el Petit Metal | 0x03 / 7 | ただしくは『NAVIメタルギア・プチ』じゃが、/わしらはプチ・メタルと呼んどる。 ▼  プチ・メタルは、かたのりタイプのナビゲーターで、/お...<br>Su nombre es "NAVI Metal Gear Petit", / pero nosotros lo llamamos Petit Metal. ▼ El Petit ... |
| ![Jean-Jack Gibson](../imagenes/caras/cara_a03_08.png) | Jean-Jack Gibson | 0x03 / 8 | 「行くぞ{nombre}、ついて来てくれ!!」 ▼<br>«¡¡Vamos, Gillian, sígueme!!» ▼ |
| ![Catherine Gibson](../imagenes/caras/cara_a04_01.png) | Catherine Gibson | 0x04 / 1 | 「あなた・・・あたらしいJUNKERさん?/ きのうパパが、ゆうしゅうな人があたらしく/JUNKERに入ってくるって、うれしそうに/はなして...<br>«Usted... ¿es el nuevo JUNKER? / Ayer papá contaba muy contento que entraba / en JUNKER al... |
| ![Napole&oacute;n](../imagenes/caras/cara_a06_01.png) | Napole&oacute;n | 0x06 / 1 | あんたギブスンのだんなと、どういうかんけいだ?」 ▼<br>¿Qué tienes tú que ver con el señor Gibson?» ▼ |
| ![Random Hajile, en la sombra](../imagenes/caras/cara_a07_01.png) | Random Hajile, en la sombra | 0x07 / 1 | 「あぶなかったな、JUNKER・・・」 ▼<br>«Por poco, JUNKER...» ▼ |
| ![Random Hajile](../imagenes/caras/cara_a07_02.png) | Random Hajile | 0x07 / 2 | 「オレか? オレは、ランダム・ハジル。/ バウンティー・ハンターだ」 ▼<br>«¿Yo? Soy Random Hajile. / Cazarrecompensas.» ▼ |
| ![Chin Shuuhou, entre dos esqueletos de Snatcher](../imagenes/caras/cara_a09_01.png) | Chin Shuuhou, entre dos esqueletos de Snatcher | 0x09 / 1 | 「ついに・・・ついに、ここまで来たかッ!/JUNKERッ!!・・・/ いや、{nombre}・シードと、呼ぶべきか・・・ ▼  私が、ここの...<br>«Así que por fin... ¡por fin has llegado hasta aquí! / ¡¡JUNKER!!... / O debería llamarte ... |
| ![Benson Cunningham, ya Snatcher](../imagenes/caras/cara_a0D_01.png) | Benson Cunningham, ya Snatcher | 0x0D / 1 | 「・・・{nombre}・・・これで・・動けまい!!/ さきに・・・じごくとやらで・・・/ まって・・るぞ・・・ウォッ!」 ▼<br>«...Gillian... así... ¡¡no podrás moverte!! / Te... espero... / en eso que llaman... el in... |
| ![la Jamie falsa](../imagenes/caras/cara_a0D_02.png) | la Jamie falsa | 0x0D / 2 | 「まぁ、{nombre}! 助けにきてくれたのね?/ きっと・・・きっと助けに来てくれると思ったわ!」 ▼<br>«¡Gillian! ¿Has venido a rescatarme? / ¡Sabía... sabía que vendrías a rescatarme!» ▼ |
| ![Gillian Seed](../imagenes/caras/cara_a11_01.png) | Gillian Seed | 0x11 / 1 | 「・・・・お、おれが・・・/ 『スナッチャー・プロジェクト』のメンバー・・・?/ ・・・そんな・・・バカな・・・」 ▼<br>«....¿Y-yo era... / miembro del "Proyecto Snatcher"...? / ...No... puede ser...» ▼ |
| ![Petrovich Madnar](../imagenes/caras/cara_a11_02.png) | Petrovich Madnar | 0x11 / 2 | 「{nombre}・シード君・・・ひさしぶりだな。/ わたしだ、わたしだよ。/ ペトロビッチ・マッドナーだよ」 ▼<br>«Gillian Seed... cuánto tiempo. / Soy yo, soy yo. / Petrovich Madnar.» ▼ |
| ![el mapa de Mosc&uacute;: el Kremlin](../imagenes/caras/cara_a11_03.png) | el mapa de Mosc&uacute;: el Kremlin | 0x11 / 3 | 「クレムリンの位置はどこだ?」 ▼<br>«¿Dónde está el Kremlin?» ▼ |
| ![Little John, el navegador de Gibson](../imagenes/caras/cara_a17_01.png) | Little John, el navegador de Gibson | 0x17 / 1 | 「リトルジョン?・・・ギブスンのナビゲーターの<br>«¿Little John?... ¿No es Little John, |
| ![Rob Clampton y Lisa](../imagenes/caras/cara_a18_01.png) | Rob Clampton y Lisa | 0x18 / 1 | 「シードさん、よく来てくれました。/ 私が、ロブ・クランプトンです。/ はなしというのは、兄のことなんですが・・・ ▼ そのまえに、この教会...<br>«Señor Seed, gracias por venir. / Soy Rob Clampton. / Lo que quiero contarle es sobre mi h... |

**Sin publicar:** el cuadro 1 del &aacute;rea 0x02 y el 4 de la 0x11 no llegan a pintarse as&iacute;; y los cuadros
15 y 16 del &aacute;rea 0x03 y el 1 de la 0x08 salen dudosos (dos medias caras, o el dibujo de los enemigos del
&aacute;rea), as&iacute; que no se ense&ntilde;an hasta saber qu&eacute; carga el juego en ese momento.

