# Las escenas

Lo que el juego cuenta fuera del mapa, **jugado por el propio juego** (`tools/sds_run.py`) y cortado en planos (un
GIF por plano, cada vez que la pantalla pasa por negro; al ritmo del juego: una imagen cada 4 cuadros de 60 Hz, las
iguales seguidas juntas, y como mucho 5 segundos quieta). C&oacute;mo se lanzan: desde una partida andando se mete
una llamada a la rutina del motor que las pide, la misma que usan los guiones; se graba despu&eacute;s de cada
interrupci&oacute;n, que es la que dice qu&eacute; p&aacute;gina se ve (el doble b&uacute;fer de los cr&eacute;ditos), con
el espacio pulsado de vez en cuando para que avance el texto (`tools/escenas_web.py`). Los textos de las escenas
est&aacute;n le&iacute;dos de la pantalla y traducidos a mano. En azul habla Gillian.


## El pr&oacute;logo

Al empezar una partida nueva (despu&eacute;s del nombre): el Lucifer-&alpha;, la ficha de Gillian, el viaje en el
Tricycle y la llegada a JUNKER. Sus textos, con la traducci&oacute;n, est&aacute;n en [los textos](LOS-TEXTOS.html).


![prologo_00.gif](../imagenes/escenas/prologo_00.gif)

![prologo_01.gif](../imagenes/escenas/prologo_01.gif)

![prologo_02.gif](../imagenes/escenas/prologo_02.gif)

![prologo_03.gif](../imagenes/escenas/prologo_03.gif)

![prologo_04.gif](../imagenes/escenas/prologo_04.gif)

## La escena del disco 3

La pide el guion de la sala 0x15 (la base de los Snatchers) con `codigo 0x020F`: motor 0x3B4F, que carga del disco 3
el n&uacute;cleo y el programa `final_a` (carga_d3 0xD000). Elijah Madnar le cuenta a Gillian su pasado: el Proyecto
Snatcher, Jamie, el Lucifer-&alpha; y los cincuenta a&ntilde;os de hibernaci&oacute;n.


![escena_d3_00.gif](../imagenes/escenas/escena_d3_00.gif)

| Imagen | Original | Ingl&eacute;s | Espa&ntilde;ol |
|---|---|---|---|
| 00126 | 「ひさしぶりだな・・・ギリアン・シード・・・」 | "It's been a long time... Gillian Seed..." | «Cuánto tiempo... Gillian Seed...» |
| 00218 | 「・・・きさまが・・・エリア・マッドナー?」 | "...You're... Elijah Madnar?" | «...¿Tú eres... Elijah Madnar?» |
| 00388 | 「年おいてしまったとはいえ，このわたしがわからんとは ほんとうに，なにもおぼえていないようだな。シード博士・・・」 | "I may have grown old, but not to recognise me... you truly remember nothing, it seems. Dr Seed..." | «Me habré hecho viejo, pero que no me reconozcas... de verdad parece que no recuerdas nada. Doctor Seed...» |
| 00431 | 「博士?・・・」 | "Doctor?..." | «¿Doctor?...» |
| 00493 | 「ギリアン，どういうことだ??」 | "Gillian, what does this mean??" | «Gillian, ¿¿qué significa esto??» |
| 00560 | 「・・・わからん・・・」 | "...I don't know..." | «...No lo sé...» |
| 00697 | 「よかろう。ギリアン，わたしがおまえのうしなわれた記憶をうめてやろう。 あのいまわしい過去を・・・ | "Very well. Gillian, I will fill in your lost memory for you. That accursed past... | «Muy bien. Gillian, te devolveré la memoria que perdiste. Ese pasado maldito... |
| 00849 | わたしの話をきいたことを，後悔するかもしれん， 記憶をなくしたことは，ある意味ではせいかいだったのだからな・・・」 | You may regret hearing what I have to say; in a way, losing your memory was the right answer..." | Puede que te arrepientas de oír lo que voy a contarte; en cierto modo, perder la memoria fue lo mejor que te pudo pasar...» |
| 00918 | 「オレの過去に・・・なにが?」 | "In my past... what?" | «¿En mi pasado... qué?» |
| 01006 | 「すべては50年まえにさかのぼる・・・」 | "It all goes back 50 years..." | «Todo se remonta a hace cincuenta años...» |

![escena_d3_01.gif](../imagenes/escenas/escena_d3_01.gif)

| Imagen | Original | Ingl&eacute;s | Espa&ntilde;ol |
|---|---|---|---|
| 01277 | 「あのころ，世界の軍事きんこうは上限にたっしていた。 世ろんでは・・・国サイ原子リョクキコウによる兵器用 核分レツ性物質の生産停止キョウテイの試行が うわさになっていた。 | "In those days the world's military balance had reached its limit. Public opinion... was abuzz with talk of trying out an agreement, through the International Atomic Energy Agency, to stop producing fissile material for weapons. | «En aquellos tiempos el equilibrio militar del mundo había llegado a su límite. La opinión pública... hablaba de poner a prueba un acuerdo, con el Organismo Internacional de Energía Atómica, para dejar de producir material fisible para armas. |
| 01525 | アメリカをはじめとする軍事大国では大気ケンガイでの 軍事きょう争にしのぎをけずっていた。 しかしクレムリンのボウワンたちはちがった。 まったくちがった方向からの，軍事ユウイをもくろんでいたのだ。 | The military powers, led by America, were competing fiercely in an arms race beyond the atmosphere. But the strongmen of the Kremlin were different. They were scheming for military superiority from a completely different direction. | Las potencias militares, con América a la cabeza, competían a muerte en una carrera armamentística fuera de la atmósfera. Pero los hombres fuertes del Kremlin eran distintos. Tramaban la superioridad militar desde un frente completamente distinto. |
| 01855 | だれもが考えもつかぬ，おそろしい計画・・・ 当時，世界の共産国にケイザイテキな危キがおとずれていた・・・社会主ギの存亡にかかる問題だったのだ。 われわれはあせっていた・・・そして，あの子どもじみた計画がはしりはじめた」 | A terrible plan nobody could have imagined... At the time an economic crisis had struck the world's communist countries... it was a question of the survival of socialism. We were desperate... and so that childish plan began to run." | Un plan terrible que a nadie se le habría ocurrido... Por entonces una crisis económica azotaba a los países comunistas del mundo... estaba en juego la supervivencia del socialismo. Estábamos desesperados... y así se puso en marcha aquel plan infantil.» |

![escena_d3_02.gif](../imagenes/escenas/escena_d3_02.gif)

| Imagen | Original | Ingl&eacute;s | Espa&ntilde;ol |
|---|---|---|---|
| 02083 | 「それがスナッチ計画?・・・ テキ国のVIPをクレムリンのあやつり人形とごくひのうちにすりかえ，政治やケイザイをソウサし，うちがわから共産主ギ，社会主ギをうえつけていく・・・?」 | "That was the Snatch Plan?... Secretly replacing the VIPs of enemy countries with Kremlin puppets, manipulating politics and the economy, and planting communism and socialism from the inside...?" | «¿Ese era el Plan Snatch?... ¿Sustituir en secreto a los VIP de los países enemigos por marionetas del Kremlin, manejar la política y la economía, e implantar desde dentro el comunismo y el socialismo...?» |
| 02407 | 「そうだ，ギリアン少しはおもいだしたか? そしてスナッチャー開発のため，世界中からユウシュウな科学者があつめられた。 そのチョウ点に位置するのが，われわれの参加していた『フランケンシュタイン・プロジェクト・チーム』。 | "That's right, Gillian, remembering a little? And for the development of the Snatchers, outstanding scientists were gathered from all over the world. At the very top was the team we belonged to, the 'Frankenstein Project Team'. | «Así es, Gillian, ¿empiezas a recordar? Y para desarrollar a los Snatchers se reunió a científicos destacados de todo el mundo. En la cúspide estaba el equipo del que formábamos parte, el "Equipo del Proyecto Frankenstein". |

