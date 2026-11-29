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

## La sala 00

Las frases del guion de la sala 00, en el orden del guion (la direcci&oacute;n es la de la frase en el banco
12). Los saltos de l&iacute;nea del juego van como `/` y cada `▼` espera a que se pulse una tecla.

| Direcci&oacute;n | Original | Traducci&oacute;n |
|---|---|---|
| 0x4648 | 「{nombre}、ここにあるのが『トライサイクル』だ。/ エリア間いどうは、このJUNKER専用車でおこなう。 ▼ オート・ドライブなので、行先をセレクトする/だけでいい。/ シティー内ならビデオフォンで、どこからでも/よぶことができる。 ▼ 。。。わかったな。では17さんばしへ向かおう!」 | &laquo;{nombre}, esto de aqu&iacute; es el &lsquo;Tricycle&rsquo;. Para ir de una zona a otra se usa este veh&iacute;culo de JUNKER. &#9660; Lleva conducci&oacute;n autom&aacute;tica: basta con elegir el destino. Dentro de la ciudad se le puede llamar desde cualquier sitio con el videotel&eacute;fono. &#9660; ...&iquest;Entendido? Pues vamos al muelle 17.&raquo; |
| 0x4789 | 「{nombre}・・・はなしはきいたわ。/ なんていったらいいか・・・ ▼ でも、あの状況で、正当ぼうえいが/みとめられないのは、おかしいわ。 ▼ あきらめちゃダメよ、{nombre}。/あなたがしらべていた、あのきょうかいが、/スナッチャーと、かんけいがあるのは、/だれが見ても、明らかよ。 ▼ あなたが、スナッチャーのわなに、はめられたことを/はっきりと、させることができれば・・・/もういちど、JUNKERに、もどれるかも/しれないわ。 ▼ | &laquo;{nombre}... Ya me han contado. No s&eacute; qu&eacute; decirte... &#9660; Pero no es normal que, tal como fue, no se acepte la leg&iacute;tima defensa. &#9660; No te rindas, {nombre}. Que la iglesia que investigabas tiene que ver con los Snatcher salta a la vista. &#9660; Si consigues dejar claro que ca&iacute;ste en una trampa de los Snatcher... a lo mejor puedes volver a JUNKER. &#9660; |
| 0x4888 | {nombre}、あのきょうかいをもういちど、そうさ/しなおしましょう。/ そして、スナッチャーのしょうこをつかむのよ! ▼ ・・・そうね、そのままじゃダメだわね。/ 少しへんそうして、ぎ名をつかうといいわ。/ ・・・『ソリッド・スネーク』なんてどうかしら?/ ねっ? すてきな名前でしょ?」 ▼ | {nombre}, volvamos a investigar esa iglesia. &iexcl;Y a conseguir pruebas de los Snatcher! &#9660; ...Bueno, as&iacute; tal cual no puede ser. Mejor que te disfraces un poco y uses un nombre falso. ...&iquest;Qu&eacute; tal &lsquo;Solid Snake&rsquo;? &iquest;Eh? Bonito nombre, &iquest;no?&raquo; &#9660; |
| 0x4933 | 「それから、おぼえておいてね。/ スナッチャーのメタル・クリーチャーに、会ったときは、/にげなきゃダメよ。/ 今のあなたじゃ、かち目はないもの・・・ ▼ 何もそうびしてなかったら、きっと早く走れるから、/ぜったい、にげきれるはずよ・・・/ ・・へんなきを、おこさないでね。 ▼ さあ、{nombre}。/トライサイクルで、きょうかいまでおくるわ。/はやくのって!/ ・・・それとも、わたしのそうじゅうがこわい? ▼ ふふ・・・大丈夫っ。/かならずJUNKERに、もどれるわ・・・」 ▼ | &laquo;Y otra cosa, ac&uacute;erdate: si te encuentras con una criatura met&aacute;lica de los Snatcher, tienes que huir. Ahora mismo no tienes nada que hacer... &#9660; Si no llevas nada equipado seguro que corres m&aacute;s, as&iacute; que podr&aacute;s escapar... No hagas tonter&iacute;as. &#9660; Venga, {nombre}. Te llevo a la iglesia en el Tricycle. &iexcl;Sube, r&aacute;pido! ...&iquest;O te da miedo c&oacute;mo conduzco? &#9660; Je, je... Tranquilo. Seguro que vuelves a JUNKER...&raquo; &#9660; |
| 0x4A45 | 「はい・・・どちらさまですか・・・」 ▼ | &laquo;&iquest;S&iacute;...? &iquest;Qui&eacute;n es...?&raquo; &#9660; |
| 0x4A67 | 「君はカトリーヌだね!?/ JUNKERの{nombre}・シードというものだ。/ きみのお父さんのことで来たんだ。/ ここをあけてくれないか?」 | &laquo;&iquest;Eres Catherine, verdad? Soy {nombre} Seed, de JUNKER. Vengo por lo de tu padre. &iquest;Me abres?&raquo; |
