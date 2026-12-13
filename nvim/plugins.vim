" PLUGINS
"
" Install Vim Plug if not installed
let data_dir = has('nvim') ? stdpath('data') . '/site' : '$HOME/.vim'
" execute '!echo Data dir is ' . data_dir
" execute '!echo '.glob(data_dir . '/autoload/plug.vim')
if empty(glob(data_dir . '/autoload/plug.vim'))
  if !has('curl')
    execute '!echo "install curl first for plug download"'
  endif
  execute '!curl -fLo '.data_dir.'/autoload/plug.vim --create-dirs  https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
  " execute '!wget -P '.data_dir.'/autoload/plug.vim --no-clobber https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
  autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
else
  " Run PlugInstall if there are missing plugins
  autocmd VimEnter * if len(filter(values(g:plugs), '!isdirectory(v:val.dir)'))
    \| PlugInstall --sync | source $MYVIMRC
    \| endif

  if ! empty(glob(data_dir . '/autoload/plug.vim'))
    call plug#begin()
    runtime colorschemes.vim

    runtime tmux.vim
    "Plug 'ternjs/tern_for_vim', { 'do': 'npm install && npm install -g tern' }

    Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
    Plug 'junegunn/fzf.vim'
    vnoremap <Leader>/ y:Ag <C-R>=escape(@",'/\')<CR><CR>

    " Ag for normal search
    nnoremap <Leader>* :Ag <C-r><C-w><CR>

    Plug 'lervag/vimtex'
    Plug 'lepture/vim-jinja'

    Plug 'tpope/vim-commentary' "[5]
    Plug 'tpope/vim-surround' "[6]
    Plug 'tpope/vim-repeat' "supports vim-surround
    Plug 'tpope/vim-fugitive'
    nnoremap <leader>gb :Git blame<CR> 

    Plug 'tpope/vim-abolish'

    Plug 'slim-template/vim-slim' "[10]

    Plug 'sirtaj/vim-openscad' "[11]

    Plug 'unblevable/quick-scope' " [21]

    "Plug 'jiangmiao/auto-pairs' " [22]

    Plug 'Vimjas/vim-python-pep8-indent'

    Plug 'AlphaTechnolog/pywal.nvim', { 'as': 'pywal' }

    Plug 'mg979/vim-visual-multi', {'branch': 'master'} " [23]

    if has('nvim')
      " Plug '/neovim/nvim-lspconfig'
      " write in browser [26]
      " Plug 'subnut/nvim-ghost.nvim', {'do': ':call nvim_ghost#installer#install()'}       
      " augroup nvim_ghost_user_autocommands
      "     au User *.reddit.com set filetype=markdown
      "     au User *.stackoverflow.com set filetype=markdown
      "     au User *github.com set filetype=markdown
      "     au User intranet.lan.work-microwave.com set filetype=markdown
      " augroup END

      " let g:nvim_ghost_super_quiet = 1

      " [27]
      Plug 'glacambre/firenvim', { 'do': { _ -> firenvim#install(0) } }

      " Debuggers
      Plug 'mfussenegger/nvim-dap'
      Plug 'nvim-neotest/nvim-nio'
      Plug 'rcarriga/nvim-dap-ui'
      Plug 'jay-babu/mason-nvim-dap.nvim'
      Plug 'theHamsta/nvim-dap-virtual-text'

      Plug 'mfussenegger/nvim-dap-python'
    endif

    " [25]
    " if has('nvim')
    "   Plug 'Shougo/deoplete.nvim', { 'do': ':UpdateRemotePlugins' }
    " else
    "   Plug 'Shougo/deoplete.nvim'
    "   Plug 'roxma/nvim-yarp'
    "   Plug 'roxma/vim-hug-neovim-rpc'
    " endif

    " let g:deoplete#enable_at_startup = 1

    " Plug 'deoplete-plugins/deoplete-clang'
    " Plug 'dense-analysis/ale'

    " let g:ale_linters = {
    "     \ 'python': ['pylint'],
    "     \ 'vim': ['vint'],
    "     \ 'cpp': ['clang'],
    "     \ 'c': ['clang']
    " \}

    runtime coc.vim
    " " custom setting for clangformat
    " let g:neoformat_cpp_clangformat = {
    "     \ 'exe': 'clang-format',
    "     \ 'args': ['--style="{IndentWidth: 4}"']
    " \}
    " let g:neoformat_enabled_cpp = ['clangformat']
    " let g:neoformat_enabled_c = ['clangformat']

    " Plug 'norcalli/nvim-colorizer.lua'

    Plug 'selimacerbas/kitehost.nvim'
    Plug 'selimacerbas/mdkite.nvim'

    call plug#end()

  " nvim-colorizer
  " lua require 'colorizer'.setup()

  " Initialize plugin system
  " :PlugInstall
  endif

endif