![escena_d3_03.gif](../imagenes/escenas/escena_d3_03.gif)

| Imagen | Original | Ingl&eacute;s | Espa&ntilde;ol |
|---|---|---|---|
| 02529 | 「父のペトロビッチ・マッドナーをリーダーとする4人の科学者チーム。 | "A team of four scientists led by my father, Petrovich Madnar. | «Un equipo de cuatro científicos dirigido por mi padre, Petrovich Madnar. |
| 02867 | ロボット工学からは父，ペトロビッチ・マッドナー イデン子工学，分子生物学からはわたしエリア・マッドナー 行動生理学，セイシン病理学からはジェミー そして形タイ心理学からはおまえ，ギリアン。 | From robotics, my father, Petrovich Madnar; from genetic engineering and molecular biology, I, Elijah Madnar; from behavioural physiology and psychopathology, Jamie; and from morphological psychology, you, Gillian. | De la robótica, mi padre, Petrovich Madnar; de la ingeniería genética y la biología molecular, yo, Elijah Madnar; de la fisiología del comportamiento y la psicopatología, Jamie; y de la psicología morfológica, tú, Gillian. |
| 03100 | ノボシビルスクにあったネオ・アカデムゴロドクで初期開発，その後，クレムリンにうつった・・・ ペレストロイカ，グラスノスチなどでわが国の民主化がさけばれていたさなかのことだ」 | Early development was at Neo Akademgorodok in Novosibirsk, then it moved to the Kremlin... right in the middle of the clamour for our country's democratisation, perestroika, glasnost and the rest." | El primer desarrollo fue en Neo Akademgorodok, en Novosibirsk, y luego pasó al Kremlin... justo en pleno clamor por la democratización de nuestro país, la perestroika, la glásnost y todo aquello.» |
| 03198 | 「アカデムゴロドク・・・クレムリン?」 | "Akademgorodok... the Kremlin?" | «¿Akademgorodok... el Kremlin?» |

![escena_d3_04.gif](../imagenes/escenas/escena_d3_04.gif)

| Imagen | Original | Ingl&eacute;s | Espa&ntilde;ol |
|---|---|---|---|
| 03349 | 「あのころ，わたしはム中だった。じぶんの研究に・・・ そして，ジェミーに!」 | "In those days I was obsessed. With my research... and with Jamie!" | «En aquella época yo estaba obsesionado. Con mi investigación... ¡y con Jamie!» |
| 03398 | 「ジェミーだって!?」 | "Jamie, you say!?" | «¿¡Jamie, dices!?» |
| 03540 | 「そうだ，ジェミーだ。ジェミー・ロレイン博士。 のちのジェミー・シード・・・ | "That's right, Jamie. Dr Jamie Lorraine. Later Jamie Seed... | «Así es, Jamie. La doctora Jamie Lorraine. Luego, Jamie Seed... |
| 03731 | 当時，わたしはまだ若く・・・かけだしのイデン子工学研究生。 ジェミーは行動生理学者として父，ペトロビッチの助手としてはたらいていた。 | At the time I was still young... a fledgling genetic engineering researcher. Jamie was working as a behavioural physiologist, as an assistant to my father, Petrovich. | Por entonces yo aún era joven... un investigador novato de ingeniería genética. Jamie trabajaba como fisióloga del comportamiento, de ayudante de mi padre, Petrovich. |
| 03998 | わたしはジェミーの美しさにミリョウされ彼女のえがおに，みたされていた。 彼女には東がわの女にはない，なにかがあった。 若いわたしのとざされた心はそんな彼女にしだいにひかれていった・・・ | I was captivated by Jamie's beauty, filled by her smile. She had something the women of the East didn't. My young, closed heart was drawn to her little by little... | Me fascinaba la belleza de Jamie, su sonrisa me llenaba. Tenía algo que no tenían las mujeres del Este. Mi corazón joven y cerrado se fue sintiendo atraído por ella poco a poco... |
| 04287 | ・・・幸せだったよ。まい日が充実していた。 父の信頼をうけ，ジェミーに見まもられながら，わたしは研究を完成させようと，やっきになってがんばった。 しかし，わたしのそんなささやかな幸福もながくはつづかなかった・・・」 | ...I was happy. Every day was full. With my father's trust, and Jamie watching over me, I threw myself into completing my research. But even that small happiness of mine did not last long..." | ...Era feliz. Cada día estaba lleno. Con la confianza de mi padre y bajo la mirada de Jamie, me desvivía por terminar mi investigación. Pero esa pequeña felicidad mía no duró mucho...» |

![escena_d3_05.gif](../imagenes/escenas/escena_d3_05.gif)

| Imagen | Original | Ingl&eacute;s | Espa&ntilde;ol |
|---|---|---|---|
| 04573 | 「ギリアン，おまえだっ!!おまえがあらわれたのだ。 全てがくずれさっていった。 ギリアン，おまえはわたしの全てを・・・生きがいをうばっていったのだ!」 | "Gillian, it was you!! You appeared. Everything came crashing down. Gillian, you took everything from me... my reason for living!" | «¡¡Gillian, fuiste tú!! Apareciste tú. Todo se vino abajo. Gillian, tú me lo quitaste todo... ¡mi razón de vivir!» |
| 04663 | 「・・・オレはモスクワにいた・・・?」 | "...I was in Moscow...?" | «...¿Yo estuve en Moscú...?» |
| 04735 | 「・・・どうして，父の名を・・・」 | "...Why, my father's name..." | «...¿Por qué el nombre de mi padre...?» |

![escena_d3_06.gif](../imagenes/escenas/escena_d3_06.gif)

| Imagen | Original | Ingl&eacute;s | Espa&ntilde;ol |
|---|---|---|---|
| 05045 | 「ジェミーと，おまえは愛しあい・・・むすばれ・・・ そして，1人の息子をもうけた。 そう，ちょうどハレーすい星大セッキンの年だった。 あれはおまえたちにとっては幸福のしょうちょうだったかもしれん? | "You and Jamie loved each other... were married... and had a son. Yes, it was the very year of Halley's Comet's close approach. For you two it may have been a symbol of happiness? | «Jamie y tú os quisisteis... os casasteis... y tuvisteis un hijo. Sí, justo el año en que se acercó el cometa Halley. Para vosotros quizá fue un símbolo de felicidad, ¿no? |
| 05247 | だがわたしにとっては・・・まさに魔性のしょうちょうだった・・・ すでにこのとき・・・わたしのなかで一つの狂気がはしりだしていた」 | But for me... it was truly a symbol of evil... Already then... a madness had begun to run inside me." | Pero para mí... fue de verdad un símbolo maligno... Ya entonces... dentro de mí había empezado a correr una locura.» |
| 05331 | 「オレに息子が・・・ハレーすい星?」 | "I have a son... Halley's Comet?" | «¿Tengo un hijo...? ¿El cometa Halley?» |
| 05431 | 「そしてあの日，1991年，6月6日・・・」 | "And then that day, 6 June 1991..." | «Y entonces aquel día, el 6 de junio de 1991...» |

![escena_d3_07.gif](../imagenes/escenas/escena_d3_07.gif)

