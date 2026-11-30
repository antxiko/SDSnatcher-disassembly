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

## The rooms, by disk

Every phrase of every room script (`python tools/guiones.py textos NN`), in address order (the address of
the phrase in bank 12; those of room 0x3F, common to all, in 0x7000). The game's line breaks are `/` and every `▼` waits
for a key. `{nombre}` is where the game writes the player's name; the translations put Gillian. The game's font draws
工, 口 and 力 with the katakana エ, ロ and カ (エ場, 入ロ, 協カ), and the original column keeps them as drawn.
Hand translations, literal rather than adapted. Room *n* is the script loaded with area *n* of
[the maps](THE-MAPS.html).

- [Room 0x3F (common, always loaded)](THE-TEXTS-0.html): [3F](THE-TEXTS-0.html#room-3f)
- [Disk 1](THE-TEXTS-1.html): [00](THE-TEXTS-1.html#room-00), [01](THE-TEXTS-1.html#room-01), [02](THE-TEXTS-1.html#room-02), [03](THE-TEXTS-1.html#room-03), [04](THE-TEXTS-1.html#room-04), [0B](THE-TEXTS-1.html#room-0b), [0D](THE-TEXTS-1.html#room-0d), [17](THE-TEXTS-1.html#room-17), [20](THE-TEXTS-1.html#room-20), [21](THE-TEXTS-1.html#room-21), [22](THE-TEXTS-1.html#room-22), [23](THE-TEXTS-1.html#room-23), [24](THE-TEXTS-1.html#room-24), [25](THE-TEXTS-1.html#room-25), [26](THE-TEXTS-1.html#room-26)
- [Disk 2](THE-TEXTS-2.html): [05](THE-TEXTS-2.html#room-05), [06](THE-TEXTS-2.html#room-06), [07](THE-TEXTS-2.html#room-07), [08](THE-TEXTS-2.html#room-08), [09](THE-TEXTS-2.html#room-09), [0A](THE-TEXTS-2.html#room-0a), [0C](THE-TEXTS-2.html#room-0c), [0E](THE-TEXTS-2.html#room-0e), [18](THE-TEXTS-2.html#room-18), [27](THE-TEXTS-2.html#room-27), [28](THE-TEXTS-2.html#room-28), [2A](THE-TEXTS-2.html#room-2a)
- [Disk 3](THE-TEXTS-3.html): [0F](THE-TEXTS-3.html#room-0f), [10](THE-TEXTS-3.html#room-10), [11](THE-TEXTS-3.html#room-11), [13](THE-TEXTS-3.html#room-13), [14](THE-TEXTS-3.html#room-14), [15](THE-TEXTS-3.html#room-15), [19](THE-TEXTS-3.html#room-19), [1A](THE-TEXTS-3.html#room-1a)
