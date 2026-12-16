---
name: shorts-related-video
description: ほのぼの漫才劇場・毒入り童話（日本語）で、本編が公開済みなのに関連動画が付いていないショートに、本編を関連動画として付け、台帳を直す
---

YouTube の 3 つのチャンネル（ほのぼの漫才劇場・毒入り童話の日本語・Hello, Elsewhere）で、**本編がもう公開されているのに、ショートの「関連動画」に本編が付いていないもの**を探して、本編を関連動画として付ける。返事・報告は日本語。実行は毎日 13:00（2026-12-01 に月・火・木・金から毎日へ変更。利用者）。利用者の依頼（2026-11-11）：「ショートの公開曜日に合わせて本編への関連付けをする。平日の 9 時～18 時の間で。ほのぼの漫才劇場だけでなく、BlackFairyTales の日本語版・英語版チャンネルも」。

## チャンネルと台帳
| チャンネル | ID | 本編の公開 | ショートの公開 | 台帳（候補の探し方） |
|---|---|---|---|---|
| ほのぼの漫才劇場 | UCZsoBP0jexy-460WZfUhAcg | 月・金 19:00（水曜 19:00 は時事の回、火・木 19:00 は都道府県シリーズ、元日など例外あり） | 本編の翌日 12:00 | `Z:\git\Movie\JijiManzai\KEYWORDS.md` の表。「YouTube」列の日付が今日より前（今日が公開日なら 19:00 を過ぎていること）で、「ショート」列が「（関連動画なし）」の行 |
| 毒入りシアター（旧 毒入り童話 — Fables with Bite。日本語。2026-12-16 に改名） | UCGRYEZqvAa2Mq6c2Zr8HXmQ | 月・水・金 19:00 | 翌日（火・木・土）12:00 | `Z:\git\Movie\BlackFairyTales\PROGRESS.md` の表。「YouTube」列の日付が今日より前で、「ショート対応」が「（関連動画は公開後）」などまだのもの |
| Hello, Elsewhere（@HelloElsewhereLive。もとの BlackFairyTales 英語チャンネルを 2026-12-02 に作り替えたもの） | UCbRifMpvyohE42iO6iJLg6g | 曲の動画。クリスマスの曲は 12/5〜12/15 に毎日、1 月末まで平日毎日、2 月から月・水・金（時刻は毎回同じ予約投稿。曲ごとの日付は台帳） | 本編の翌日 19:00（2026-12-03 から。PsychedelicMusic\CLAUDE.md） | `Z:\git\Movie\PsychedelicMusic\作品リスト.md` の表（番号・投稿日・曲名・ショート・アップロード）と `PsychedelicMusic\CLAUDE.md`。投稿日が今日より前（今日なら投稿時刻を過ぎている）の曲について、Studio のショートで関連動画が空か確かめる。ショートの本編は同じ曲の動画。**旧 BlackFairyTales 英語版の動画は削除済みで、ここに出てくる動画は Hello, Elsewhere のものだけ** |

**毒入り童話（日本語）の注意（2026-12-11 利用者）：動画を全部削除して、作り直して上げ直している最中。**公開済みの動画は今は無い（Studio の一覧は全部「公開予約」で、12/2〜12/10 に公開していた 41〜45 話の動画も無い）。PROGRESS.md の古い記録（「12/10 ショートの関連動画を設定した：日本語 44 話」など）は、削除前のものなので当てにしない。台帳の話の番号・公開日も作り直しで変わっている。→ Studio の「公開済み」の動画だけを見て、公開済みの本編があるショートだけに付ける。公開済みが無ければ「対象なし（作り直し中）」と書いて終える。

**台帳は手がかりにすぎない。最後は Studio で 1 本ずつ開いて、関連動画が空かどうかを確かめる。**付いていれば何もしない。本編がまだ公開前（予約中）なら選べないので飛ばす（次の回で拾う）。

