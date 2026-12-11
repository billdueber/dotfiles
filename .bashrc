# AI stuff 
export ORT_DYLIB_PATH=$(brew --prefix onnxruntime)/lib/libonnxruntime.dylib
export OLLAMA_CONTEXT_LENGTH=8192
export PATH="$PATH:/Users/dueberb/.lmstudio/bin"
export HF_TOKEN=`cat ~/devel/ai/ai/token_keys/hf`

alias g="glow -p"

# Language
export LC_ALL=en_US.UTF-8
export LANG=en_US.UTF-8
export LANGUAGE=en_US.UTF-8


# PATH
export PATH=/opt/homebrew/bin:$PATH

alias brewski='brew update && brew upgrade && brew upgrade brew-cask; brew cleanup; brew cask cleanup; brew doctor'


function exists () {
 command -v $1 >/dev/null 2>&1
}

if [ "$(type -t emacs)" = 'alias' ]; then
  unalias emacs
fi

if exists emacs; then
  export EDITOR="emacs"
elif exists jove; then
 export EDITOR="jove"
else
  export EDITOR="pico"
fi

# EDITOR
alias emacs=$EDITOR
export VISUAL=$EDITOR

# basic utils

if exists eza ; then
  alias ls='eza -F -h --git'
  alias ll='ls -F -l -h -r -sold --git'
else
  alias ls='/bin/ls -GFh'
  alias ll="/bin/ls -lhrt"
fi

alias gzip=pigz

alias df='df -H'
alias top='/usr/bin/top -o cpu -R'


# Get the nth line of a file or stdin

function line ()
{
    sed "${1}q;d" ${2:-/dev/stdin}
}

#### Utils ###

function chrome() {
   open -a "Google Chrome" "$1"
}

########## RUBY

alias bx='bundle exec'
alias rrg='rg -t ruby'


# git
alias tags="git tag -n1 -l --sort=taggerdate"

[ -f /opt/homebrew/etc/bash_completion.d ] && source /opt/homebrew/etc/bash_completion.d 


########## SSH

function tunnel() {

  machine=$1
  remote_port=$2
  intermediary=$3
  local_port=$4

  if [ -z $machine ]; then
     echo "Open a tunnel to another machine"
     echo "  tunnel server remote_port [intermediary] [local_port]"
     echo
     echo "By default, local_port == remote_port and intermediary == server"
     echo
     return
  fi

  if [ -z $local_port ]; then
     local_port=$remote_port
  fi

  if [ -z $intermediary ]; then
    intermediary=$machine
  fi

  ssh -L "${local_port}:${machine}:${remote_port}" -f -N $intermediary
}

[[ -f ~/.bash-preexec.sh ]] && source ~/.bash-preexec.sh


##### DOCKER / K8s

alias dc="docker compose"
alias k="kubectl"


export PATH="${PATH}:${KREW_ROOT:-$HOME/.krew}/bin"


###### FZF
_fzf_complete_git() {
  _fzf_complete -- "$@" < <(
    git --help -a | grep -E '^\s+' | awk '{print $1}'
  )
}

eval "$(fzf --bash)"

complete -F _fzf_complete_git -o default -o bashdefault git


export PATH=$PATH:$HOME/.local/bin

eval "$(/Users/dueberb/.local/bin/mise activate bash)"

# to try to get erlang to install

export KERL_CONFIGURE_OPTIONS="--disable-debug --disable-silent-rules --without-javac --enable-shared-zlib --enable-dynamic-ssl-lib --enable-threads --enable-kernel-poll --enable-wx --enable-webview --enable-darwin-64bit --enable-gettimeofday-as-os-system-time --with-ssl=/opt/homebrew/opt/openssl@3"
export CC="/usr/bin/clang -I$(brew --prefix unixodbc)/include" 
export LDFLAGS="-L$(brew --prefix unixodbc)/lib"



# jj

source <(jj util completion bash)


# Alias crap with better versions
alias cut=choose
alias diff=difft
alias df=duf
alias du="dust -irb"
alias find=fd

# Better file viewing

if exists bat; then
  alias less='bat --paging=always'
  export VIEWER='bat --paging=always'
fi

if exists inlyne; then
  alias md="inlyne $1"
fi


export NETHACKOPTIONS="!autopickup,align:neutral,boulder:0,dogname:Sparky,gender:f,pettype:dog,race:Human,role:Valkyrie,autodig:true"

# LLAMA


alias pandoc="pandoc --pdf-engine=typst"


# Rust
export PATH=$PATH:~/.cargo/bin


PATH=$HOME/bin:$HOME/.bun/bin:$PATH


###### Prompt and builtins

if exists starship; then
  eval "$(starship init bash)"
fi

if exists zoxide; then
  eval "$(zoxide init bash)"
fi

echo "All done"
# >>> lean-ctx agent aliases >>>
alias claude='LEAN_CTX_AGENT=1 BASH_ENV="$HOME/.bashenv" claude'
alias codebuddy='LEAN_CTX_AGENT=1 BASH_ENV="$HOME/.bashenv" codebuddy'
alias codex='LEAN_CTX_AGENT=1 BASH_ENV="$HOME/.bashenv" codex'
alias gemini='LEAN_CTX_AGENT=1 BASH_ENV="$HOME/.bashenv" gemini'
# <<< lean-ctx agent aliases <<<

# >>> lean-ctx proxy env >>>
# ANTHROPIC_BASE_URL omitted: Claude Pro/Max subscription authenticates against api.anthropic.com directly (set ANTHROPIC_API_KEY to route Claude through the proxy)
export OPENAI_BASE_URL="http://127.0.0.1:4444/v1"
export GEMINI_API_BASE_URL="http://127.0.0.1:4444"
# <<< lean-ctx proxy env <<<
# lean-ctx shell hook — begin
if [ -f "/Users/dueberb/.lean-ctx/shell-hook.bash" ]; then
. "/Users/dueberb/.lean-ctx/shell-hook.bash"
fi
# lean-ctx shell hook — end
export ENGRAM_URL=http://127.0.0.1:4318
