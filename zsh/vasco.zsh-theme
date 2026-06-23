# ============================================================
#  V.A.S.C.O. — Tema zsh estilo HUD holograma (azul ciano)
#  Virtual Assistant for System Control & Operations
#  Carregado a partir do ~/.zshrc
# ============================================================

# --- Cores (256-color) ---------------------------------------
#  cyan brilhante = 51, cyan suave = 87, cyan profundo = 37
#  cinza HUD = 245, vermelho alerta = 196, verde ok = 84
typeset -g J_CYAN='%F{51}'
typeset -g J_SOFT='%F{87}'
typeset -g J_DEEP='%F{37}'
typeset -g J_GREY='%F{245}'
typeset -g J_RED='%F{196}'
typeset -g J_GREEN='%F{84}'
typeset -g J_GOLD='%F{220}'
typeset -g J_RST='%f'

# --- Git: símbolos e cores -----------------------------------
ZSH_THEME_GIT_PROMPT_PREFIX="${J_GREY} on ${J_SOFT}⎇ "
ZSH_THEME_GIT_PROMPT_SUFFIX="${J_RST}"
ZSH_THEME_GIT_PROMPT_DIRTY=" ${J_RED}✗"
ZSH_THEME_GIT_PROMPT_CLEAN=" ${J_GREEN}✓"

# --- Indicador de código de saída do último comando ----------
local j_exit="%(?:${J_GREEN}●:${J_RED}●)"

# --- Hora (atualiza a cada prompt) ---------------------------
local j_time="${J_DEEP}[%D{%H:%M:%S}]${J_RST}"

# --- Prompt em 2 linhas --------------------------------------
#  Linha 1:  ┌─[HH:MM:SS]─ user@host ── ~/caminho ── on ⎇ branch ✓
#  Linha 2:  └─⚡  (cursor aqui)
PROMPT='${J_DEEP}┌─${J_RST}${j_time}${J_GREY}─ ${J_SOFT}%n${J_GREY}@${J_SOFT}%m ${J_DEEP}──${J_RST} ${J_CYAN}%~${J_RST}$(git_prompt_info)
${J_DEEP}└─${J_RST}${j_exit} ${J_CYAN}⚡${J_RST} '

# --- Prompt do lado direito: estado do V.A.S.C.O. ------------
RPROMPT='${J_GREY}V.A.S.C.O.${J_DEEP}◦${J_CYAN}online${J_RST}'

# --- Prompt de continuação (linhas seguintes) ----------------
PROMPT2='${J_DEEP}└┄ ${J_CYAN}…${J_RST} '
