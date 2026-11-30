# The texts: Room 0x3F (common, always loaded)

Every phrase of every room script (`python tools/guiones.py textos NN`), in address order (the address of
the phrase in bank 12; those of room 0x3F, common to all, in 0x7000). The game's line breaks are `/` and every `▼` waits
for a key. `{nombre}` is where the game writes the player's name; the translations put Gillian. The game's font draws
工, 口 and 力 with the katakana エ, ロ and カ (エ場, 入ロ, 協カ), and the original column keeps them as drawn.
Hand translations, literal rather than adapted. Room *n* is the script loaded with area *n* of
[the maps](THE-MAPS.html).

<a id="room-3f"></a>

## Room 0x3F (common, always loaded)

| Address | Original | English | Spanish |
|---|---|---|---|
| 77E5 | 「テキ・ダメージ、リポート」/  LIFE  STR  DEF  SPD  ACC/  {byte_CE90} {byte_CE94} {byte_CE93} {byte_CE91} {byte_CE92} | "Enemy damage report" / LIFE STR DEF SPD ACC / {byte_CE90} {byte_CE94} {byte_CE93} {byte_CE91} {byte_CE92} | «Informe de daño del enemigo» / LIFE STR DEF SPD ACC / {byte_CE90} {byte_CE94} {byte_CE93} {byte_CE91} {byte_CE92} |
| 7842 | 「けっか、レポート・・・ 以下のEXPを得ました」/ RANK  STR  DEF  SPD  GOLD/{byte_CEF2}{byte_CEF4}{byte_CEF6}{byte_CEF8} {byte_CEF0} | "Result report... you gained the following EXP" / RANK STR DEF SPD GOLD / {byte_CEF2}{byte_CEF4}{byte_CEF6}{byte_CEF8} {byte_CEF0} | «Informe del resultado... ha ganado esta EXP» / RANK STR DEF SPD GOLD / {byte_CEF2}{byte_CEF4}{byte_CEF6}{byte_CEF8} {byte_CEF0} |
| 789B | 「使えるブラスターが、ありません!」 | "There's no usable Blaster!" | «¡No hay ninguna Blaster que se pueda usar!» |
| 78BE | 「YOU DIE・・・・・」 | "YOU DIE....." | «YOU DIE.....» (HAS MUERTO) |
| 78DE | 「にげられません!!」 | "Can't escape!!" | «¡¡No se puede huir!!» |
| 78F9 | RANK、1 アップ | RANK up 1 | RANK sube 1 |
| 7910 | STR-LVL、1 アップ | STR-LVL up 1 | STR-LVL sube 1 |
| 792A | DEF-LVL、1 アップ | DEF-LVL up 1 | DEF-LVL sube 1 |
| 7944 | SPD-LVL、1 アップ | SPD-LVL up 1 | SPD-LVL sube 1 |
| 795E | 「ジャンカーズ・ハイ、使用します」 | "Using Junker's High" | «Uso Junker's High» |
| 7980 | 「敵のデータがありません・・・」 | "No data on the enemy..." | «No hay datos del enemigo...» |
| 79A1 | 「それは使用できません・・・」 | "That can't be used..." | «Eso no se puede usar...» |
| 79C0 | 「使用するひつようはありませんよ・・・」 | "There's no need to use it..." | «No hace falta usarlo...» |
| 79E3 | 「敵、仲間へのれんらく、失敗しました」 | "Enemy failed to contact its comrades" | «El enemigo no ha conseguido avisar a los suyos» |
| 7A05 | 「あっ! 敵、にげました!!!」 | "Ah! The enemy ran away!!!" | «¡Ah! ¡¡¡El enemigo ha huido!!!» |
| 7A2A | 「敵、ジバクしましたっ!!!」 | "The enemy self-destructed!!!" | «¡¡¡El enemigo se ha autodestruido!!!» |
| 7A50 | 「敵はマヒしています!」 | "The enemy is paralysed!" | «¡El enemigo está paralizado!» |
| 7A6B | 「ネットです!からまってうごけません!!」 ▼ | "A net! We're tangled and can't move!!" ▼ | «¡Una red! ¡¡Nos hemos enredado y no podemos movernos!!» ▼ |
| 7A93 | 「ネットからぬけでました!!」 | "We got out of the net!!" | «¡¡Hemos salido de la red!!» |
| 7AB2 | 「バイオ兵器!/・・・ジャンカーズ・ハイが使えなくまりました!!」 ▼ | "A bio-weapon! / ...Junker's High can't be used any more!!" ▼ | «¡Un arma biológica! / ...¡¡Ya no se puede usar Junker's High!!» ▼ |
| 7B2A | 「パラライザー!!/・・・マヒしました!!」 ▼ | "Paralyser!! / ...We're paralysed!!" ▼ | «¡¡Paralizador!! / ...¡¡Estamos paralizados!!» ▼ |
| 7B57 | 「ジャイロ注入します・・・」 | "Injecting Gyro..." | «Inyecto Gyro...» |
| 7B75 | 「マヒから回復しました!」 | "Recovered from paralysis!" | «¡Recuperado de la parálisis!» |
| 7B8C | 「ニュートライザー使います・・・」 | "Using Neutraliser..." | «Uso el Neutralizador...» |
| 7BAD | 「ドクは中和されました」 | "The poison has been neutralised" | «El veneno se ha neutralizado» |
| 7BC6 | 「{nombre}!!!」/「Z Z Z ・・・」 | "Gillian!!!" / "Z Z Z..." | «¡¡¡Gillian!!!» / «Z Z Z...» |
| 7BF3 | 「バイオ兵器かんせん中・・・/ジャンカーズ・ハイの効果は得られません!」 ▼ | "Infected by a bio-weapon... / Junker's High has no effect!" ▼ | «Infectado por un arma biológica... / ¡Junker's High no hace efecto!» ▼ |
| 7C2A | 「ゲンカク弾です!!」 | "Hallucination rounds!!" | «¡¡Balas alucinógenas!!» |
| 7C47 | 「あたまが・・・クラクラする・・・」 | "My head... is spinning..." | «La cabeza... me da vueltas...» |
| 7C69 | 「ルシファーです!!」 | "It's Lucifer!!" | «¡¡Es el Lucifer!!» |
| 7C88 | 「ウッ・・・ダメだ!!」/「{nombre}!しっかりしてください!!」 | "Ugh... it's no good!!" / "Gillian! Pull yourself together!!" | «Ugh... ¡¡no puedo!!» / «¡Gillian! ¡¡Reacciona!!» |
| 7CC5 | 「Lエンジェル使用します!!」 | "Using L-Angel!!" | «¡¡Uso el L-Angel!!» |
| 7CE7 | 「なんだ・・・ランダムか?!/ あやうく死ぬところだった・・・」 | "What... Random?! / I nearly got killed..." | «¿Qué...? ¿¡Random!? / Por poco me matan...» |
| 7D20 | 「{nombre}か?/・・・おたがい気をつけようや、じゃあな・・・」 ▼ | "Gillian? / ...Let's both watch out, see you..." ▼ | «¿Gillian? / ...Tengamos cuidado los dos, hasta luego...» ▼ |
| 7D4E | 「・・・なんだ、またあんたか?」 ▼ | "...What, you again?" ▼ | «...¿Qué, otra vez tú?» ▼ |
| 7D6A | 「ランダム?・・・お前か?」 | "Random?... Is that you?" | «¿Random?... ¿Eres tú?» |
| 7D8E | 「なんだ、その格好は?!」 | "What's with that get-up?!" | «¿¡Qué pintas son esas!?» |
| 7DAE | 「これか・・・さむかったんで・・・/ いや!敵の目をあざむくためだ!!/ ・・・なんだ!その目は?」 | "This?... It was cold... / No! It's to fool the enemy!! / ...What! What's that look?" | «¿Esto?... Hacía frío... / ¡No! ¡¡Es para engañar al enemigo!! / ...¿¡Qué!? ¿Qué es esa mirada?» |
| 7DF6 | 「・・・まあいい、よくにあってるぜ。/ いつもの皮ジャンよりはな・・・」 ▼ | "...Never mind, it suits you. / Better than your usual leather jacket..." ▼ | «...Bueno, te queda bien. / Mejor que tu chupa de cuero de siempre...» ▼ |
| 7E2C | 「{nombre}、あいたかったわ!!/・・・やさしくころしてあげる」 ▼ | "Gillian, I missed you!! / ...I'll kill you gently" ▼ | «¡¡Gillian, tenía ganas de verte!! / ...Te mataré con dulzura» ▼ |
| 7E56 | 「バカなJUNKER!!/・・・ジェミーはここにはいないわ!」 ▼ | "Stupid JUNKER!! / ...Jamie isn't here!" ▼ | «¡¡JUNKER estúpido!! / ...¡Jamie no está aquí!» ▼ |
| 7E83 | 「シード君、ソウ査はすすんでいるか?!」 ▼ | "Seed, is the investigation progressing?!" ▼ | «Seed, ¿¡avanza la investigación!?» ▼ |
| 7EA4 | 「{nombre}、敵はシケン管をもっています!/ 注意して下さい!!」 ▼ | "Gillian, the enemy has a test tube! / Be careful!!" ▼ | «¡Gillian, el enemigo lleva un tubo de ensayo! / ¡¡Cuidado!!» ▼ |
| 7ED4 | 「うっっ!!」 | "Ugh!!" | «¡¡Ugh!!» |
| 7EE7 | 「いまだ! にげろ!!」 | "Now! Run!!" | «¡¡Ahora!! ¡¡Huye!!» |
| 7F07 | 「まったく、はがたちません!もうだめです!!」 | "We can't touch it at all! It's hopeless!!" | «¡No le hacemos nada! ¡¡No hay nada que hacer!!» |
| 7F38 | 「ん!! なんだ?!・・・サイセイしているぞ!!!」 | "Hm!! What?!... It's regenerating!!!" | «¡¡Mm!! ¿¡Qué!?... ¡¡¡Se está regenerando!!!» |
| 7F76 | 「使える武器が、ありません!!/ もうダメだめです! こいつには、かてません!!」 ▼ | "There's no usable weapon!! / It's hopeless! We can't beat this thing!!" ▼ | «¡¡No hay ningún arma que se pueda usar!! / ¡No hay nada que hacer! ¡¡A este no le podemos ganar!!» ▼ |
