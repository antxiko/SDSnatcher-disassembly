# The texts

The game is in Japanese: MSX kana plus kanji that every room brings already drawn (see
[Curiosities](CURIOSITIES.html)). The rooms' lines are inside their scripts; `tools/guiones.py` decodes them (945
lines) and `python tools/guiones.py textos NN` prints those of room NN, with `{nombre}` where the game puts the
player's name. The translations on this page are made by hand and are literal, not an adaptation.

## The opening

Read off the screen, recording the presentation in `tools/sds_run.py`.

| Original | Translation |
|---|---|
| 上昇気流にのった『ルシファーα』は 一気に東欧・ユーラシア大陸に広がり その80%がかいめつ | Carried by the rising air currents, "Lucifer-&alpha;" spread at once over Eastern Europe and the Eurasian continent, and wiped out 80% of it. |
| ・・・このとき，全世界の半分が死めつした・・・ | ...At that time, half of the world died... |
| しかしその半世紀後に 真のバイオ・ハザードが待ち受けていることを だれが予想しえたであろうか・・・ | But who could have foreseen that, half a century later, the true biohazard lay in wait...? |
| 真のバイオ・ハザード・・・ ガン細胞のように広がりむしばんでいく ナゾのバイオロイド・スナッチャー・・・・・ | The true biohazard... mysterious bioroids that spread and eat everything away like cancer cells: the Snatchers... |
| ギリアン・シード 推定 31才 | Gillian Seed, about 31 years old |
| 2039年6月 NATO軍中立領土調査隊により シベリア地下で コールド・スリープ中を 発見，ホゴされる。 | June 2039: a NATO survey team in neutral territory finds him in cold sleep underground in Siberia and takes him in. |
| 長期と予想される コールド・スリープの コウイ症のため 過去はふかいナゾに とざされている・・・ | Because of the after-effects of a cold sleep thought to have been long, his past is shut away in a deep mystery... |
| 3年ごの現在でも 記憶喪失は完治していない・・・ | Three years later, his amnesia is still not cured... |
| 2年6カ月の軍でのとくしゅくんれんの後 2042年12月20日<本日> ランナーとしてJUNKERにはいぞくされる. | After two and a half years of special training in the army, on 20 December 2042 (today) he is assigned to JUNKER as a Runner. |

## Room 00

The lines of room 00's script, in script order (the address is that of the line in bank 12). The game's line
breaks are shown as `/` and every `▼` waits for a key.

| Address | Original | Translation |
|---|---|---|
| 0x4648 | 「{nombre}、ここにあるのが『トライサイクル』だ。/ エリア間いどうは、このJUNKER専用車でおこなう。 ▼ オート・ドライブなので、行先をセレクトする/だけでいい。/ シティー内ならビデオフォンで、どこからでも/よぶことができる。 ▼ 。。。わかったな。では17さんばしへ向かおう!」 | "{nombre}, this here is the 'Tricycle'. Travel between areas is done in this JUNKER vehicle. &#9660; It drives itself, so you only have to select the destination. Inside the city you can call it from anywhere with the videophone. &#9660; ...Got it? Then let's head for pier 17!" |
| 0x4789 | 「{nombre}・・・はなしはきいたわ。/ なんていったらいいか・・・ ▼ でも、あの状況で、正当ぼうえいが/みとめられないのは、おかしいわ。 ▼ あきらめちゃダメよ、{nombre}。/あなたがしらべていた、あのきょうかいが、/スナッチャーと、かんけいがあるのは、/だれが見ても、明らかよ。 ▼ あなたが、スナッチャーのわなに、はめられたことを/はっきりと、させることができれば・・・/もういちど、JUNKERに、もどれるかも/しれないわ。 ▼ | "{nombre}... I heard what happened. I don't know what to say... &#9660; But it's wrong that self-defence isn't accepted, the way things were. &#9660; Don't give up, {nombre}. Anyone can see that the church you were investigating has something to do with the Snatchers. &#9660; If you can make it clear that you fell into a Snatcher trap... you might be able to go back to JUNKER. &#9660; |
| 0x4888 | {nombre}、あのきょうかいをもういちど、そうさ/しなおしましょう。/ そして、スナッチャーのしょうこをつかむのよ! ▼ ・・・そうね、そのままじゃダメだわね。/ 少しへんそうして、ぎ名をつかうといいわ。/ ・・・『ソリッド・スネーク』なんてどうかしら?/ ねっ? すてきな名前でしょ?」 ▼ | {nombre}, let's investigate that church again. And get proof of the Snatchers! &#9660; ...Well, not just as you are. You'd better disguise yourself a bit and use a false name. ...How about 'Solid Snake'? Hm? Nice name, isn't it?" &#9660; |
| 0x4933 | 「それから、おぼえておいてね。/ スナッチャーのメタル・クリーチャーに、会ったときは、/にげなきゃダメよ。/ 今のあなたじゃ、かち目はないもの・・・ ▼ 何もそうびしてなかったら、きっと早く走れるから、/ぜったい、にげきれるはずよ・・・/ ・・へんなきを、おこさないでね。 ▼ さあ、{nombre}。/トライサイクルで、きょうかいまでおくるわ。/はやくのって!/ ・・・それとも、わたしのそうじゅうがこわい? ▼ ふふ・・・大丈夫っ。/かならずJUNKERに、もどれるわ・・・」 ▼ | "And remember: if you meet one of the Snatchers' metal creatures, you have to run. As you are now, you don't stand a chance... &#9660; With nothing equipped you'll surely run faster, so you're bound to get away... Don't get any funny ideas. &#9660; Come on, {nombre}. I'll take you to the church in the Tricycle. Get in, quick! ...Or are you scared of my driving? &#9660; Heh... It'll be fine. You'll get back to JUNKER for sure..." &#9660; |
| 0x4A45 | 「はい・・・どちらさまですか・・・」 ▼ | "Yes...? Who is it...?" &#9660; |
| 0x4A67 | 「君はカトリーヌだね!?/ JUNKERの{nombre}・シードというものだ。/ きみのお父さんのことで来たんだ。/ ここをあけてくれないか?」 | "You're Catherine, right? I'm {nombre} Seed, from JUNKER. I've come about your father. Will you open up?" |
