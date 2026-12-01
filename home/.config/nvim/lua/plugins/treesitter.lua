-- 文档渲染相关的 treesitter parser
--
-- snacks.image 在 Markdown 里渲染 LaTeX 公式时要解析 latex：
--   - 工具链：tectonic（已装，负责把公式编译成图片）
--   - parser：latex（本文件，负责在 buffer 里找到公式节点）
-- 少了 parser，即使装了 tectonic 也只会提示
-- "The `latex` treesitter parser is required to render LaTeX math expressions"。
--
-- snacks.image 在 docs 里渲染 SVG / HTML / Markdown 里的图片也要对应 parser：
-- css / scss / vue / svelte / typst 这些写在这里是为了让 snacks 的
-- "Missing Treesitter languages" 警告消失。
--
-- norg 例外：nvim-treesitter 主分支已不支持 norg，语言名写在这里会被跳过
-- （日志里提示 "skipping unsupported language: norg"），得手工编译：
--   git clone --depth 1 https://github.com/nvim-neorg/tree-sitter-norg /tmp/tsnorg
--   gcc -c -O2 -fPIC -I /tmp/tsnorg/src /tmp/tsnorg/src/parser.c -o /tmp/parser.o
--   g++ -c -O2 -fPIC -I /tmp/tsnorg/src /tmp/tsnorg/src/scanner.cc -o /tmp/scanner.o
--   g++ -shared /tmp/parser.o /tmp/scanner.o -o ~/.local/share/nvim/site/parser/norg.so
-- （已按此装好，:TSUpdate 不会动它）

return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts_extend = { "ensure_installed" },
    opts = { ensure_installed = { "latex", "css", "scss", "svelte", "typst", "vue" } },
  },
}
