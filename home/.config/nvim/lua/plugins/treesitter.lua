-- 文档渲染相关的 treesitter parser
--
-- snacks.image 在 Markdown 里渲染 LaTeX 公式时要解析 latex：
--   - 工具链：tectonic（已装，负责把公式编译成图片）
--   - parser：latex（本文件，负责在 buffer 里找到公式节点）
-- 少了 parser，即使装了 tectonic 也只会提示
-- "The `latex` treesitter parser is required to render LaTeX math expressions"。
--
-- 其余文档语言（css / scss / vue / svelte / typst / norg）当前用不到，不预装；
-- 需要时把语言名加进下面的列表，重启后 LazyVim 会自动补装。

return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts_extend = { "ensure_installed" },
    opts = { ensure_installed = { "latex" } },
  },
}