| Imagen | Original | Ingl&eacute;s | Espa&ntilde;ol |
|---|---|---|---|
| 05678 | 「父が急に・・・ギリアン，おまえをスナッチャー・プロジェクトのサブリーダーににんめいするといいだした。 この息子であるわたしをさしおき，おくれてやってきたおまえに! | "My father suddenly... announced he was appointing you, Gillian, as sub-leader of the Snatcher Project. Passing over me, his son, for you, who had come along late! | «Mi padre, de repente... dijo que te nombraba a ti, Gillian, subjefe del Proyecto Snatcher. ¡Dejándome de lado a mí, su hijo, por ti, que habías llegado el último! |
| 05865 | ジェミーをうばった，にっくきギリアンに・・・ わたしの仕事とプライドまでもあたえようというのだ! | To the hateful Gillian who had stolen Jamie... he meant to give even my work and my pride! | ¡Al odioso Gillian que me había quitado a Jamie... quería darle hasta mi trabajo y mi orgullo! |
| 06208 | そのとき，わたしにはわかったよ。 父のわたしに対するきもちが・・・ わたしの母はわたしをうむと同時に亡くなった。 なんざんだったが，もともと病ジャクな人だった。 父はわたしが母を殺したものと，にくんでいるのだと。 | At that moment I understood. My father's feelings towards me... My mother died the moment she gave birth to me. It was a difficult birth, and she had always been frail. My father hated me, as the one who had killed my mother. | En ese momento lo entendí. Lo que mi padre sentía por mí... Mi madre murió al darme a luz. Fue un parto difícil, y ella siempre había sido débil. Mi padre me odiaba, porque yo había matado a mi madre. |
| 06424 | わたしのたん生そのものが，すでにわたしのカゾクとの信頼をはかいしていたのだ・・・ わたしはそのとき，父に息子としてはもちろん，科学者としても見すてられた。 | My very birth had already destroyed the trust within my family... At that moment my father abandoned me, not only as a son but as a scientist too. | Mi propio nacimiento ya había roto la confianza en mi familia... En ese momento mi padre me abandonó, no solo como hijo, también como científico. |
| 06595 | それほど父の愛情にめぐまれてそだったわけではなかったが・・・ 若いわたしにとってはそれがどれほどのショックであったか，わからんだろう・・・」 | I hadn't exactly grown up blessed with my father's love... but you can't imagine what a shock it was for a young man like me..." | No es que me hubiera criado colmado del cariño de mi padre... pero no te imaginas el golpe que fue para un joven como yo...» |

![escena_d3_08.gif](../imagenes/escenas/escena_d3_08.gif)

| Imagen | Original | Ingl&eacute;s | Espa&ntilde;ol |
|---|---|---|---|
| 07033 | 「わたしはそのとき決心した。ひそかにすすめていた狂気の計画を実行しようと・・・ 当時，バイオロイドの完成度は80パーセント，ネイキッド・ボディは完成していたが，人工ヒフカンレンが未完成だった。 | "At that moment I made up my mind. To carry out the mad plan I had been secretly preparing... At the time the bioroids were 80 percent complete; the naked body was finished, but the artificial skin was not. | «En ese momento lo decidí. Llevaría a cabo el plan demencial que preparaba en secreto... Por entonces los bioroides estaban acabados en un 80 por ciento; el cuerpo desnudo estaba terminado, pero la piel artificial no. |
| 07274 | わたしとジェミーのタントウ部分だった。 あのころの人工プロテイン核ジュツではほんかくテキなサイボウ合成はきわめてコンナン。 このしゅの研究にはながい年月がヒツヨウだったのだ」 | That was the part Jamie and I were in charge of. With the artificial-protein nucleus technology of those days, true cell synthesis was extremely difficult. Research of this kind needed many long years." | Era la parte de la que nos encargábamos Jamie y yo. Con la técnica de núcleos de proteína artificial de entonces, sintetizar células de verdad era dificilísimo. Una investigación así necesitaba muchos años.» |

![escena_d3_09.gif](../imagenes/escenas/escena_d3_09.gif)

| Imagen | Original | Ingl&eacute;s | Espa&ntilde;ol |
|---|---|---|---|
| 07529 | 「スナッチ計画のシナリオはほんらい，国ごとをすばやくスナッチすることであった。 つまり国，あるいは，都市全体の国民，市民を一夜のうちにスナッチしてしまうことがヨウキュウされた。 | "The scenario of the Snatch Plan was originally to snatch whole countries quickly. That is, it required snatching the people of a country, or the citizens of a whole city, in a single night. | «El guion del Plan Snatch era, en principio, suplantar países enteros deprisa. Es decir, hacía falta suplantar en una sola noche a la población de un país, o a los ciudadanos de una ciudad entera. |
| 07828 | そのため，いっしゅんのうちに全国民を死にいたらしめるカガクテキでソッコウセイのあるバイオ兵器が計画と平行して開発されていたのだ。 それがチェルノートン研究所で開発されていた・・・『RA011』型ウィルス・・・」 | For that, a fast-acting chemical bio-weapon that could kill an entire population in an instant was being developed alongside the plan. It was being developed at the Chernoton Institute... the 'RA011'-type virus..." | Para eso, junto con el plan se desarrollaba un arma biológica química de efecto rápido capaz de matar en un instante a toda la población. Se desarrollaba en el Instituto Chernoton... el virus de tipo "RA011"...» |

![escena_d3_10.gif](../imagenes/escenas/escena_d3_10.gif)

| Imagen | Original | Ingl&eacute;s | Espa&ntilde;ol |
|---|---|---|---|
| 07937 | 「『ルシファーα』・・・」 | "'Lucifer-Alpha'..." | «El "Lucifer-Alfa"...» |
| 08083 | 「カンケイ者であるわたしにとって研究所をバクハし，『ルシファーα』を大気中にばらまくことなどたやすいことだった。 | "For me, an insider, blowing up the institute and scattering 'Lucifer-Alpha' into the atmosphere was an easy thing. | «Para mí, que estaba dentro, volar el instituto y esparcir el "Lucifer-Alfa" por la atmósfera era cosa fácil. |
| 08298 | わたしの計画をいち早くかんづいた父は『大サンジ』のコンランのなか，アメリカへ脱出・・・ おまえたちの愛のケッショウのむす子はアメリカ政府にホゴされた」 | My father, who sensed my plan before anyone, escaped to America amid the chaos of the 'Catastrophe'... the son who was the fruit of your love was taken in by the American government." | Mi padre, que olió mi plan antes que nadie, huyó a América en medio del caos de "la Catástrofe"... el hijo fruto de vuestro amor quedó bajo la protección del gobierno americano.» |

![escena_d3_11.gif](../imagenes/escenas/escena_d3_11.gif)

