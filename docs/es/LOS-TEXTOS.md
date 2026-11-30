# Los textos

El juego est&aacute; en japon&eacute;s: kana del MSX y kanji que cada sala trae dibujados (ver
[Curiosidades](CURIOSIDADES.html)). Los textos de las salas van dentro de sus guiones; `tools/guiones.py` los
decodifica (945 frases) y `python tools/guiones.py textos NN` saca las de la sala NN, con `{nombre}` donde el
juego pone el nombre del jugador. Las traducciones de esta p&aacute;gina est&aacute;n hechas a mano y son
literales, no una adaptaci&oacute;n.

## La apertura

Le&iacute;da de la pantalla, grabando la presentaci&oacute;n en `tools/sds_run.py`.

| Original | Traducci&oacute;n |
|---|---|
| 上昇気流にのった『ルシファーα』は 一気に東欧・ユーラシア大陸に広がり その80%がかいめつ | Llevado por las corrientes ascendentes, el &laquo;Lucifer-&alpha;&raquo; se extendi&oacute; de golpe por Europa del Este y el continente euroasi&aacute;tico, y arras&oacute; el 80 %. |
| ・・・このとき，全世界の半分が死めつした・・・ | ...En aquel momento muri&oacute; la mitad del mundo... |
| しかしその半世紀後に 真のバイオ・ハザードが待ち受けていることを だれが予想しえたであろうか・・・ | Pero &iquest;qui&eacute;n habr&iacute;a podido prever que medio siglo despu&eacute;s aguardaba el verdadero desastre biol&oacute;gico...? |
| 真のバイオ・ハザード・・・ ガン細胞のように広がりむしばんでいく ナゾのバイオロイド・スナッチャー・・・・・ | El verdadero desastre biol&oacute;gico... unos bioroides misteriosos que se extienden y lo corroen todo como c&eacute;lulas de c&aacute;ncer: los Snatcher... |
| ギリアン・シード 推定 31才 | Gillian Seed, unos 31 a&ntilde;os |
| 2039年6月 NATO軍中立領土調査隊により シベリア地下で コールド・スリープ中を 発見，ホゴされる。 | Junio de 2039: un equipo de reconocimiento de la OTAN en territorio neutral lo encuentra en hibernaci&oacute;n bajo tierra en Siberia y lo recoge. |
| 長期と予想される コールド・スリープの コウイ症のため 過去はふかいナゾに とざされている・・・ | Por las secuelas de una hibernaci&oacute;n que se supone larga, su pasado est&aacute; envuelto en un misterio profundo... |
| 3年ごの現在でも 記憶喪失は完治していない・・・ | Tres a&ntilde;os despu&eacute;s, la amnesia sigue sin curarse... |
| 2年6カ月の軍でのとくしゅくんれんの後 2042年12月20日<本日> ランナーとしてJUNKERにはいぞくされる. | Tras dos a&ntilde;os y medio de entrenamiento especial en el ej&eacute;rcito, el 20 de diciembre de 2042 (hoy) es destinado a JUNKER como Runner. |

## Las salas, por disco

Todas las frases de los guiones de todas las salas (`python tools/guiones.py textos NN`), por orden de
direcci&oacute;n (la de la frase en el banco 12; las de la sala 0x3F, com&uacute;n a todas, en 0x7000). Los saltos de
l&iacute;nea del juego van como `/` y cada `▼` espera a que se pulse una tecla. `{nombre}` es donde el juego escribe el
nombre del jugador; las traducciones ponen Gillian. La fuente del juego dibuja 工, 口 y 力 con las katakana エ, ロ y カ
(エ場, 入ロ, 協カ), y la columna original las deja como se ven. Traducciones a mano, literales y no una
adaptaci&oacute;n. La sala *n* es el guion que se carga con el &aacute;rea *n* de [los mapas](LOS-MAPAS.html).

- [Sala 0x3F (la com&uacute;n, siempre cargada)](LOS-TEXTOS-0.html): [3F](LOS-TEXTOS-0.html#sala-3f)
- [Disco 1](LOS-TEXTOS-1.html): [00](LOS-TEXTOS-1.html#sala-00), [01](LOS-TEXTOS-1.html#sala-01), [02](LOS-TEXTOS-1.html#sala-02), [03](LOS-TEXTOS-1.html#sala-03), [04](LOS-TEXTOS-1.html#sala-04), [0B](LOS-TEXTOS-1.html#sala-0b), [0D](LOS-TEXTOS-1.html#sala-0d), [17](LOS-TEXTOS-1.html#sala-17), [20](LOS-TEXTOS-1.html#sala-20), [21](LOS-TEXTOS-1.html#sala-21), [22](LOS-TEXTOS-1.html#sala-22), [23](LOS-TEXTOS-1.html#sala-23), [24](LOS-TEXTOS-1.html#sala-24), [25](LOS-TEXTOS-1.html#sala-25), [26](LOS-TEXTOS-1.html#sala-26)
- [Disco 2](LOS-TEXTOS-2.html): [05](LOS-TEXTOS-2.html#sala-05), [06](LOS-TEXTOS-2.html#sala-06), [07](LOS-TEXTOS-2.html#sala-07), [08](LOS-TEXTOS-2.html#sala-08), [09](LOS-TEXTOS-2.html#sala-09), [0A](LOS-TEXTOS-2.html#sala-0a), [0C](LOS-TEXTOS-2.html#sala-0c), [0E](LOS-TEXTOS-2.html#sala-0e), [18](LOS-TEXTOS-2.html#sala-18), [27](LOS-TEXTOS-2.html#sala-27), [28](LOS-TEXTOS-2.html#sala-28), [2A](LOS-TEXTOS-2.html#sala-2a)
- [Disco 3](LOS-TEXTOS-3.html): [0F](LOS-TEXTOS-3.html#sala-0f), [10](LOS-TEXTOS-3.html#sala-10), [11](LOS-TEXTOS-3.html#sala-11), [13](LOS-TEXTOS-3.html#sala-13), [14](LOS-TEXTOS-3.html#sala-14), [15](LOS-TEXTOS-3.html#sala-15), [19](LOS-TEXTOS-3.html#sala-19), [1A](LOS-TEXTOS-3.html#sala-1a)