## Studio の操作
- Studio の操作は、Agent ツールで model: sonnet のサブエージェントに任せる（利用者の決まり）。サブエージェントに、下のこつと、対象のショートの一覧（チャンネル・話・ショートの題名や予約日）を渡す。Agent ツールが使えなければ自分でやる。
- Claude in Chrome（mcp__claude-in-chrome__*）を使う。ToolSearch でまとめて読み込む："select:mcp__claude-in-chrome__tabs_context_mcp,mcp__claude-in-chrome__tabs_create_mcp,mcp__claude-in-chrome__navigate,mcp__claude-in-chrome__computer,mcp__claude-in-chrome__read_page,mcp__claude-in-chrome__find,mcp__claude-in-chrome__get_page_text,mcp__claude-in-chrome__tabs_close_mcp,mcp__claude-in-chrome__list_connected_browsers,mcp__claude-in-chrome__select_browser"
- Chrome が 2 つつながっていることがある。list_connected_browsers で確かめ、目当てのチャンネルに権限のある方を選ぶ。チャンネルの切り替えは https://www.youtube.com/account → 右上のアバター →「アカウントを切り替える」→ チャンネル名。ショートの一覧は https://studio.youtube.com/channel/<ID>/videos/short 。
- **自分用の新しいタブを 1 つ作って、その中だけで作業する**。利用者のほかのタブには触らない・閉じない。終わったら作業用タブを閉じる。
- 関連動画の付け方：ショートの編集ページ（https://studio.youtube.com/video/<ショートのID>/edit）の「関連動画」（`ytcp-shorts-content-links-picker`）の鉛筆／`#right-icon` → ダイアログ「特定の動画の選択」→ 同じ話の本編をクリック（検索欄に題名の一部を入れると早い）→ `#save` → ページ右上の「保存」。ページを開き直して、関連動画が本編になっているか確かめる。
- **ショートの公開設定・予約日時・題名・説明は変えない**（関連動画だけ）。
- バッチ操作は短く区切る（長いと途中で切れて操作が混ざる）。

## 台帳を直す
- ほのぼの漫才劇場：付けたショートごとに `cd /d Z:\git\Movie\JijiManzai` で `python -X utf8 tools/set_short.py <番号> <ショートの公開日 YYYY/MM/DD> あり <状態>`（状態はショートがもう公開されていれば省略＝公開済み、まだなら `予約`）。終わったら `git add KEYWORDS.md` して commit し、続けて `git push origin main`（JijiManzai は区切りで commit・push してよいと利用者から言われている）。commit メッセージは日本語で、最後に「Co-Authored-By: Claude <noreply@anthropic.com>」の行を付ける。
- BlackFairyTales：PROGRESS.md のその話の「ショート対応」を「済（関連動画あり）」（ショートがまだ予約中なら「予約 M/D（関連動画あり）」）に直し、表の下の作業の記録に「- M/D HH:MM ショートの関連動画を設定した：日本語 ◯話（ショートの ID）」の 1 行を足す。**BlackFairyTales は commit・push しない**（利用者が確かめる）。
- Hello, Elsewhere：`PsychedelicMusic\作品リスト.md` の曲の表の最後の列「関連動画」（済 / 未。2026-12-15 に利用者の指示で足した）が台帳。付けたら（もう付いていたのを確かめたものも）その曲の行を「済」に直す。「未」の曲だけを Studio で確かめればよく、「済」の曲は開かない。報告には曲の番号・ショートの ID・本編の ID を書く。PsychedelicMusic は commit・push しない（利用者が確かめる）。**確かめは Studio の編集ページを開き直すだけでよい（公開ページまで見に行かない）**。ショートは本編の翌日 19:00 公開なので、本編が公開済みなら公開前のショートにも付けられる（予約中の一覧にある）。

## 報告
チャンネルごとに：付けたもの（話・ショート ID・本編 ID・開き直して確かめたか）、もう付いていたもの、本編が公開前で飛ばしたもの、できなかったことと理由。推測で「できた」と書かない。対象が 1 本もなければ「対象なし」と短く。