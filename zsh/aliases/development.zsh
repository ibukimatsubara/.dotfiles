# Development tool aliases

# Editor
alias v='nvim'
alias vi='nvim'
alias vim='nvim'
alias vdf='nvim -d'  # diff mode
alias vr='nvim -R'  # readonly
alias vs='nvim -S'  # session

# tmux
alias t='tmux'
alias tn='tmux new -s'
alias tk='tmux kill-session -t'
alias tt='tmux a -t'
alias tl='tmux ls'
alias tks='tmux kill-server'
alias trn='tmux rename-session -t'
alias tw='tmux rename-window'
alias ts='tmux switch -t'

# Remote development
alias mh='mosh home -- tmux new-session -A -s dev'
alias mn='mosh home -- tmux new-session -s'
alias ml='ssh home tmux list-sessions'
alias mt='mosh home -- tmux attach-session -t'

# Python virtual environment
alias va='source .venv/bin/activate'
alias vd='deactivate'
alias vc='python3 -m venv .venv'

# Julia
alias j='julia'

# Singularity
alias sec='singularity exec --nv Singularity.sif'
alias sb='singularity build --fakeroot Singularity.def Singularity.sif'

# AtCoder
alias ac='(){acc new abc$1 -c all}'
alias at='(){oj t -c "python3 ./$1/main.py" -d ./$1/tests/}'
alias as='(){cd $1;acc s ./main.py -- --guess-python-interpreter pypy -w 0 -y;cd -}'

# AI Tools (dangerous mode)
if command -v kai-code >/dev/null 2>&1; then
  alias claudec='kai-code claude'
  alias codexc='kai-code codex'
else
  alias claudec='claude --dangerously-skip-permissions'
  alias codexc='codex -a never -s danger-full-access'
fi
alias agyc='agy --dangerously-skip-permissions'
alias dcode='dsh --profile dsh-tui'

# lazygit
alias lg='lazygit'
