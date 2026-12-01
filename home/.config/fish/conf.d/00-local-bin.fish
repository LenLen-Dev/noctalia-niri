# 本地用户级工具目录（无需 root 安装的 lazygit / tectonic / magick / mmdc 等）
for d in $HOME/.local/bin $HOME/.local/share/npm-global/bin
    if test -d $d; and not contains -- $d $PATH
        set -gx PATH $d $PATH
    end
end
