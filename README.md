# Neovim — config modular

Configuração própria, versionada e modular para Neovim 0.12+ no Windows.

## Pré-requisitos

- Neovim 0.12+
- Git
- ripgrep (`rg`)
- Node.js (para LSPs frontend via Mason)
- Java 21+ (para JDTLS — etapa 6)

Opcional na etapa 2 (Treesitter no Windows): `curl`, `tar`, compilador C, `tree-sitter-cli`.

## Instalação

```powershell
# Confirmar diretório de config
nvim --headless "+lua print(vim.fn.stdpath('config'))" +qa

# Clonar ou usar este repositório em %LOCALAPPDATA%\nvim
git clone <seu-repo> "$env:LOCALAPPDATA\nvim"

# Primeira execução — instala plugins via lazy.nvim
nvim
:Lazy sync
:Mason
:checkhealth
```

## Estrutura

```text
init.lua              → ordem de boot (sem lógica pesada)
lua/config/           → opções nativas, keymaps, autocmds, platform
lua/plugins/          → um arquivo por capacidade (lazy.nvim structured setup)
lsp/                  → config por servidor (API nativa vim.lsp.config)
after/ftplugin/       → ajustes por filetype
```

## Atalhos principais

| Prefixo | Domínio |
|---------|---------|
| `<leader>f` | Arquivos e navegação |
| `<leader>s` | Busca textual |
| `<leader>g` | Git |
| `<leader>c` | Código e LSP (só com LSP ativo) |
| `<leader>b` | Buffers |
| `<leader>t` | Testes (reservado) |
| `<leader>u` | Interface |

`<leader>` = Espaço

## LSP

Servidores habilitados por padrão: `lua_ls`, `vtsls`, `vue_ls`, `eslint`, `jsonls`, `yamlls`, `dockerls`.

`jdtls` fica desabilitado até a etapa 6 — descomente em `lua/plugins/lsp.lua`.

## Formatação

Centralizada em `conform.nvim`. O projeto manda: prettier, biome, eslint e `.editorconfig` têm prioridade sobre preferências pessoais.

## Ordem de implantação

1. Neovim, Git, ripgrep — validar PATH
2. Esta estrutura base
3. Navegação, busca, Git, Treesitter
4. Mason + LSP (Lua, TS, Vue, JSON, YAML)
5. Formatter + format-on-save
6. Java/JDTLS
7. Debug, testes, AI

## Windows

Ajustes isolados em `lua/config/platform.lua`. Valide antes de customizar:

```vim
:!git status
:!node -v
:!java -version
:checkhealth
```
