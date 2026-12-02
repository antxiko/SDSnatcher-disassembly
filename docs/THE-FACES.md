# The faces

When someone speaks, the game opens a window with their face. The room script puts it there with the order
`codigo 0x021B N` (motor 0x021B: A = the argument, then a jump to partida 0x8021 = 0x9C2A `cuadro_sala`, which puts up
picture N from the room's list, pointer at +0x10 of the room file; N = 0 takes it away). Every picture is made of
pieces (destination, size, source and page, 7 bytes): the face is put together on page 2 or 3 of the VRAM and an
interrupt task opens it on the screen line by line (motor 0x28EE); the other pieces are the eyes and the mouth,
swapped while the text comes out (partida 0x8024).

These faces are **drawn by the game itself** (`tools/caras_web.py`): the game running in `tools/sds_run.py` is taken
to the area (as a room exit does), 0x8021 is called with every N the scripts use, and the face is cropped from where
it is put together, in the VRAM. If the area's list does not bring the picture, the one from the part list or script
group that writes it at that spot is loaded, and among several, the one that carries its palette in the graphic
(face graphics do; enemy graphics don't). Who each one is comes from the line that follows. The ones that are the
same in several rooms go together.

|  | Who | Area / picture | Line it goes with |
|---|---|---|---|
| ![Jean-Jack Gibson, dead](imagenes/caras/cara_a02_01.png) | Jean-Jack Gibson, dead | 0x02 / 1 | 「うっ!!・・・ギブスン・・・」 ▼ 「首が、ねじきられています・・・」 ▼<br>"Ugh!!... Gibson..." ▼ "His neck has been wrung..." ▼ |
| ![Jeff (Jeffrey Tonegawa)](imagenes/caras/cara_a03_01.png) | Jeff (Jeffrey Tonegawa) | 0x03 / 1, 0x03 / 9 | 「はじめまして、{nombre}さん。おやじさんの/アシスタントをしている、ジェフリー・トネガワです。// ジェフって呼んでください。 ▼ ...<br>"Nice to meet you, Mr Gillian. I'm Jeffrey Tonegawa, / Pops's assistant. // Call me Jeff. ... |
| ![Mika Slayton](imagenes/caras/cara_a03_02.png) | Mika Slayton | 0x03 / 2, 0x03 / 10 | 「まぁ・・・あなたが、{nombre}・シードさん?/おまちしておりましたわ。/ わたしは、JUNKERのオペレーターをしている/ミカ・スレ...<br>"Oh... you're Mr Gillian Seed? / We've been expecting you. / I'm Mika Slayton, / JUNKER's ... |
| ![Benson Cunningham](imagenes/caras/cara_a03_03.png) | Benson Cunningham | 0x03 / 3, 0x03 / 11 | 「まずは、JUNKERにようこそ、/ {nombre}・シードくん。/ わたしがJUNKERの局長、/ ベンソン・カニンガムだ。 ▼  では...<br>"First of all, welcome to JUNKER, / Gillian Seed. / I am the Chief of JUNKER, / Benson Cun... |
| ![Jamie](imagenes/caras/cara_a03_04.png) | Jamie | 0x03 / 4, 0x03 / 12 | 「JUNKERへようこそ、{nombre}。おどろいた?/ここのクリニック・ロボットのかんりに、/『コウベやっか研』から、はけんされてるの。...<br>"Welcome to JUNKER, Gillian. Surprised? / I've been sent by the 'Kobe Pharmaceutical Lab' ... |
| ![Harry Benson](imagenes/caras/cara_a03_05.png) | Harry Benson | 0x03 / 5, 0x03 / 13 | 「おまえさんがあたらしいRUNNERか・・・/ わしは、メカニックをやっておるハリー・ベンソンじゃ。 ▼  みんなには『おやじさん』と呼ばれ...<br>"So you're the new RUNNER... / I'm Harry Benson, the mechanic. ▼ Everyone calls me 'Pops'.... |
| ![Robin, the clinic robot](imagenes/caras/cara_a03_06.png) | Robin, the clinic robot | 0x03 / 6, 0x03 / 14 | 「ろびんハ じゃんかーセンヨウの/ チリョウろぼっとデス。/ アナタノ チリョウハ デキマセン」 ▼<br>"ROBIN IS A TREATMENT ROBOT / FOR JUNKERS ONLY. / I CANNOT TREAT YOU." ▼ |
| ![the Petit Metal](imagenes/caras/cara_a03_07.png) | the Petit Metal | 0x03 / 7 | ただしくは『NAVIメタルギア・プチ』じゃが、/わしらはプチ・メタルと呼んどる。 ▼  プチ・メタルは、かたのりタイプのナビゲーターで、/お...<br>Properly it's 'NAVI Metal Gear Petit', / but we call it Petit Metal. ▼ The Petit Metal is ... |
| ![Jean-Jack Gibson](imagenes/caras/cara_a03_08.png) | Jean-Jack Gibson | 0x03 / 8 | 「行くぞ{nombre}、ついて来てくれ!!」 ▼<br>"Let's go, Gillian, follow me!!" ▼ |
| ![Harry Benson, wounded](imagenes/caras/cara_a03_15.png) | Harry Benson, wounded | 0x03 / 15 | 「・・・おう、{nombre}か・・・ウグッ!/ 局、局長は・・・スナッチャーじゃった。/ やつは、ジェミーをさらって局長室に・・・ ▼  ...<br>"...Oh, Gillian... ugh! / The, the Chief was... a Snatcher. / He took Jamie into the Chief... |
| ![Mika Slayton, wounded](imagenes/caras/cara_a03_16.png) | Mika Slayton, wounded | 0x03 / 16 | 「局長が・・・局長がいきなりあばれ出して・・・/ ハリーが局長を中に・・・扉をロックして。/ {nombre}、ハリーが心配よ。/ おねがい...<br>"The Chief... the Chief suddenly went berserk... / Harry got the Chief inside... and locke... |
| ![Catherine Gibson](imagenes/caras/cara_a04_01.png) | Catherine Gibson | 0x04 / 1 | 「あなた・・・あたらしいJUNKERさん?/ きのうパパが、ゆうしゅうな人があたらしく/JUNKERに入ってくるって、うれしそうに/はなして...<br>"You... are you the new JUNKER? / Yesterday Papa was saying, all happy, that someone / rea... |
| ![Napoleon](imagenes/caras/cara_a06_01.png) | Napoleon | 0x06 / 1 | あんたギブスンのだんなと、どういうかんけいだ?」 ▼<br>What's your connection with Mr Gibson?" ▼ |
| ![Random Hajile, in the shadows](imagenes/caras/cara_a07_01.png) | Random Hajile, in the shadows | 0x07 / 1 | 「あぶなかったな、JUNKER・・・」 ▼<br>"That was close, JUNKER..." ▼ |
| ![Random Hajile](imagenes/caras/cara_a07_02.png) | Random Hajile | 0x07 / 2 | 「オレか? オレは、ランダム・ハジル。/ バウンティー・ハンターだ」 ▼<br>"Me? I'm Random Hajile. / A bounty hunter." ▼ |
| ![Random Hajile](imagenes/caras/cara_a08_01.png) | Random Hajile | 0x08 / 1 | 「おまえは・・・{nombre}!/ フッ・・・まさかこんな所で会えるとはな。/ ジャンが殺されたあと、バラン・パーネットが/エ場の中で消え...<br>"You're... Gillian! / Heh... fancy meeting you in a place like this. / Remember how, after... |
| ![Chin Shuuhou, between two Snatcher skeletons](imagenes/caras/cara_a09_01.png) | Chin Shuuhou, between two Snatcher skeletons | 0x09 / 1 | 「ついに・・・ついに、ここまで来たかッ!/JUNKERッ!!・・・/ いや、{nombre}・シードと、呼ぶべきか・・・ ▼  私が、ここの...<br>"So at last... at last you've come this far! / JUNKER!!... / Or should I call you Gillian ... |
| ![Benson Cunningham, a Snatcher](imagenes/caras/cara_a0D_01.png) | Benson Cunningham, a Snatcher | 0x0D / 1 | 「・・・{nombre}・・・これで・・動けまい!!/ さきに・・・じごくとやらで・・・/ まって・・るぞ・・・ウォッ!」 ▼<br>"...Gillian... now... you can't move!! / I'll... wait for you... / in... this hell they ta... |
| ![the fake Jamie](imagenes/caras/cara_a0D_02.png) | the fake Jamie | 0x0D / 2 | 「まぁ、{nombre}! 助けにきてくれたのね?/ きっと・・・きっと助けに来てくれると思ったわ!」 ▼<br>"Oh, Gillian! You came to rescue me? / I knew... I knew you'd come to rescue me!" ▼ |
| ![Gillian Seed](imagenes/caras/cara_a11_01.png) | Gillian Seed | 0x11 / 1 | 「・・・・お、おれが・・・/ 『スナッチャー・プロジェクト』のメンバー・・・?/ ・・・そんな・・・バカな・・・」 ▼<br>"....I-I was... / a member of the 'Snatcher Project'...? / ...That's... ridiculous..." ▼ |
| ![Petrovich Madnar](imagenes/caras/cara_a11_02.png) | Petrovich Madnar | 0x11 / 2 | 「{nombre}・シード君・・・ひさしぶりだな。/ わたしだ、わたしだよ。/ ペトロビッチ・マッドナーだよ」 ▼<br>"Gillian Seed... it's been a long time. / It's me, it's me. / Petrovich Madnar." ▼ |
| ![the map of Moscow: the Kremlin](imagenes/caras/cara_a11_03.png) | the map of Moscow: the Kremlin | 0x11 / 3 | 「クレムリンの位置はどこだ?」 ▼<br>"Where's the Kremlin?" ▼ |
| ![the map of Sid Garden, laid over Moscow's](imagenes/caras/cara_a11_04.png) | the map of Sid Garden, laid over Moscow's | 0x11 / 4 | 「モスクワ上のクレムリンにあたる地てんは?/ ・・・何かあるか??」 ▼<br>"The spot corresponding to the Kremlin in Moscow? / ...Is there anything there??" ▼ |
| ![Little John, Gibson's navigator](imagenes/caras/cara_a17_01.png) | Little John, Gibson's navigator | 0x17 / 1 | 「リトルジョン?・・・ギブスンのナビゲーターの<br>"Little John?... Gibson's navigator, |
| ![Rob Clampton and Lisa](imagenes/caras/cara_a18_01.png) | Rob Clampton and Lisa | 0x18 / 1 | 「シードさん、よく来てくれました。/ 私が、ロブ・クランプトンです。/ はなしというのは、兄のことなんですが・・・ ▼ そのまえに、この教会...<br>"Mr Seed, thank you for coming. / I'm Rob Clampton. / What I want to talk about is my brot... |

**Five pictures, with the whole scene.** Picture 1 of area 0x02, 15 and 16 of 0x03, 1 of 0x08 and 4 of 0x11 depend
on what the game has loaded before, and calling 0x8021 on entering the area gives something else (the enemy graphic,
or half faces). For them, `tools/caras_evento.py` plays the scene as the game does: it sets the flags the script
asks for, enters the area (its entry script does its loading), runs the scripts that come before (Gibson's body,
160 x 96, is loaded by the door's: file 112 of disk 1) and starts the event's script through the game's own
interpreter (motor 0x11C3 `llama_lejos`, with the case in 0xCE00), with the space bar pressed so the text runs on.
Each picture is cropped from where the game copies it to the screen.