| Imagen | Original | Ingl&eacute;s | Espa&ntilde;ol |
|---|---|---|---|
| 08530 | 「にげおくれたジェミー，ギリアン，そしてわたしの3人は『ルシファーα』が無害にキするのをねがってクレムリンの地下シェルターでコールド・スリープにはいった。 | "Jamie, Gillian and I, the three who didn't get away in time, went into cold sleep in the Kremlin's underground shelter, hoping 'Lucifer-Alpha' would become harmless. | «Jamie, Gillian y yo, los tres que no llegamos a huir, entramos en hibernación en el refugio subterráneo del Kremlin, esperando que el "Lucifer-Alfa" se volviera inofensivo. |
| 08728 | 大気中から『ルシファーα』がきえるその日まで・・・ 大気カンソクロボットをのこして。 『ルシファーα』が無害になれば，オートでめざめるように」 | Until the day 'Lucifer-Alpha' vanished from the atmosphere... leaving an atmosphere-monitoring robot behind. So that we would wake automatically once 'Lucifer-Alpha' was harmless." | Hasta el día en que el "Lucifer-Alfa" desapareciera de la atmósfera... dejando un robot que vigilaba el aire. Para despertar solos en cuanto el "Lucifer-Alfa" fuera inofensivo.» |
| 09037 | 「10年後『ルシファーα』は自然ヘンイをおこしました。 しかし，コールド・スリープの自動そせいソウチは作動しませんでした。 そして50年後の2039年，9月・・・グウゼン，第15次シベリアたん検タイによって救出されました。 | "Ten years later 'Lucifer-Alpha' mutated naturally. But the cold sleep's automatic revival device did not work. And 50 years later, in September 2039... by chance, you were rescued by the 15th Siberian Expedition. | «Diez años después el "Lucifer-Alfa" mutó por sí solo. Pero el aparato que despertaba de la hibernación no funcionó. Y cincuenta años después, en septiembre de 2039... por casualidad, os rescató la 15.ª Expedición a Siberia. |
| 09327 | ただし，そのとき，からのポッドが発見され，救出されたのはジェミーとギリアンの2人のみ・・・ のこる1人は発見されませんでした。 ギリアンとジェミーは50年もの長期コールド・スリープのために，記憶をすっかりうしなっていました。 | However, at that time an empty pod was found, and only Jamie and Gillian were rescued... the remaining one was not found. Because of 50 years of cold sleep, Gillian and Jamie had lost their memories completely. | Pero entonces se encontró una cápsula vacía, y solo se rescató a Jamie y a Gillian... al tercero no lo encontraron. Por cincuenta años de hibernación, Gillian y Jamie habían perdido la memoria por completo. |
| 09465 | 軍トウキョクは2人の正体カイメイのために・・・ 『JUNKER』におくりこみました・・・ちがいますか?」 | To uncover who you two were, the military authorities... sent you into 'JUNKER'... isn't that so?" | Para averiguar quiénes erais, las autoridades militares... os metieron en "JUNKER"... ¿o no?» |

![escena_d3_12.gif](../imagenes/escenas/escena_d3_12.gif)

| Imagen | Original | Ingl&eacute;s | Espa&ntilde;ol |
|---|---|---|---|
| 09731 | 「ちがうな・・・ そせいソウチは正ジョウに作動したよ。わたしはまちがいなく10年後にそせいした。 ギリアン，おまえたちよりもひとあし先にな・・・ | "Not so... The revival device worked properly. I most certainly revived after ten years. Gillian, one step ahead of you two... | «No... El aparato funcionó bien. Yo desperté, sin duda, a los diez años. Gillian, un paso por delante de vosotros... |
| 10076 | なにもかも予定どうりだった・・・ しかし，わたしの本当のたたかいはそれからだ。 とうしょの計画ではジェミーだけをそせい，2人でスナッチャーを完成させるつもりだった。 ギリアン，おまえだけを永えんにねむらせたまま」 | Everything went to plan... But my real battle came after that. The original plan was to revive only Jamie, and the two of us would complete the Snatchers. Leaving only you, Gillian, asleep forever." | Todo salió según lo previsto... Pero mi verdadera lucha empezó entonces. El plan de partida era despertar solo a Jamie y terminar juntos a los Snatchers. Dejándote solo a ti, Gillian, dormido para siempre.» |

![escena_d3_13.gif](../imagenes/escenas/escena_d3_13.gif)

| Imagen | Original | Ingl&eacute;s | Espa&ntilde;ol |
|---|---|---|---|
| 10309 | 「しかしできなかった。安らかにねむるジェミーのねがおを見ていると・・・ それに，とうじのわたしにはジェミーをせっとくするだけの力量もなかった。 | "But I couldn't. Looking at Jamie's sleeping face, so peaceful... Besides, the man I was then didn't have it in him to persuade Jamie. | «Pero no pude. Mirando la cara de Jamie, dormida tan tranquila... Además, el hombre que yo era entonces no tenía con qué convencer a Jamie. |
| 10615 | わたしのたてた計画はスナッチャーによる世界セイハ，そして，ジェミーとの生活だったのだ。 まだそのときではないとさとったわたしは，おまえらのポッドのタイマーを無ゲン大にセットした。 2度とめざめぬように・・・」 | The plan I had laid out was world conquest by the Snatchers, and a life with Jamie. Realising the time had not yet come, I set the timers of your pods to infinity. So that you would never wake again..." | El plan que había trazado era la conquista del mundo con los Snatchers, y una vida con Jamie. Al ver que aún no era el momento, puse los temporizadores de vuestras cápsulas en infinito. Para que no despertarais nunca...» |
| 10675 | 「くるっている・・・」 | "You're insane..." | «Estás loco...» |
| 10867 | 「それからの40年・・・・・わたしはひとり，あのくらくさみしいクレムリンの地下でスナッチャーの人工ヒフの開発にあけくれた。くる日もくる日も・・・ | "For the 40 years after that..... alone, in the dark, lonely depths under the Kremlin, I spent my days developing the Snatchers' artificial skin. Day after day... | «Durante los cuarenta años siguientes..... yo solo, en las entrañas oscuras y solitarias del Kremlin, me dediqué a desarrollar la piel artificial de los Snatchers. Día tras día... |
| 11189 | だれもおとずれるものもいない。日の光をみることもない。 あざやかなキセツをかんじることもない。 しかし，そばにはいつも安らかにねむるジェミーがいた。 わたしは40年間，ジェミーにかたりかけてきた。 あのくらいクレムリンの地下で・・・」 | No one ever visited. I never saw daylight. I never felt the vivid seasons. But beside me was always Jamie, sleeping peacefully. For 40 years I talked to Jamie. In the dark depths under the Kremlin..." | Nadie venía nunca. No veía la luz del día. No sentía el color de las estaciones. Pero a mi lado estaba siempre Jamie, durmiendo en paz. Durante cuarenta años le hablé a Jamie. En aquellas oscuras entrañas del Kremlin...» |
| 11259 | 「あまりにも・・・かなしすぎる」 | "It's just... too sad." | «Es demasiado... triste.» |

![escena_d3_14.gif](../imagenes/escenas/escena_d3_14.gif)

| Imagen | Original | Ingl&eacute;s | Espa&ntilde;ol |
|---|---|---|---|
| 11320 | 「そして3年まえ，ついにわたしの研究は完成した。 わたしは手はじめにジェミーの生まれこきょうであるこのネオ・コウベ・シティーをサンプルとしてえらんだ。 スナッチャーのコウカをみるテストケースとして。 | "And three years ago my research was finally complete. To start with, I chose this Neo Kobe City, Jamie's birthplace, as a sample. As a test case to see how effective the Snatchers were. | «Y hace tres años mi investigación por fin estuvo terminada. Para empezar, elegí como muestra esta Neo Kobe City, la ciudad natal de Jamie. Como caso de prueba para ver la eficacia de los Snatchers. |
| 11347 | ネオ・コウベは，がい界からしゃだんされており，ミニ国家としてシミュレートするには好つごうだった。 『人シュのるつぼ』であったこともスナッチのさまざまなサンプルをえるサイテキジョウケンだった。 | Neo Kobe is cut off from the outside world, ideal for simulating a mini-state. Being a 'melting pot of races' also made it the perfect place to obtain all sorts of snatch samples. | Neo Kobe está aislada del exterior, ideal para simular un pequeño estado. Que fuera un "crisol de razas" también la hacía perfecta para conseguir muestras de todo tipo para suplantar. |
| 11362 | 又，にっぽんブンカそのものが『サイギ心』のつよいものであったことも理由の1つだ」 | Also, one reason was that Japanese culture itself is strongly marked by 'suspicion'." | Además, otra razón fue que la propia cultura japonesa está muy marcada por la "desconfianza".» |

![escena_d3_15.gif](../imagenes/escenas/escena_d3_15.gif)

