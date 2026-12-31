package nvim-pd nvim-plugins-pd vim-spell-de \
  {bash,cmake,dockerfile,eslint,lua,tailwindcss,typescript,yaml}-language-server \
  vscode-{css,html,json}-languageserver python-{lsp-server,black,isort} \
  clang jdtls nixd phpactor rust-analyzer shellcheck texlab \
  prettier prettier-plugin-{css-order,organize-imports,php,xml} \
  bibtex-tidy cmake-format dockerfmt google-java-format nixfmt-pd shfmt stylua

symlink -u res/nvim .config/nvim
symlink -u res/clangd .config/clangd
symlink -u res/latexindent.yaml .config/latexindent.yaml

write -au .config/dropin/env.sh << EOF
EDITOR="nvim"
MANPAGER="nvim +Man!"
EOF
