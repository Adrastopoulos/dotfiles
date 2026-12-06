if [[ -n $SSH_CONNECTION ]]; then
  export VISUAL=vim
else
  export VISUAL='zed --wait'
fi
