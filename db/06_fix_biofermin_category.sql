-- =============================================================
-- 06_fix_biofermin_category.sql
-- 新ビオフェルミン（id 2）のカテゴリが空欄（NULL）なので、「整腸・下痢・便秘薬」を入れる
--
-- なぜ必要？
--   カテゴリボタンで薬を絞りこむとき、カテゴリが空欄の薬は、どのボタンを押しても出てこない。
--   見つけたきっかけ（2026-12-11）: カテゴリ名ごとの数を数えたら、NULL の行が1つあった。
--     select category, count(*) from medicines group by category order by category;
--     select id, name, category from medicines where category is null;   -- id 2 新ビオフェルミン
--   この空欄は書き忘れではなく、「分類が空でも画面がこわれないか」を確かめるテスト用に、わざと残していたもの
--   （app の docs/database-design.md に「null 対策のテスト用」と書いてあった）。
--   カテゴリで絞る機能を作ると、空欄の薬はどのボタンでも出てこなくなるので、本来の分類を入れることにした。
--   02_seed.sql のコメントでも「整腸・下痢・便秘薬（既存の新ビオフェルミン と合わせて4件）」としていた。
--   ※ 最初は「手で入れたときに書き忘れた」と推測していたが、まちがいだった（2026-12-11 に訂正）
--
-- 使い方: Supabase の SQL Editor に貼って Run
-- =============================================================

-- 「id が 2」で「カテゴリがまだ空欄」のときだけ書きかえる
-- （もし誰かが先に別のカテゴリを入れていたら、上書きしない）
update medicines
set category = '整腸・下痢・便秘薬'
where id = 2
  and category is null;

-- 確認用（Run したあと、1行ずつ貼って結果を見る）
-- select id, name, category from medicines where category is null;              -- 0件（Success. No rows returned）
-- select category, count(*) from medicines group by category order by category; -- 8行、整腸・下痢・便秘薬は4件
-- 確認（2026-12-11）: 上の2つとも、このとおりになった
--
-- 2回 Run しても大丈夫？
--   大丈夫。2回目は「カテゴリが空欄の id 2」がもういないので、0件を書きかえるだけ（エラーにはならない）。