| Imagen | Original | Ingl&eacute;s | Espa&ntilde;ol |
|---|---|---|---|
| 11593 | 「しかし・・・わたしのるすの間におまえたちは第15次タンサクタイに救ジョされた。 またしてもわたしのまえからジェミーはさっていった・・・ | "But... while I was away, you were rescued by the 15th Expedition. Once again Jamie went away from me... | «Pero... mientras yo no estaba, os rescató la 15.ª Expedición. Una vez más, Jamie se marchó de mi lado... |
| 11807 | シティーでのジッケンはおまえらも知ってのとうりみごとにセイコウしたよ。 人工ヒフのケッカンが発見されたものの，スナッチャーのコウカは予想を上まわるものだった。 | The experiment in the city, as you know, was a splendid success. Although a defect was found in the artificial skin, the Snatchers' effect exceeded expectations. | El experimento en la ciudad, como sabéis, fue un éxito rotundo. Aunque se descubrió un defecto en la piel artificial, el efecto de los Snatchers superó lo previsto. |
| 11952 | 人間とはもろいものだ。 いかにつよいシンライカンケイもほんの小さな『うたがい』によってくずれさってしまう。 | Humans are fragile. However strong a bond of trust may be, the tiniest 'doubt' makes it crumble away. | Los humanos son frágiles. Por fuerte que sea un lazo de confianza, la más pequeña "duda" lo hace pedazos. |
| 12205 | あのバイオロイド・パニックをおもいだしてみろ。 中世の『マジョがり』とかわりはしない。いくら科学ががシンポしようと・・・われわれ，人間は，うたがい・・・にくしみあい，そして殺しあう。 | Remember that bioroid panic. It's no different from the 'witch hunts' of the Middle Ages. However much science advances... we humans doubt... hate each other, and kill each other. | Acuérdate del pánico de los bioroides. No es distinto de la "caza de brujas" de la Edad Media. Por mucho que avance la ciencia... los humanos dudamos... nos odiamos, y nos matamos. |
| 12373 | スナッチャーはそれらをひきだすドウグにすぎない。 スナッチャーは殺人兵器でもなんでもない。人類の心をうつす，カガミなのだ」 | The Snatchers are nothing but a tool that draws it out. The Snatchers are not killing weapons or anything of the kind. They are a mirror that reflects the human heart." | Los Snatchers no son más que la herramienta que lo saca a la luz. Los Snatchers no son armas para matar ni nada parecido. Son un espejo que refleja el corazón humano.» |

![escena_d3_16.gif](../imagenes/escenas/escena_d3_16.gif)

| Imagen | Original | Ingl&eacute;s | Espa&ntilde;ol |
|---|---|---|---|
| 12501 | 「エリア・・・スナッチャーは人類のカガミであると同じにおまえの心そのものでもある!」 | "Elijah... just as the Snatchers are a mirror of humanity, they are also your own heart itself!" | «Elijah... ¡así como los Snatchers son un espejo de la humanidad, también son tu propio corazón!» |
| 12619 | 「・・・このわたしにセッキョウか? かわらんな・・・50年たっても・・・ | "...Lecturing me? You haven't changed... even after 50 years... | «...¿Me sermoneas a mí? No has cambiado... ni en cincuenta años... |
| 12817 | そのとうりかもしれん。わたしはスナッチャーをつかって，世界をてにいれようとした。 しかし，わたしも人間だ『ぎねん』というサイキンにおかされる人間なのだ。 | Perhaps you're right. I tried to take the world with the Snatchers. But I'm human too, a human infected by the germ called 'suspicion'. | Puede que tengas razón. Intenté hacerme con el mundo usando a los Snatchers. Pero yo también soy humano, un humano infectado por el germen llamado "sospecha". |
| 13080 | そのサイギ心がスナッチャーを生み，いまではその『ぎねん』にさいなまれている。 ギリアン，わたしは人間をしんじなかった。 スナッチャーも人間をしんじなかった。彼らの神であるこのわたしでさえも・・・」 | That suspicion gave birth to the Snatchers, and now I am tormented by that same 'suspicion'. Gillian, I did not trust humans. The Snatchers did not trust humans either. Not even me, their god..." | Esa desconfianza engendró a los Snatchers, y ahora esa misma "sospecha" me atormenta. Gillian, yo no confiaba en los humanos. Los Snatchers tampoco. Ni siquiera en mí, su dios...» |
| 13176 | 「まさか・・・・・ヤツらのコントロールがきかなくなっている?」 | "Don't tell me..... you've lost control of them?" | «No me digas que..... ¿ya no puedes controlarlos?» |
| 13330 | 「ギリアン・・・スナッチャーはもうわたしのイシではうごいてはいない。 彼ら自身の動きと目的で動いているのだ。 | "Gillian... the Snatchers no longer move by my will. They move by their own impulse and their own aims. | «Gillian... los Snatchers ya no se mueven por mi voluntad. Se mueven por su propio impulso y sus propios fines. |
| 13568 | わたしがここにカンキンされてもう長くなる。 彼らはわたしの『ぎねん』をかんじとり，自らの『ぎねん』をうちけそうとした。 彼らのなかにある『ぎねん』が，わたしそのものだったからだ」 | I've been imprisoned here a long time now. They sensed my 'suspicion' and tried to wipe out their own 'suspicion'. Because the 'suspicion' inside them was me myself." | Hace ya mucho que me tienen encerrado aquí. Notaron mi "sospecha" e intentaron borrar su propia "sospecha". Porque la "sospecha" que llevaban dentro era yo mismo.» |

![escena_d3_17.gif](../imagenes/escenas/escena_d3_17.gif)

| Imagen | Original | Ingl&eacute;s | Espa&ntilde;ol |
|---|---|---|---|
| 13700 | 「そしてボウソウした彼らの目的は全世界から『ぎねん』のめを排除すること」 | "And the aim of their runaway is to eliminate the seeds of 'suspicion' from the whole world." | «Y el fin de su descontrol es eliminar del mundo entero las semillas de la "sospecha".» |
| 13791 | 「人類みなごろし・・・ジェノサイド!!」 | "Wiping out humanity... genocide!!" | «Exterminar a la humanidad... ¡¡un genocidio!!» |
| 13979 | 「『ぎねん』から発生した彼らがいま，自らの『ぎねん』をとり除くために行動している。 いま進行している『レベル2』計画も彼らどくじの計画だ。 | "They, born of 'suspicion', are now acting to remove their own 'suspicion'. The 'Level 2' plan now under way is also their own plan. | «Ellos, nacidos de la "sospecha", actúan ahora para quitarse su propia "sospecha". El plan "Level 2" que está en marcha también es cosa suya. |
| 14212 | このヘヤのハンタイがわにあるバイオ研究所に彼らのブレインがいる。 彼らの『ぎねん』から生まれた・・・マスター・スナッチャーだ。 彼がすべての進攻計画をにぎっている。 | Their brain is in the bio laboratory on the other side of this room. Born of their 'suspicion'... the Master Snatcher. He holds every invasion plan in his hands. | Su cerebro está en el laboratorio biológico al otro lado de esta sala. Nacido de su "sospecha"... el Master Snatcher. Él tiene en sus manos todos los planes de invasión. |
| 14410 | シガイ線にもえいきょうされない，新しい人工ヒフのコンセプトを考えだしたのもそのマスターだ。 われわれでは考えもしない，ムキタイならではのリロンで人工ヒフを開発した。 | It was that Master who came up with the concept of the new artificial skin unaffected by ultraviolet light. He developed the artificial skin with a theory only an inorganic being could have, one we would never have thought of. | Fue ese Master quien ideó la nueva piel artificial a la que no le afecta el ultravioleta. La desarrolló con una teoría que solo se le ocurriría a un ser inorgánico, que a nosotros ni se nos habría pasado por la cabeza. |
| 14520 | これが完成すればヒフのイジョウで『ぎねん』にとらわれるヒツヨウはなくなる」 | Once this is complete, they will no longer need to be gripped by 'suspicion' because of skin defects." | Cuando esté acabada, ya no tendrán que vivir presos de la "sospecha" por los defectos de la piel.» |

