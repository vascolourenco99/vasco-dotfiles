# 🦾 dotfiles — V.A.S.C.O.

Configurações pessoais com tema **V.A.S.C.O.** (Virtual Assistant for System
Control & Operations) — estilo HUD holograma azul ciano.

## Conteúdo

| Ficheiro | Descrição |
|----------|-----------|
| `zsh/vasco.zsh-theme` | Tema zsh — prompt em 2 linhas estilo J.A.R.V.I.S. com relógio, git e cores ciano |

## Instalação

```sh
git clone git@github.com:vascolourenco99/dotfiles.git ~/code/dotfiles

# Copiar o tema do terminal
mkdir -p ~/.config/zsh
cp ~/code/dotfiles/zsh/vasco.zsh-theme ~/.config/zsh/

# Carregar no ~/.zshrc (adicionar esta linha):
echo 'source "$HOME/.config/zsh/vasco.zsh-theme"' >> ~/.zshrc
source ~/.zshrc
```

## O prompt

```
┌─[13:46:44]─ vasco@MacBook ── ~/code/dev  on ⎇ main ✓        V.A.S.C.O.◦online
└─● ⚡
```

- **Linha 1:** relógio · utilizador@máquina · caminho · branch git (✓ limpo / ✗ alterado)
- **Linha 2:** estado do último comando (🟢/🔴) · prompt
- **Direita:** `V.A.S.C.O.◦online`

## Personalizar cores

No topo de `zsh/vasco.zsh-theme`, muda os códigos de cor 256 (ex.: `J_CYAN='%F{51}'`).

## ⚠️ Segredos

Tokens e segredos vivem em `~/.zshrc.local` (no `.gitignore`, **nunca** versionado).