![escena_d3_18.gif](../imagenes/escenas/escena_d3_18.gif)

| Imagen | Original | Ingl&eacute;s | Espa&ntilde;ol |
|---|---|---|---|
| 14750 | 「つまり人類が存在しなくなったとき，はじめて彼らの『ぎねん』がはれ，しんのヒューマン・ビーイングとなりえることができる。 それまで，彼らは全人類をスナッチしつづけるだろう」 | "In other words, only when humanity no longer exists will their 'suspicion' clear, and they will be able to become true human beings. Until then, they will go on snatching all of humanity." | «O sea, que solo cuando la humanidad deje de existir se disipará su "sospecha" y podrán convertirse en verdaderos seres humanos. Hasta entonces, seguirán suplantando a toda la humanidad.» |
| 14804 | 「ギリアン!!・・・いつまでこんなヤツにしゃべらせておくつもりだっ!!」 | "Gillian!!... How long are you going to let this guy talk!!" | «¡¡Gillian!!... ¡¡¿Hasta cuándo vas a dejar que este tipo hable?!!» |
| 14845 | 「ランダム・・・おちつけ」 | "Random... calm down." | «Random... tranquilo.» |
| 14896 | 「こんなおいぼれのたわごとに，つきあってるひまはねぇ!」 | "I've no time to listen to the drivel of an old wreck like this!" | «¡No tengo tiempo para las chocheces de un vejestorio como este!» |
| 14968 | 「?!・・・おまえはダレだっ!!」 | "?!... Who are you!!" | «¿¡!?... ¡¡¿Quién eres tú?!!» |
| 15039 | 「オレか・・・オレはペトロビッチ・マッドナーの息子，ランダム・ハジル!」 | "Me?... I'm the son of Petrovich Madnar, Random Hajile!" | «¿Yo?... ¡Soy el hijo de Petrovich Madnar, Random Hajile!» |
| 15192 | 「ペトロビッチの息子?・・・ランダム・ハジル? ・・・ランダム・ハジルか・・・ハハハァ」 | "Petrovich's son?... Random Hajile? ...Random Hajile, is it... hahaha" | «¿El hijo de Petrovich?... ¿Random Hajile? ...Random Hajile, ¿eh?... ja, ja, ja» |
| 15223 | 「なにがおかしい??」 | "What's so funny??" | «¿¿Qué tiene tanta gracia??» |
| 15276 | 「ハハハ・・・ハハハ」 | "Hahaha... hahaha" | «Ja, ja, ja... ja, ja, ja» |
| 15330 | 「ギリアン，このじいさん・・・アタマおかしいぜ」 | "Gillian, this old man... is off his head." | «Gillian, este viejo... está mal de la cabeza.» |
| 15389 | 「・・・そうかなるほど。ハァハァハ」 | "...I see, of course. Hahaha" | «...Ya veo, claro. Ja, ja, ja» |
| 15454 | 「エリア，どうした?」 | "Elijah, what is it?" | «Elijah, ¿qué pasa?» |
| 15572 | 「ギリアン，こいつもバイオロイドだ! 父のペトロビッチが作った」 | "Gillian, this one's a bioroid too! Made by my father Petrovich" | «¡Gillian, este también es un bioroide! Lo hizo mi padre, Petrovich» |
| 15605 | 「なんだとっ!」 | "What!" | «¡¿Qué?!» |
| 15663 | 「!!いいかげんなことをいうなっ!!オレは人間だっ!」 | "!! Don't talk nonsense!! I'm human!" | «¡¡No digas tonterías!! ¡Yo soy humano!» |
| 15744 | 「ギリアン，そいつのウデをみてみろっ!」 | "Gillian, look at his arm!" | «¡Gillian, mírale el brazo!» |

![escena_d3_19.gif](../imagenes/escenas/escena_d3_19.gif)

| Imagen | Original | Ingl&eacute;s | Espa&ntilde;ol |
|---|---|---|---|
| 15841 | 「・・・・ランダム?・・・それは??」 | "....Random?... what's that??" | «....¿Random?... ¿¿y eso??» |
| 15917 | 「なんだ!これは??・・・うわぁ!!」 | "What! What is this??... Aaargh!!" | «¡¿Qué?! ¿¿Qué es esto??... ¡¡Aaah!!» |
| 15953 | 「ランダム・・・」 | "Random..." | «Random...» |
| 16003 | 「こんなバカなぁ!?・・・なにかのまちがいだっ!!」 | "This is ridiculous!?... There's some mistake!!" | «¡¿Esto es absurdo?!... ¡¡Tiene que ser un error!!» |
| 16068 | 「なんと・・・いままで知らなかったのか??」 | "What... you didn't know until now??" | «Vaya... ¿¿no lo sabías??» |
| 16183 | 「ギリアン，た，たすけてくれ!!オレは人間だっ! これはユメだ。ユメにちがいない!!」 | "Gillian, h-help me!! I'm human! This is a dream. It must be a dream!!" | «¡¡Gillian, a-ayúdame!! ¡Soy humano! Esto es un sueño. ¡¡Tiene que ser un sueño!!» |
| 16238 | 「ランダム，おまえほんとうに・・・」 | "Random, are you really..." | «Random, ¿de verdad eres...?» |
| 16321 | 「ウソだっ・・・オレには記憶もある・・・」 | "It's a lie... I have memories..." | «Es mentira... yo tengo recuerdos...» |

![escena_d3_20.gif](../imagenes/escenas/escena_d3_20.gif)

| Imagen | Original | Ingl&eacute;s | Espa&ntilde;ol |
|---|---|---|---|
| 16648 | 「ギリアン，こいつはわたしのコピーだ。 ペトロビッチがわたしににせて作ったロボットだ。 ヤツの記憶はわたしのものをうえつけているだけだ。 ・・・そうだな，5才のとき，ユウエンチでのりものによってはいたことがあるだろう」 | "Gillian, this one is my copy. A robot Petrovich made in my likeness. His memories are just mine, implanted. ...That's right, isn't it, when you were five you got sick on a ride at an amusement park and threw up." | «Gillian, este es mi copia. Un robot que Petrovich hizo a mi imagen. Sus recuerdos no son más que los míos, implantados. ...Así es, ¿no?, a los cinco años te mareaste en una atracción de un parque y vomitaste.» |
| 16989 | 「そのようだな・・・ RANDAM・HAJILE『ランダム・ハジル』。 ELIJAH・MADNAR『エリア・マッドナー』のさかさよみ。 | "So it seems... RANDAM HAJILE, 'Random Hajile'. ELIJAH MADNAR, 'Elijah Madnar', read backwards. | «Eso parece... RANDAM HAJILE, "Random Hajile". ELIJAH MADNAR, "Elijah Madnar", leído al revés. |
| 17158 | 父がわたしの計画を阻止するために，対スナッチャー用のバイオロイドを開発していた・・・ 父らしいな。あのおいぼれめ・・・ | My father was developing an anti-Snatcher bioroid to stop my plan... Just like him. That old fool... | Mi padre desarrollaba un bioroide contra los Snatchers para frenar mi plan... Muy suyo. Ese viejo... |
| 17359 | わたしはどうしても父をこえた科学者になりたかった。 子どものころから，わたしは父のせなかばかりをみてそだった。わたしは父をこえようとがんばった。 | More than anything I wanted to become a scientist who surpassed my father. Since I was a child I grew up looking only at my father's back. I strove to surpass him. | Más que nada quería ser un científico que superase a mi padre. Desde niño crecí mirando solo la espalda de mi padre. Me esforcé por superarlo. |
| 17585 | だが・・・わたしは40年かかってもケッカンのある人工ヒフしかつくれなかった。 父は，ペトロビッチ・マッドナーは本人もきづかないほど完ペキなバイオロイドを・・・ | But... even in 40 years I could only make a defective artificial skin. My father, Petrovich Madnar, made a bioroid so perfect that even he himself doesn't realise it... | Pero... ni en cuarenta años pude hacer más que una piel artificial con defectos. Mi padre, Petrovich Madnar, hizo un bioroide tan perfecto que ni él mismo se da cuenta... |
| 17673 | わたしのまけだ・・・わたしは父をこえることはできなかった」 | I have lost... I could not surpass my father." | He perdido... No pude superar a mi padre.» |

![escena_d3_21.gif](../imagenes/escenas/escena_d3_21.gif)

| Imagen | Original | Ingl&eacute;s | Espa&ntilde;ol |
|---|---|---|---|
| 17785 | 「ランダム・ハジル・・・エリア・マッドナー?? ・・・ウソだ・・・」 | "Random Hajile... Elijah Madnar?? ...It's a lie..." | «Random Hajile... ¿¿Elijah Madnar?? ...Es mentira...» |
| 17932 | 「ランダム・ハジルか・・・父がわたしの名を・・・ ジョウダンもクチにしなかったあの人が・・・」 | "Random Hajile, is it... my father, with my name... that man who never even cracked a joke..." | «Random Hajile, ¿eh?... mi padre, con mi nombre... aquel hombre que nunca soltaba ni una broma...» |
| 18193 | 「エリア!!・・・ペトロビッチがいっていた。 『おまえがどこにいようと，なにをしようと，おまえはわたしの息子だ。息子のおかしたツミはわたしのおかしたツミ。わたしはアクマから息子をとりかえさねばならん』とな」 | "Elijah!!... Petrovich said it. 'Wherever you are, whatever you do, you are my son. The sins my son has committed are sins I have committed. I must take my son back from the devil.'" | «¡¡Elijah!!... Petrovich lo dijo. "Estés donde estés, hagas lo que hagas, eres mi hijo. Los pecados que ha cometido mi hijo son pecados míos. Tengo que arrancar a mi hijo de las garras del diablo".» |
| 18529 | 「父が・・・そんなことを。 ・・・そのことばをもう少し早くききたかった。 ・・・わたしはつかれた。わたしは人をスナッチするつもりが，自分のたましいをアクマにスナッチされていたのかもしれない。 | "My father... said that. ...I wish I had heard those words a little sooner. ...I'm tired. I meant to snatch people, but perhaps my own soul was snatched by the devil. | «Mi padre... dijo eso. ...Ojalá hubiera oído esas palabras un poco antes. ...Estoy cansado. Yo quería suplantar a la gente, pero quizá fue mi propia alma la que me suplantó el diablo. |
| 18777 | ランダムよ，わたしのコピー。かなしむことはないっ。 わたしがいなければ，おまえは本物のエリア・マッドナーとなる。 肉体をもったマショウより，たましいをもったきかいのほうが生きるカチがある。 | Random, my copy. There's no need to grieve. Without me, you become the real Elijah Madnar. A machine with a soul is more worth living than a devil with a body. | Random, copia mía. No hay por qué estar triste. Sin mí, tú pasas a ser el verdadero Elijah Madnar. Una máquina con alma merece más vivir que un demonio de carne. |
| 18979 | いいか，うたがうではない。 しんじるものがすべて本物となる。 わたしのように人をうたがい，にくみ，さげすみ・・・」 | Listen, do not doubt. What you believe in all becomes real. Doubting people like me, hating them, despising them..." | Escucha, no dudes. Todo aquello en lo que creas se vuelve verdadero. Dudar de la gente como yo, odiarla, despreciarla...» |

![escena_d3_22.gif](../imagenes/escenas/escena_d3_22.gif)

| Imagen | Original | Ingl&eacute;s | Espa&ntilde;ol |
|---|---|---|---|
| 19096 | 「わたしのしんじたもの，それは・・・おのれのサイギ心」 | "What I believed in, that was... my own suspicion." | «En lo que yo creí, eso fue... mi propia desconfianza.» |
| 19146 | 「エリア・・・?」 | "Elijah...?" | «¿Elijah...?» |
| 19370 | 「ギリアン，ジェミーはおくの人工ヒフ研究所にとらわれている。 彼らは人工ヒフを完成させるまで，彼女には，てをださないはずだ。 いそげっ!!いまならまにあう。 | "Gillian, Jamie is held in the artificial skin laboratory at the back. They shouldn't lay a hand on her until the artificial skin is complete. Hurry!! You can still make it. | «Gillian, Jamie está presa en el laboratorio de piel artificial del fondo. No deberían tocarla hasta terminar la piel artificial. ¡¡Corre!! Aún llegas a tiempo. |
| 19456 | ジェミーにはギリアン，おまえが似合いだ。 | You're the one who suits Jamie, Gillian. | A Jamie quien le va eres tú, Gillian. |
| 19743 | ギリアン，いいか。『マスター・スナッチャー』は『ルシファーβ』を放出する。 あの『ルシファーα』の改良型だ。 中和ザイである，『L-エンジェル』がなければ人間には，たおせんぞっ! | Gillian, listen. The 'Master Snatcher' will release 'Lucifer-Beta'. An improved version of that 'Lucifer-Alpha'. Without the neutraliser, 'L-Angel', no human can defeat him! | Gillian, escucha. El "Master Snatcher" va a soltar el "Lucifer-Beta". Una versión mejorada de aquel "Lucifer-Alfa". ¡Sin el neutralizador, el "L-Angel", ningún humano puede vencerlo! |
| 19891 | 『L-エンジェル』はバイオ研究所にある。 わかったな，ギリアン・・・ | The 'L-Angel' is in the bio laboratory. Understood, Gillian... | El "L-Angel" está en el laboratorio biológico. ¿Entendido, Gillian...? |
| 20042 | ・・・これで，やっとねむれる・・・とうさん・・・・」 | ...Now, at last, I can sleep... Father...." | ...Ahora, por fin, podré dormir... Papá....» |
| 20122 | 「エリアっ!!」 | "Elijah!!" | «¡¡Elijah!!» |
| 20196 | 「・・・エリア・マッドナーは・・・死んでいます」 | "...Elijah Madnar is... dead." | «...Elijah Madnar está... muerto.» |

![escena_d3_23.gif](../imagenes/escenas/escena_d3_23.gif)

| Imagen | Original | Ingl&eacute;s | Espa&ntilde;ol |
|---|---|---|---|
| 20345 | 「ギリアン，いこう!!」 | "Gillian, let's go!!" | «¡¡Gillian, vamos!!» |
| 20399 | 「ランダム?・・・」 | "Random?..." | «¿Random?...» |
| 20566 | 「オレはランダム・ハジル。しがないバウンティ・ハンター そして・・・ペトロビッチの息子」 | "I'm Random Hajile. A lowly bounty hunter. And... Petrovich's son." | «Soy Random Hajile. Un cazarrecompensas de tres al cuarto. Y... el hijo de Petrovich.» |
| 20866 | 「・・・わかった，ランダム。 ジェミーをたすけにいこう。ただし，オレ1人で・・・ おまえはうでをケガしている。ブラスターももっていない。 ・・・キュウエンをよんできてくれ! オレたちだけではどうにもならん。 | "...All right, Random. Let's go and rescue Jamie. But I'll go alone... Your arm is hurt. You don't have a Blaster either. ...Go and call for reinforcements! We can't manage this on our own. | «...De acuerdo, Random. Vamos a rescatar a Jamie. Pero iré yo solo... Tienes el brazo herido. Y no llevas Blaster. ...¡Ve a pedir refuerzos! Nosotros solos no podemos. |
| 20985 | オレがしっぱいしたら・・・KSDFにれんらくしてくれ。 ここに核ミサイルを投下するようにな」 | If I fail... contact the KSDF. Tell them to drop a nuclear missile on this place." | Si fallo... avisa a la KSDF. Que lancen un misil nuclear sobre este sitio.» |
| 21045 | 「オレは命令されるのがきらいなんだぜ」 | "I hate being given orders, you know." | «Que a mí no me gusta que me den órdenes, ¿eh?» |
| 21126 | 「・・・じゃ，ほかの仕事をさがせ」 | "...Then find another job." | «...Pues búscate otro trabajo.» |

## El final

Motor 0x3B5E `al_final`: carga del disco 3 el programa `final_b` (carga_d3 0xD003). La despedida en el
aeropuerto, la frase de cierre y el rodillo de cr&eacute;ditos sobre el dibujo del equipo.


![final_00.gif](../imagenes/escenas/final_00.gif)

| Imagen | Original | Ingl&eacute;s | Espa&ntilde;ol |
|---|---|---|---|
| 00051 | 「第5空挺師団，搭乗完了・・・」 | "5th Airborne Division, boarding complete..." | «5.ª División Aerotransportada, embarque completado...» |
| 00062 | 「第7機動歩兵チーム，搭乗せよ!!」 | "7th Mobile Infantry Team, board!!" | «¡¡7.º Equipo de Infantería Móvil, embarquen!!» |
| 00074 | 「第17特殊工作チーム，搭乗いそげっ!!」 | "17th Special Operations Team, hurry aboard!!" | «¡¡17.º Equipo de Operaciones Especiales, embarquen, rápido!!» |
| 00084 | 「KSDF，Aチーム・・・・」 | "KSDF, A Team...." | «KSDF, equipo A....» |

![final_01.gif](../imagenes/escenas/final_01.gif)

| Imagen | Original | Ingl&eacute;s | Espa&ntilde;ol |
|---|---|---|---|
| 00188 | 「やっぱり，行くのね・・・・」 | "So you're going after all...." | «Así que te vas, al final....» |
| 00305 | 「俺たちにも責任はあるからな。それにクレムリンへ行けば，記憶がもどるかもしれない」 | "We bear responsibility too. And if I go to the Kremlin, my memory may come back." | «Nosotros también tenemos parte de culpa. Y si voy al Kremlin, puede que recupere la memoria.» |
| 00432 | 「記憶がもどれば今より，もっと・・・君を愛せる」 | "If my memory comes back, I can love you... even more than now." | «Si recupero la memoria, podré quererte... todavía más que ahora.» |
| 00474 | 「ギリアン・・・」 | "Gillian..." | «Gillian...» |
| 00582 | 「待っててくれ。クレムリンにのこっているスナッチャーをかいめつさせてくる」 | "Wait for me. I'm going to wipe out the Snatchers left in the Kremlin." | «Espérame. Voy a acabar con los Snatchers que quedan en el Kremlin.» |
| 00648 | 「待てないかもよ・・・ギリアン?」 | "Maybe I can't wait... Gillian?" | «A lo mejor no puedo esperar... ¿Gillian?» |
| 00694 | 「ジェミー??・・・」 | "Jamie??..." | «¿¿Jamie??...» |
| 00803 | 「うそ・・・おどろいた??・・・でも，わたし・・・」 | "Just kidding... surprised you?? ...but I..." | «Es broma... ¿¿te he asustado??... pero yo...» |
| 00889 | 「第13特殊班JUNKERの方は搭乗準備を急いで下さい」 | "Members of the 13th Special Unit, JUNKER, please hurry with boarding preparations." | «Los miembros de la 13.ª Unidad Especial, JUNKER, apresúrense a prepararse para embarcar.» |
| 00976 | 「あなたが帰ってくるのを・・・ハリーと二人で待ってるわ」 | "Harry and I... will be waiting for you to come back." | «Harry y yo... te esperaremos hasta que vuelvas.» |
| 01049 | 「?・・・ハリーの帽子か・・・」 | "?... Harry's cap..." | «¿?... La gorra de Harry...» |
| 01183 | 「ギリアン，わたしたち，今度こそ・・・うまくやれるわ。ウソの夫婦じゃなく，信じあえる関係に・・・」 | "Gillian, this time we... can make it work. Not a false couple, but people who trust each other..." | «Gillian, esta vez... lo haremos bien. No como un matrimonio de mentira, sino confiando el uno en el otro...» |
| 01243 | 「わかってる・・・ジェミー」 | "I know... Jamie." | «Lo sé... Jamie.» |
| 01285 | 「ギリアン・・・」 | "Gillian..." | «Gillian...» |
| 01335 | 「ジェミー・・・」 | "Jamie..." | «Jamie...» |
| 01395 | 「甘えるのは，帰ってからにしろっ!! JUNKER・・・」 | "Save the sweet talk for when you get back!! JUNKER..." | «¡¡Los mimos, para cuando vuelvas!! JUNKER...» |

![final_02.gif](../imagenes/escenas/final_02.gif)

| Imagen | Original | Ingl&eacute;s | Espa&ntilde;ol |
|---|---|---|---|
| 01457 | 「あなた?!」 | "You?!" | «¿¡Tú!?» |
| 01502 | 「・・・生きてたのか?!」 | "...You're alive?!" | «...¿¡Estás vivo!?» |
| 01563 | 「シベリア旅行もわるくないと思ってな・・・」 | "Thought a trip to Siberia wouldn't be so bad..." | «He pensado que un viaje a Siberia no estaría mal...» |
| 01628 | 「ランダム・・・また，こきつかうぞ・・・」 | "Random... I'll work you hard again..." | «Random... te voy a volver a explotar...» |
| 01690 | 「フム・・・原子炉のそうじより，たのしそうだ」 | "Hm... sounds more fun than cleaning a reactor." | «Mmm... parece más divertido que limpiar un reactor.» |

![final_03.gif](../imagenes/escenas/final_03.gif)

| Imagen | Original | Ingl&eacute;s | Espa&ntilde;ol |
|---|---|---|---|
| 01736 | 「第13特殊班，搭乗準備を急いで下さい」 | "13th Special Unit, please hurry with boarding preparations." | «13.ª Unidad Especial, apresúrense a prepararse para embarcar.» |
| 01743 | 「じゃあジェミー・・・いくよ」 | "Well, Jamie... I'm going." | «Bueno, Jamie... me voy.» |
| 01756 | 「二人とも，クリスマスまでには帰ってきてね。3人でお祝いしましょう」 | "Both of you, come back by Christmas. Let's celebrate, the three of us." | «Volved los dos antes de Navidad. Lo celebraremos los tres.» |
| 01763 | 「クリスマスか・・・」 | "Christmas..." | «Navidad...» |
| 01773 | 「・・・楽しい年末になりそうだ」 | "...Looks like it'll be a fun end of the year." | «...Parece que va a ser un fin de año divertido.» |

![final_04.gif](../imagenes/escenas/final_04.gif)

| Imagen | Original | Ingl&eacute;s | Espa&ntilde;ol |
|---|---|---|---|
| 01955 | うたがい。それはいつも闘争をうんできた / 本当の闘争は，人の心の中にあるのかも知れない / 今，闘争は始まったばかりである・・・ | Doubt. It has always given birth to conflict / The true conflict may lie in the human heart / Now, the conflict has only just begun... | La duda. Siempre ha engendrado la lucha / Puede que la verdadera lucha esté en el corazón humano / Ahora, la lucha no ha hecho más que empezar... |

![final_05.gif](../imagenes/escenas/final_05.gif)
