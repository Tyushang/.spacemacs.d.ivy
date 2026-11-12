;; -*- mode: emacs-lisp -*-
;; This file is loaded by Spacemacs at startup.
;; It must be stored in your home directory.

(defun dotspacemacs/layers ()
  "Configuration Layers declaration.
You should not put any user code in this function besides modifying the variable
values."
  (setq-default
   ;; To solve:
   ;;     Found 3 orphan package(s) to delete... --> deleting doom-modeline... [3/3]
   ;; See https://emacs.stackexchange.com/questions/58566/how-to-use-doom-modeline-in-spacemacs
   dotspacemacs-mode-line-theme '(doom :separator-scale 1.5)
   ;; Base distribution to use. This is a layer contained in the directory
   ;; `+distribution'. For now available distributions are `spacemacs-base'
   ;; or `spacemacs'. (default 'spacemacs)
   dotspacemacs-distribution 'spacemacs

   ;; Lazy installation of layers (i.e. layers are installed only when a file
   ;; with a supported type is opened). Possible values are `all', `unused'
   ;; and `nil'. `unused' will lazy install only unused layers (i.e. layers
   ;; not listed in variable `dotspacemacs-configuration-layers'), `all' will
   ;; lazy install any layer that support lazy installation even the layers
   ;; listed in `dotspacemacs-configuration-layers'. `nil' disable the lazy
   ;; installation feature and you have to explicitly list a layer in the
   ;; variable `dotspacemacs-configuration-layers' to install it.
   ;; (default 'unused)
   dotspacemacs-enable-lazy-installation 'unused
   ;; If non-nil then Spacemacs will ask for confirmation before installing
   ;; a layer lazily. (default t)
   dotspacemacs-ask-for-lazy-installation t
   ;; If non-nil layers with lazy install support are lazy installed.
   ;; List of additional paths where to look for configuration layers.
   ;; Paths must have a trailing slash (i.e. `~/.mycontribs/')
   dotspacemacs-configuration-layer-path '()
   ;; List of configuration layers to load.
   dotspacemacs-configuration-layers
   '(html
     ;; autohotkey
     ;; html
     ;; python
     yaml
     ;; ----------------------------------------------------------------
     ;; Example of useful layers you may want to use right away.
     ;; Uncomment some layer names and press <SPC f e R> (Vim style) or
     ;; <M-m f e R> (Emacs style) to install them.
     ;; ----------------------------------------------------------------
     ivy
     ;; auto-completion
     ;; better-defaults
     ;; emacs-lisp
     ;; git
     markdown
     org
     ;; (shell :variables
     ;;        shell-default-height 30
     ;;        shell-default-position 'bottom)
     ;; spell-checking
     ;; syntax-checking
     ;; version-control

     ;; user added:
     (theming :variables
              theming-headings-same-size 'all)
     )
   ;; List of additional packages that will be installed without being
   ;; wrapped in a layer. If you need some configuration for these
   ;; packages, then consider creating a layer. You can also put the
   ;; configuration in `dotspacemacs/user-config'.
   dotspacemacs-additional-packages '(ivy-posframe
                                      imenu-list
                                      phi-rectangle
                                      vimrc-mode
                                      yaml-mode
                                      ;; edit-indirect
                                      json-mode
                                      org-elp
                                      org-fragtog
                                      fcitx
                                      pyim
                                      pyim-basedict
                                      powershell
                                      )
   ;; A list of packages that cannot be updated.
   dotspacemacs-frozen-packages '()
   ;; A list of packages that will not be installed and loaded.
   dotspacemacs-excluded-packages '()
   ;; Defines the behaviour of Spacemacs when installing packages.
   ;; Possible values are `used-only', `used-but-keep-unused' and `all'.
   ;; `used-only' installs only explicitly used packages and uninstall any
   ;; unused packages as well as their unused dependencies.
   ;; `used-but-keep-unused' installs only the used packages but won't uninstall
   ;; them if they become unused. `all' installs *all* packages supported by
   ;; Spacemacs and never uninstall them. (default is `used-only')
   dotspacemacs-install-packages 'used-only))

(defun dotspacemacs/init ()
  "Initialization function.
This function is called at the very startup of Spacemacs initialization
before layers configuration.
You should not put any user code in there besides modifying the variable
values."
  ;; This setq-default sexp is an exhaustive list of all the supported
  ;; spacemacs settings.
  (setq-default
   ;; If non nil ELPA repositories are contacted via HTTPS whenever it's
   ;; possible. Set it to nil if you have no way to use HTTPS in your
   ;; environment, otherwise it is strongly recommended to let it set to t.
   ;; This variable has no effect if Emacs is launched with the parameter
   ;; `--insecure' which forces the value of this variable to nil.
   ;; (default t)
   dotspacemacs-elpa-https t
   ;; Maximum allowed time in seconds to contact an ELPA repository.
   dotspacemacs-elpa-timeout 5
   ;; If non nil then spacemacs will check for updates at startup
   ;; when the current branch is not `develop'. Note that checking for
   ;; new versions works via git commands, thus it calls GitHub services
   ;; whenever you start Emacs. (default nil)
   dotspacemacs-check-for-update nil
   ;; If non-nil, a form that evaluates to a package directory. For example, to
   ;; use different package directories for different Emacs versions, set this
   ;; to `emacs-version'.
   dotspacemacs-elpa-subdirectory nil
   ;; One of `vim', `emacs' or `hybrid'.
   ;; `hybrid' is like `vim' except that `insert state' is replaced by the
   ;; `hybrid state' with `emacs' key bindings. The value can also be a list
   ;; with `:variables' keyword (similar to layers). Check the editing styles
   ;; section of the documentation for details on available variables.
   ;; (default 'vim)
   dotspacemacs-editing-style 'vim
   ;; If non nil output loading progress in `*Messages*' buffer. (default nil)
   ;; dotspacemacs-verbose-loading nil
   dotspacemacs-verbose-loading t

   ;; Specify the startup banner. Default value is `official', it displays
   ;; the official spacemacs logo. An integer value is the index of text
   ;; banner, `random' chooses a random text banner in `core/banners'
   ;; directory. A string value must be a path to an image format supported
   ;; by your Emacs build.
   ;; If the value is nil then no banner is displayed. (default 'official)
   ;; dotspacemacs-startup-banner 'official
   dotspacemacs-startup-banner 'random

   ;; List of items to show in startup buffer or an association list of
   ;; the form `(list-type . list-size)`. If nil then it is disabled.
   ;; Possible values for list-type are:
   ;; `recents' `bookmarks' `projects' `agenda' `todos'."
   ;; List sizes may be nil, in which case
   ;; `spacemacs-buffer-startup-lists-length' takes effect.
   dotspacemacs-startup-lists '((recents . 12)
                                (projects . 6))
   ;; True if the home buffer should respond to resize events.
   dotspacemacs-startup-buffer-responsive t
   ;; Default major mode of the scratch buffer (default `text-mode')
   dotspacemacs-scratch-mode 'text-mode
   ;; List of themes, the first of the list is loaded when spacemacs starts.
   ;; Press <SPC> T n to cycle to the next theme in the list (works great
   ;; with 2 themes variants, one dark and one light)
   dotspacemacs-themes '(
                         ;; Use `:location local', Or spacemacs will try to install the theme everytime at startup.
                         (vscode-dark-plus :location local)
                         spacemacs-dark
                         doom-dark+
                         )

   ;; If non nil the cursor color matches the state color in GUI Emacs.
   dotspacemacs-colorize-cursor-according-to-state t
   ;; Default font, or prioritized list of fonts. `powerline-scale' allows to
   ;; quickly tweak the mode-line size to make separators look not too crappy.
   dotspacemacs-default-font '("Sarasa Fixed SC"
                               :size 16
                               :weight normal
                               :width normal
                               ;; :powerline-scale 1.1
                               )

   ;; The leader key
   dotspacemacs-leader-key "SPC"
   ;; The key used for Emacs commands (M-x) (after pressing on the leader key).
   ;; (default "SPC")
   dotspacemacs-emacs-command-key "SPC"
   ;; The key used for Vim Ex commands (default ":")
   dotspacemacs-ex-command-key ":"
   ;; The leader key accessible in `emacs state' and `insert state'
   ;; (default "M-m"
   dotspacemacs-emacs-leader-key "M-m"
   ;; Major mode leader key is a shortcut key which is the equivalent of
   ;; pressing `<leader> m`. Set it to `nil` to disable it. (default ",")
   dotspacemacs-major-mode-leader-key ","
   ;; Major mode leader key accessible in `emacs state' and `insert state'.
   ;; (default "C-M-m")
   dotspacemacs-major-mode-emacs-leader-key "C-M-m"
   ;; These variables control whether separate commands are bound in the GUI to
   ;; the key pairs C-i, TAB and C-m, RET.
   ;; Setting it to a non-nil value, allows for separate commands under <C-i>
   ;; and TAB or <C-m> and RET.
   ;; In the terminal, these pairs are generally indistinguishable, so this only
   ;; works in the GUI. (default nil)
   dotspacemacs-distinguish-gui-tab nil
   ;; If non nil `Y' is remapped to `y$' in Evil states. (default nil)
   dotspacemacs-remap-Y-to-y$ nil
   ;; If non-nil, the shift mappings `<' and `>' retain visual state if used
   ;; there. (default t)
   dotspacemacs-retain-visual-state-on-shift t
   ;; If non-nil, J and K move lines up and down when in visual mode.
   ;; (default nil)
   dotspacemacs-visual-line-move-text nil
   ;; If non nil, inverse the meaning of `g' in `:substitute' Evil ex-command.
   ;; (default nil)
   dotspacemacs-ex-substitute-global nil
   ;; Name of the default layout (default "Default")
   dotspacemacs-default-layout-name "Default"
   ;; If non nil the default layout name is displayed in the mode-line.
   ;; (default nil)
   dotspacemacs-display-default-layout nil
   ;; If non nil then the last auto saved layouts are resume automatically upon
   ;; start. (default nil)
   dotspacemacs-auto-resume-layouts nil
   ;; Size (in MB) above which spacemacs will prompt to open the large file
   ;; literally to avoid performance issues. Opening a file literally means that
   ;; no major mode or minor modes are active. (default is 1)
   dotspacemacs-large-file-size 1
   ;; Location where to auto-save files. Possible values are `original' to
   ;; auto-save the file in-place, `cache' to auto-save the file to another
   ;; file stored in the cache directory and `nil' to disable auto-saving.
   ;; (default 'cache)
   dotspacemacs-auto-save-file-location 'cache
   ;; Maximum number of rollback slots to keep in the cache. (default 5)
   dotspacemacs-max-rollback-slots 5
   ;; If non nil, `helm' will try to minimize the space it uses. (default nil)
   dotspacemacs-helm-resize nil
   ;; if non nil, the helm header is hidden when there is only one source.
   ;; (default nil)
   dotspacemacs-helm-no-header nil
   ;; define the position to display `helm', options are `bottom', `top',
   ;; `left', or `right'. (default 'bottom)
   dotspacemacs-helm-position 'bottom
   ;; Controls fuzzy matching in helm. If set to `always', force fuzzy matching
   ;; in all non-asynchronous sources. If set to `source', preserve individual
   ;; source settings. Else, disable fuzzy matching in all sources.
   ;; (default 'always)
   dotspacemacs-helm-use-fuzzy 'always
   ;; If non nil the paste micro-state is enabled. When enabled pressing `p`
   ;; several times cycle between the kill ring content. (default nil)
   dotspacemacs-enable-paste-transient-state nil
   ;; Which-key delay in seconds. The which-key buffer is the popup listing
   ;; the commands bound to the current keystroke sequence. (default 0.4)
   dotspacemacs-which-key-delay 0.4
   ;; Which-key frame position. Possible values are `right', `bottom' and
   ;; `right-then-bottom'. right-then-bottom tries to display the frame to the
   ;; right; if there is insufficient space it displays it at the bottom.
   ;; (default 'bottom)
   dotspacemacs-which-key-position 'bottom
   ;; If non nil a progress bar is displayed when spacemacs is loading. This
   ;; may increase the boot time on some systems and emacs builds, set it to
   ;; nil to boost the loading time. (default t)
   dotspacemacs-loading-progress-bar t
   ;; If non nil the frame is fullscreen when Emacs starts up. (default nil)
   ;; (Emacs 24.4+ only)
   dotspacemacs-fullscreen-at-startup nil
   ;; If non nil `spacemacs/toggle-fullscreen' will not use native fullscreen.
   ;; Use to disable fullscreen animations in OSX. (default nil)
   dotspacemacs-fullscreen-use-non-native nil
   ;; If non nil the frame is maximized when Emacs starts up.
   ;; Takes effect only if `dotspacemacs-fullscreen-at-startup' is nil.
   ;; (default nil) (Emacs 24.4+ only)
   dotspacemacs-maximized-at-startup t
   ;; A value from the range (0..100), in increasing opacity, which describes
   ;; the transparency level of a frame when it's active or selected.
   ;; Transparency can be toggled through `toggle-transparency'. (default 90)
   dotspacemacs-active-transparency 90
   ;; A value from the range (0..100), in increasing opacity, which describes
   ;; the transparency level of a frame when it's inactive or deselected.
   ;; Transparency can be toggled through `toggle-transparency'. (default 90)
   dotspacemacs-inactive-transparency 90
   ;; If non nil show the titles of transient states. (default t)
   dotspacemacs-show-transient-state-title t
   ;; If non nil show the color guide hint for transient state keys. (default t)
   dotspacemacs-show-transient-state-color-guide t
   ;; If non nil unicode symbols are displayed in the mode line. (default t)
   dotspacemacs-mode-line-unicode-symbols t
   ;; If non nil smooth scrolling (native-scrolling) is enabled. Smooth
   ;; scrolling overrides the default behavior of Emacs which recenters point
   ;; when it reaches the top or bottom of the screen. (default t)
   dotspacemacs-smooth-scrolling t
   ;; Control line numbers activation.
   ;; If set to `t' or `relative' line numbers are turned on in all `prog-mode' and
   ;; `text-mode' derivatives. If set to `relative', line numbers are relative.
   ;; This variable can also be set to a property list for finer control:
   ;; '(:relative nil
   ;;   :disabled-for-modes dired-mode
   ;;                       doc-view-mode
   ;;                       markdown-mode
   ;;                       org-mode
   ;;                       pdf-view-mode
   ;;                       text-mode
   ;;   :size-limit-kb 1000)
   ;; (default nil)
   dotspacemacs-line-numbers nil
   ;; Code folding method. Possible values are `evil' and `origami'.
   ;; (default 'evil)
   dotspacemacs-folding-method 'evil
   ;; If non-nil smartparens-strict-mode will be enabled in programming modes.
   ;; (default nil)
   dotspacemacs-smartparens-strict-mode nil
   ;; If non-nil pressing the closing parenthesis `)' key in insert mode passes
   ;; over any automatically added closing parenthesis, bracket, quote, etc…
   ;; This can be temporary disabled by pressing `C-q' before `)'. (default nil)
   dotspacemacs-smart-closing-parenthesis nil
   ;; Select a scope to highlight delimiters. Possible values are `any',
   ;; `current', `all' or `nil'. Default is `all' (highlight any scope and
   ;; emphasis the current one). (default 'all)
   dotspacemacs-highlight-delimiters 'all
   ;; If non nil, advise quit functions to keep server open when quitting.
   ;; (default nil)
   dotspacemacs-persistent-server nil
   ;; List of search tool executable names. Spacemacs uses the first installed
   ;; tool of the list. Supported tools are `ag', `pt', `ack' and `grep'.
   ;; (default '("ag" "pt" "ack" "grep"))
   dotspacemacs-search-tools '("ag" "pt" "ack" "grep")
   ;; The default package repository used if no explicit repository has been
   ;; specified with an installed package.
   ;; Not used for now. (default nil)
   dotspacemacs-default-package-repository nil
   ;; Delete whitespace while saving buffer. Possible values are `all'
   ;; to aggressively delete empty line and long sequences of whitespace,
   ;; `trailing' to delete only the whitespace at end of lines, `changed'to
   ;; delete only whitespace for changed lines or `nil' to disable cleanup.
   ;; (default nil)
   dotspacemacs-whitespace-cleanup nil
   ))

(defun dotspacemacs/user-init ()
  "Initialization function for user code.
It is called immediately after `dotspacemacs/init', before layer configuration
executes.
 This function is mostly useful for variables that need to be set
before packages are loaded. If you are unsure, you should try in setting them in
`dotspacemacs/user-config' first."

  ;; ______________________________Set Proxy____________________________________
  ;; (setq url-gateway-method 'socks)
  ;; (setq socks-server '("Default server" "127.0.0.1" 1080 5))

  (setq url-proxy-services
        '(("https" . "127.0.0.1:12333")
          ("http"  . "127.0.0.1:12333")
          ;; socks not working, @see url-default-find-proxy-for-url
          ;; ("socks5" . "localhost:1080")
          ))
  ;; ___________________________Set ELPA Source_________________________________
  ;; 如果是 spacemacs/master 分支, 设置变量 configuration-layer--elpa-archives
  ;; 如果是 spacemacs/develop 分支, 使用 configuration-layer-elpa-archives 代替原来的 configuration-layer--elpa-archives （ -- 换成 - ）
  ;; 如果不是 spacemacs . 应该设置变量 package-archives
  (setq configuration-layer-elpa-archives
        '(
          ;; ;; 清华源: See https://mirrors.tuna.tsinghua.edu.cn/help/elpa/
          ;; ;; gnu 一般是必备的，其它的 elpa 中的包会依赖 gnu 中的包
          ;; ("gnu-cn"           . "http://mirrors.tuna.tsinghua.edu.cn/elpa/gnu/")
          ;; ;; nongnu 建议启用，类似于 melpa 但是 Emacs 官方维护的
          ;; ("nongnu-cn"        . "http://mirrors.tuna.tsinghua.edu.cn/elpa/nongnu/")
          ;; ;; melpa 滚动升级，收录了的包的数量最大
          ;; ("melpa-cn"         . "http://mirrors.tuna.tsinghua.edu.cn/elpa/melpa/")
          ;; ;; ;; org 仅仅为了 org-plus-contrib 这一个包，org 重度用户使用
          ;; ;; ("org-cn"           . "http://mirrors.tuna.tsinghua.edu.cn/elpa/org/")
          ;; ;; ;; stable-melpa 依据源码的 Tag （Git）升级，数量比 melpa 少，因为很多包作者根本不打 Tag
          ;; ;; ("stable-melpa-cn"  . "http://mirrors.tuna.tsinghua.edu.cn/elpa/stable-melpa/")

          ;; ;; 中国源: See https://elpamirror.emacs-china.org/
          ;; ("melpa-cn" . "http://1.15.88.122/melpa/")
          ;; ("gnu-cn"   . "http://1.15.88.122/gnu/")
          ;; ("org-cn"   . "http://1.15.88.122/org/")

          ;; ;; 腾讯源: See https://mirrors.tencent.com/help/elpa.html
          ;; ("melpa-cn" . "http://mirrors.cloud.tencent.com/elpa/melpa/")
          ;; ("gnu-cn"   . "http://mirrors.cloud.tencent.com/elpa/gnu/")
          ;; ("org-cn"   . "http://mirrors.cloud.tencent.com/elpa/org/")

          ;; 有些时候需要从官方源安装包, 否则安装的包会出一些莫名其妙的错误.
          ("melpa"  . "https://melpa.org/packages/")
          ("gnu"    . "https://elpa.gnu.org/packages/")
          ("nongnu" . "https://elpa.nongnu.org/nongnu/")
          ("org"    . "https://orgmode.org/elpa/")
        )
  )

  ;; ;; CANNOT put this line in dotspacemacs/usr-config ?  Use windows shortcut property `Start In' to set this value!
  ;; (setq default-directory "~/onedrive/code-snippets/")

  ;; My theme dir.
  (setq custom-theme-directory "~/.spacemacs.d/custom_themes")

  ;; Also, make sure fcitx-remote is in your PATH and exec-path. If not, use the following code in your init.el:
  (let ((fcitx-path "~/.emacs.d/bin"))
    (setenv "PATH" (concat fcitx-path ";" (getenv "PATH")))
    (add-to-list 'exec-path fcitx-path))

  ;; ;; Set python path.
  ;; (let ((python-path "C:\\Users\\frank\\anaconda3"))
  ;;   (setenv "PATH" (concat python-path ";" (getenv "PATH")))
  ;;   (add-to-list 'exec-path python-path))

  ;; To Fix: spacemacs 启动时显示：Package cl is deprecated
  (setq byte-compile-warnings '(cl-functions))

  ;; Use pandoc to convert markdown file.
  ;; You need to install pandoc first, then add path where pandoc.exe is located to env PATH.
  (setq markdown-command "pandoc")

  )  ;; ______________________________ End of user-init()

(defun dotspacemacs/user-config ()
  "Configuration function for user code.
This function is called at the very end of Spacemacs initialization after
layers configuration.
This is the place where most of your configurations should be done. Unless it is
explicitly specified that a variable should be set before a package is loaded,
you should place your code here."
  ;; ________________________________ setq _____________________________________
  ;; ____________________________ latex related
  ;; - set org-preview-latex-default-process to select default process, dvipng, dvisvgm or imagemagick;
  ;; - customize variable org-preview-latex-process-alist to adjust the size of latex fragments.
  (setq org-preview-latex-image-directory "~/cache/latex-image/")

  ;; See [在org-mode中，我该如何从HTML导出中删除“验证XHTML 1.0”消息？]https://dev59.com/CGUp5IYBdhLWcg3wrI3T
  (setq org-html-validation-link nil)

  ;; _____________________________ Config Bash _________________________________
  ;; 不能放在 user-init() 里面; 否则生成 .spacemacs.env 时, 会将 HOME=/c/home. 导致路径出错; FUCK!
  (setq shell-file-name "C:\\Program Files\\Git\\bin\\bash.exe")
  (setq explicit-shell-file-name shell-file-name)
  (setq explicit-bash.exe-args '("--login" "-i"))
  ;; 设置 GPG Program: epg-gpg-program
  (let ((dir "C:/Program Files/Git/usr/bin"))
    (add-to-list 'exec-path dir)
    (setenv "PATH" (concat dir ";" (getenv "PATH")))
    (setq epg-gpg-program (concat dir "/gpg.exe")))

  ;; ___________________________________________________________________________
  ;; - Set org-html-mathjax-options.path to "https://cdn.jsdelivr.net/npm/mathjax@3/es5/tex-mml-chtml.js".
  ;;    Origin path is an old version. This has been done by customization.
  ;; - Tell mathjax to include physics package when export to html.
  (setq org-html-head "
<link rel=\"stylesheet\" type=\"text/css\" href=\"./custom.css\">
<script type=\"text/javascript\">
    window.MathJax = {tex: {packages: {'[+]': ['base', 'physics']}}, loader: {load: ['[tex]/physics']}};
</script>
  ")

  ;; ____________________________
  (setq-default tab-width 4)
  (setq-default indent-tabs-mode nil)
  ;; ____________________________
  (setq-default scroll-margin 12)
  ;; ____________________________
  (setq org-descriptive-links nil)
  ;; ____________________________
  (setq default-input-method "TeX")
  ;; ____________________________
  ;; (setq org-image-actual-width '(500))

  ;; ___________________________________________________________________________
  ;; To Fix: the problem that ivy-switch-buffer can not distinguish same filename. not tested.
  ;; (require 'uniquify)
  ;; (setq uniquify-buffer-name-style 'forward)

  ;; (add-to-list 'load-path "~/.emacs.d/site-lisp/emacs-application-framework/")
  ;; (require 'eaf)
  ;; (require 'eaf-org-previewer)
  ;; (require 'eaf-markdown-previewer)

  ;; ____________________________ evil-normal 自动切换到英文输入法, See: https://github.com/cute-jumper/fcitx.el
  (use-package fcitx
    :ensure t)
  ;; Make sure the following comes before `(fcitx-aggressive-setup)'
  (setq fcitx-active-evil-states '(insert emacs hybrid)) ; if you use hybrid mode
  (fcitx-aggressive-setup)
  (fcitx-prefix-keys-add "M-m") ; M-m is common in Spacemacs
  ;; (setq fcitx-use-dbus t) ; uncomment if you're using Linux

  ;; ;; Copy from `fcitx-aggressive-setup'
  ;; ;; enable prefix-keys feature
  ;; (fcitx-prefix-keys-turn-off)
  ;; ;; enable read-* function support
  ;; (fcitx-read-funcs-turn-off)
  ;; ;; ;; enable evil-related features
  ;; ;; (fcitx-evil-turn-on)
  ;; ;; disable fcitx in minibuffer
  ;; (fcitx-aggressive-minibuffer-turn-off)
  ;; ;; enable org-speed-command support
  ;; (fcitx-org-speed-command-turn-off)

  ;; (setq fcitx-prefix-keys-polling-time 0.001)

  ;; ____________________________ use-package __________________________________

  ;; ;; ____________________________
  ;; (use-package vscode-dark-plus-theme
  ;;   :ensure t)
  ;; ____________________________ See: https://github.com/jschaf/powershell.el.git
  (use-package powershell
    :ensure t)
  ;; ____________________________
  (use-package vimrc-mode
    :ensure t
    :config
    (add-to-list 'auto-mode-alist '("\\.vim\\(rc\\)?\\'" . vimrc-mode))
    )
  ;; ____________________________
  (use-package json-mode
    :ensure t)
  ;; ____________________________ M-x package-install to install. don't know how diff with use-package.
  ;; (use-package edit-indirect :ensure t)
  ;; ____________________________
  (use-package yaml-mode
    :ensure t
    :config
    (add-to-list 'auto-mode-alist '("\\.yml\\'" . yaml-mode))
    )
  ;; ____________________________ See: https://github.com/zk-phi/phi-rectangle
  (use-package phi-rectangle :ensure t)
  ;; ____________________________ See: https://github.com/guanyilun/org-elp
  (use-package org-elp
    :config
    (setq org-elp-idle-time 0.5
          org-elp-split-fraction 0.25))
  ;; ____________________________ See: https://github.com/io12/org-fragtog
  (use-package org-fragtog
    :ensure t
    :config
    (add-hook 'org-mode-hook 'org-fragtog-mode)
    ;; WTF, org-fragtog-mode in markdown has BUG: Dead when enter "some text\n-"
    ;; (add-hook 'markdown-mode-hook 'org-fragtog-mode)
    )
  ;; ____________________________ See: https://github.com/bmag/imenu-list
  (use-package imenu-list
    :ensure t
    :bind (("C-\"" . imenu-list-smart-toggle))
    :bind (("<S-return>" . imenu-list-display-entry))
    :config
    (setq imenu-list-focus-after-activation t
          imenu-list-auto-resize nil)
    (imenu-list-smart-toggle)  ;; WTF!!! Toggle twice to let doom-modeline know!
    (imenu-list-smart-toggle)  ;; Otherwise, doom-modeline CANNOT render imenu-list's modeline.
    )
  ;; ____________________________ See: https://github.com/seagle0128/doom-modeline
  (use-package doom-modeline
    :ensure t
    :config
    (doom-modeline-mode 1)
    (setq doom-modeline-buffer-file-name-style 'truncate-upto-project)
    ;; How tall the mode-line should be (only respected in GUI Emacs).
    (setq doom-modeline-height 26)
    ;; How wide the mode-line bar should be (only respected in GUI Emacs).
    (setq doom-modeline-bar-width 1)  ;; 0 is INVALID!
    ;; Whether display icons in mode-line or not.
    (setq doom-modeline-icon t)
    ;; Whether display the icon for major mode. It respects `doom-modeline-icon'.
    (setq doom-modeline-major-mode-icon t)
    ;; Whether display color icons for `major-mode'. It respects
    ;; `doom-modeline-icon' and `all-the-icons-color-icons'.
    (setq doom-modeline-major-mode-color-icon t)
    ;; Whether display icons for buffer states. It respects `doom-modeline-icon'.
    (setq doom-modeline-buffer-state-icon t)
    ;; Whether display buffer modification icon. It respects `doom-modeline-icon'
    ;; and `doom-modeline-buffer-state-icon'.
    (setq doom-modeline-buffer-modification-icon t)
    ;; Whether display minor modes in mode-line or not.
    (setq doom-modeline-minor-modes nil)
    ;; :hook (after-init . doom-modeline-mode)  ;; CANNOT render imenu-list's modeline alone.
    )
  ;; ____________________________ See: https://github.com/tumashu/ivy-posframe
  (use-package ivy-posframe
    :ensure t
    :config
    (setq ivy-posframe-display-functions-alist '((t . ivy-posframe-display-at-window-center)))
    (ivy-posframe-mode 1)
    )
  ;; ____________________________ See: https://github.com/emacs-evil/evil-surround
  (use-package evil-surround
    :ensure t
    :config
    (global-evil-surround-mode 1))

  ;; ____________________________ key-bindings _________________________________
  (global-unset-key (kbd "C-SPC"))  ;; DONT response Ctrl+Space which is input-method switching.
  ;; Unbind C-m to RET. See https://emacs.stackexchange.com/questions/20240/how-to-distinguish-c-m-from-return
  ;; 在各种终端下, C-m / RET 都对应 ASCII control character "Carriage Return". emacs 终端也需要支持这种规范;
  ;; 这里使用 input-decode-map 将 C-m 区分开来. 命令详解:
  ;;   - input-decode-map: 一个特殊的键映射表，负责在按键被任何命令或键映射处理​​之前​​，对​​原始输入事件​​进行转换或解码。
  ;;   - [?\C-m]         : 一个向量，表示​​原始的按键输入​​。? 是字符读取语法，\C-m 代表 Ctrl-M 这个具体的组合键。
  ;;   - [C-m]           : 一个向量，表示​​解码后希望映射成的目标事件​​。这里的 C-m 是一个人工定义的、独特的事件类型，用于与 RET 区分开。
  ;; NOTE: 后面定义快键键请使用 <C-m> 来描述此事件. 如果 input-decode-map 方式遇到其他问题. 请使用 AHK 拦截 C-m.
  (define-key input-decode-map [?\C-m] [C-m])

  ;; All My(Comtom) Hotkeys are with prefix `C-m' , m for my.

  (global-set-key (kbd "C-;") 'org-time-stamp-inactive)  ; Follow excel convention;
  (global-set-key (kbd "<C-tab>") 'next-buffer)
  ;; (with-eval-after-load 'evil
  ;;   (define-key evil-motion-state-map (kbd "g l") 'evil-end-of-line)
  ;;   (define-key evil-motion-state-map (kbd "g h") 'evil-beginning-of-line)
  ;;   ;; (define-key evil-motion-state-map (kbd "<C-tab>") 'evil-next-buffer)
  ;;   )
  (evil-define-key '(normal insert visual) 'global (kbd "C-e") 'ivy-switch-buffer)  ; Follow eclipse convention.
  ;; ____________________________ Expand / Contract(Shrink) Region
  (global-set-key (kbd "M-P") 'er/expand-region)    ; Follow eclipse convention But substitute <Up> with p.
  (global-set-key (kbd "M-N") 'er/contract-region)  ; Follow eclipse convention But substitute <Donw> with n.
  ;; ____________________________ Goto Line
  (global-set-key (kbd "C-l") 'avy-goto-line)

  ;; ________________________________ HOOK _____________________________________
  (add-hook 'markdown-mode-hook
            (lambda ()
              (local-set-key (kbd "C-c C-x C-u") 'markdown-toggle-url-hiding)
              (local-set-key (kbd "C-c C-x C-l") 'org-latex-preview)
              (local-set-key (kbd "C-c C-x C-v") 'markdown-toggle-inline-images)
              ))

  ;; ________________________ Image Paste Function
  (defvar my/cmdproxy-path (or (executable-find "cmdproxy.exe")
                               (error "[ERROR] Could not find cmdproxy.exe in exec-path. Please check your Emacs installation and exec-path variable."))
    "函数 my/save-clipboard-image 必须用 cmdproxy.exe(shell-file-name 的默认值) 来调用 Powershell, 不能用 git bash 来调用, 否则会报错.")

  (defun my/save-clipboard-image (savepath)
    (let* ((shell-file-name my/cmdproxy-path))
      (let* ((command (format "powershell -command \"Add-Type -AssemblyName System.Windows.Forms;
            if ($([System.Windows.Forms.Clipboard]::ContainsImage())) {
                $image = [System.Windows.Forms.Clipboard]::GetImage();
                [System.Drawing.Bitmap]$image.Save('%s', [System.Drawing.Imaging.ImageFormat]::Png);
                if (Test-Path '%s') {
                    Write-Output '0'
                } else {
                    Write-Output '-2'
                }
            } else {
                Write-Output '-1'
            }\"" savepath savepath))
             (output (string-trim (shell-command-to-string command))))
        (cond
         ((string= output "0") (progn (message "Clipboard image saved as %s" savepath) 0))
         ((string= output "-1") (progn (message "No image in clipboard.") -1))
         ((string= output "-2") (progn (message "Write image error.") -2))
         (t (progn (message "Unknown error: %s" output) -3))))))

  (setq org-download-screenshot-method 'my/save-clipboard-image)

  (defun my/image-paste (basename)
    "Capture a screenshot from the clipboard and save it with the specified `basename'.
If `basename' is empty, generate a default name."

    (interactive "sEnter basename(without extension. Enter directly to auto generate): ")
    ;; 检查 org-download-image-dir 目录是否存在. Wait for user choice if NOT.
    (unless (file-exists-p org-download-image-dir)
      (if (y-or-n-p (format "Directory '%s' does not exist. Create it?" org-download-image-dir))
          (make-directory org-download-image-dir t)
        (error "Operation cancelled by user.")))

    ;; TODO: 输入的中文似乎是 GBK 编码, 读入程序后变成乱码
    (let* ((basename (if (string-empty-p basename) (format-time-string "%Y%m%d_%H%M%S") basename))
           (savepath (concat org-download-image-dir "/" basename ".png"))
           (result (my/save-clipboard-image savepath)))
      (cond ((= result 0)
             (insert "#+ATTR_HTML: :WIDTH \n") ;; 插入属性行
             (insert (concat "[[file:" savepath "]]")) ;; 插入图片链接
             (org-display-inline-images)))))

  (global-set-key (kbd "<C-m> i p") 'my/image-paste)        ;; <C-m> is My prefix, i for image, p for paste.
  (global-set-key (kbd "<C-m> i d") 'org-download-delete)   ;; <C-m> is My prefix, i for image, d for delete.


  ;; ____________________________ org-local-setup: 用于设置 org 文件的一些 local vars.
  (defun my/org-local-setup ()
    "Set up per-file Org settings for this file."
    (when buffer-file-name  ;; 如果 buffer-file-name 为 nil（比如临时 buffer）, 不加此判断 file-name-base 会报错.
      (setq-local org-download-image-dir
                  (concat (file-name-base buffer-file-name) ".assets"))
      (setq-local org-link-abbrev-alist
                  (cons `("this-file-assets" . ,(concat "file:./" (file-name-base buffer-file-name) ".assets/%s"))
                        org-link-abbrev-alist))))

  ;; ____________________________ PinYin Search
  ;; FUCK! DONT Use Tencent Source to install pyim / pyim-cregexp(请使用官方源安装). There's BUG. CANNOT WORK PROPERLY(也许版本不一样, 接口有变化).
  (use-package pyim :ensure t)
  (use-package pyim-cregexp
    :after pyim
    :commands (pyim-cregexp-build))

  (defvar my/pinyin-search-enabled          t    "是否启用拼音搜索功能。t 为启用，nil 为禁用。")
  (defvar my/pinyin-search-min-length       2    "首字母长度小于此值时不触发扩展。")
  (defvar my/pinyin-search-max-regex-length 8192 "生成正则超过该长度则放弃（防止卡顿）。")

  (defun my/toggle-pinyin-search ()
    "切换拼音搜索功能的启用状态。"
    (interactive)
    (setq my/pinyin-search-enabled (not my/pinyin-search-enabled))
    (message "拼音搜索功能已 %s" (if my/pinyin-search-enabled "启用" "禁用")))

  (defvar my/pinyin-search-cache (make-hash-table :test 'equal) "缓存：首字母 -> 展开后的正则。")
  (defun my/pinyin-search--build (abbr)
    "返回 abbr 的正则（使用缓存），超过 512 条时自动清空。"
    ;; 检查缓存大小, 超过限制则清空, 防止缓存无限增长.
    (when (>= (hash-table-count my/pinyin-search-cache) 512)
      (clrhash my/pinyin-search-cache)
      (message "[pinyin cache] cleared due to exceeding size limit"))
    ;; 若缓冲命中, 返回缓存结果; 否则返回 pyim-cregexp-build 生成的 regex
    (or (gethash abbr my/pinyin-search-cache)
        (let* ((regex (pyim-cregexp-build abbr t)))
          (when (> (length regex) my/pinyin-search-max-regex-length)
            (user-error "拼音展开正则过大（%d）: %s..." (length regex) (substring regex 0 120)))
          (puthash abbr regex my/pinyin-search-cache)
          regex)))

  (defun my/evil-ex-make-pattern--pinyin (orig string &optional whole case-fold)
    "带前缀的首字母拼音扩展。"
    ;; 如果满足条件, 生成拼音正则并返回, 否则使用 evil 自带正则.
    (if (and my/pinyin-search-enabled                           ;; 如果开启了拼音搜索功能
             (>= (length string) my/pinyin-search-min-length)   ;; 长度检查
             (string-match-p "\\`[a-z]+\\'" string))            ;; 纯小写检查
        ;; 满足条件时，返回与原始函数相同结构的列表 (list regex case-fold whole)
        (let* ((regex (my/pinyin-search--build string)))        ;; *核心代码*: 用 pyim 构建 regex: pattern 并返回 (list regex case-fold whole)
          ;; (message (propertize "[pinyin]" 'face '(:foreground "DarkGreen")))
          (list regex case-fold whole))                         ;; 似乎不需要显示调用 (funcall orig string whole case-fold)
      ;; pinyin-search 未开启 or 长度不满足 or 不是小写字母, 直接调用原始函数
      (funcall orig string whole case-fold)))

  (with-eval-after-load 'evil-ex
    (advice-add 'evil-ex-make-pattern :around #'my/evil-ex-make-pattern--pinyin))

  (global-set-key (kbd "<C-m> t p") #'my/toggle-pinyin-search)  ;; <C-m> is My prefix, t for toggle, p for pinyin-search.

  ;; ____________________________ Emphasis
  ;; The variable org-emphasis-alist is not defined until org-mode is loaded
  ;; See https://emacs.stackexchange.com/questions/44081/how-to-tweak-org-emphasis-alist-to-put-e-g-neon-yellow-over-bold-or-italic
  (add-to-list 'org-emphasis-alist
               '("*" (bold :foreground "LightGoldenrod1")))

)  ;; ______________________________ End of user-config()

;; Do not write anything past this comment. This is where Emacs will
;; auto-generate custom variable definitions.
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(Info-fontify-angle-bracketed-flag nil)
 '(ansi-color-names-vector
   ["#0a0814" "#f2241f" "#67b11d" "#b1951d" "#4f97d7" "#a31db1" "#28def0" "#b2b2b2"])
 '(desktop-save-mode nil)
 '(global-evil-vimish-fold-mode t)
 '(imenu-list-position 'left)
 '(imenu-list-size 0.2)
 '(markdown-fontify-code-blocks-natively t)
 '(org-adapt-indentation nil)
 '(org-cycle-emulate-tab nil)
 '(org-download-heading-lvl nil)
 '(org-download-image-dir "./error-global-org-download-image-dir")
 '(org-download-method 'directory)
 '(org-edit-src-content-indentation 0)
 '(org-file-apps
   '(("\\.docx?\\'" . "wps %s")
     (auto-mode . emacs)
     (directory . emacs)
     ("\\.mm\\'" . default)
     ("\\.x?html?\\'" . default)
     ("\\.pdf\\'" . default)))
 '(org-image-actual-width nil)
 '(org-list-indent-offset 2)
 '(package-selected-packages
   '(undo-tree queue spinner org-plus-contrib magit-section compat shrink-path fcitx org-fragtog org-elp web-mode tagedit slim-mode scss-mode sass-mode pug-mode haml-mode emmet-mode org-preview-html company yasnippet cdlatex json-mode dash-functional anaconda-mode pythonic evil-vimish-fold vimish-fold yaml-mode vimrc-mode phi-rectangle rectangle-utils edit-indirect auto-complete-auctex company-auctex auto-completion-auctex auctex doom-modeline ewal-doom-themes doom-acario-dark-theme doom-solarized-dark-theme doom-material-theme doom-dark+-theme doom-theme doom-themes-theme spaceline-all-the-icons all-the-icons org-category-capture alert log4e gntp markdown-mode magit-popup gitignore-mode magit git-commit with-editor transient ivy-posframe packed wgrep smex ivy-hydra counsel-projectile counsel swiper ivy yapfify ws-butler winum which-key volatile-highlights vi-tilde-fringe uuidgen use-package unfill toc-org spaceline smeargle restart-emacs rainbow-delimiters pyvenv pytest pyenv-mode py-isort popwin pip-requirements persp-mode pcre2el paradox orgit org-projectile org-present org-pomodoro org-mime org-download org-bullets open-junk-file neotree mwim move-text mmm-mode markdown-toc magit-gitflow macrostep lorem-ipsum live-py-mode linum-relative link-hint indent-guide imenu-list hy-mode hungry-delete htmlize hl-todo highlight-parentheses highlight-numbers highlight-indentation helm-themes helm-swoop helm-pydoc helm-projectile helm-mode-manager helm-make helm-gitignore helm-flx helm-descbinds helm-company helm-c-yasnippet helm-ag google-translate golden-ratio gnuplot gitconfig-mode gitattributes-mode git-timemachine git-messenger git-link gh-md fuzzy flx-ido fill-column-indicator fancy-battery eyebrowse expand-region exec-path-from-shell evil-visualstar evil-visual-mark-mode evil-unimpaired evil-tutor evil-surround evil-search-highlight-persist evil-numbers evil-nerd-commenter evil-mc evil-matchit evil-magit evil-lisp-state evil-indent-plus evil-iedit-state evil-exchange evil-escape evil-ediff evil-args evil-anzu eval-sexp-fu elisp-slime-nav dumb-jump diminish define-word cython-mode company-statistics company-anaconda column-enforce-mode cnfonts clean-aindent-mode auto-yasnippet auto-highlight-symbol auto-compile aggressive-indent adaptive-wrap ace-window ace-link ace-jump-helm-line ac-ispell))
 '(safe-local-variable-values
   '((org-image-actual-width quote
                             (400))
     (org-image-actual-width quote
                             (600))
     (eval setq-local org-download-image-dir
           (concat
            (file-name-base
             (buffer-file-name))
            ".assets"))))
 '(yaml-indent-offset 4))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(evil-search-highlight-persist-highlight-face ((t (:inherit lazy-highlight :background "LightGoldenrod2" :foreground "black"))))
 '(font-latex-sectioning-0-face ((t (:height 1.0))))
 '(font-latex-sectioning-1-face ((t (:height 1.0))))
 '(font-latex-sectioning-2-face ((t (:height 1.0))))
 '(font-latex-sectioning-3-face ((t (:height 1.0))))
 '(font-latex-sectioning-4-face ((t (:height 1.0))))
 '(font-latex-sectioning-5-face ((t (:height 1.0))))
 '(font-latex-slide-title-face ((t (:height 1.0))))
 '(hl-line ((t (:extend t :background "sienna4"))))
 '(hlt-regexp-level-1 ((t (:background "orange"))))
 '(info-title-1 ((t (:height 1.0))))
 '(info-title-2 ((t (:height 1.0))))
 '(info-title-3 ((t (:height 1.0))))
 '(info-title-4 ((t (:height 1.0))))
 '(isearch ((t nil)))
 '(markdown-blockquote-face ((t (:inherit font-lock-doc-face))))
 '(markdown-code-face ((t (:inherit fixed-pitch :family "Sarasa Fixed SC"))))
 '(markdown-header-face ((t (:height 1.0))))
 '(markdown-header-face-1 ((t (:height 1.0))))
 '(markdown-header-face-2 ((t (:height 1.0))))
 '(markdown-header-face-3 ((t (:height 1.0))))
 '(markdown-header-face-4 ((t (:height 1.0))))
 '(markdown-header-face-5 ((t (:height 1.0))))
 '(markdown-header-face-6 ((t (:height 1.0))))
 '(mode-line ((t (:background "#222226" :foreground "#b2b2b2" :box (:line-width 1 :color "#5d4d7a") :height 129 :foundry "yahei" :family "consolas"))))
 '(org-document-title ((t (:height 1.0))))
 '(org-level-1 ((t (:height 1.0))))
 '(org-level-2 ((t (:height 1.0))))
 '(org-level-3 ((t (:height 1.0))))
 '(org-level-4 ((t (:height 1.0))))
 '(org-level-5 ((t (:height 1.0))))
 '(org-level-6 ((t (:height 1.0))))
 '(org-level-7 ((t (:height 1.0))))
 '(org-level-8 ((t (:height 1.0)))))
(defun dotspacemacs/emacs-custom-settings ()
  "Emacs custom settings.
This is an auto-generated function, do not modify its content directly, use
Emacs customize menu instead.
This function is called at the very end of Spacemacs initialization."
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(Info-fontify-angle-bracketed-flag nil)
 '(ansi-color-names-vector
   ["#0a0814" "#f2241f" "#67b11d" "#b1951d" "#4f97d7" "#a31db1" "#28def0" "#b2b2b2"])
 '(custom-enabled-themes '(vscode-dark-plus))
 '(custom-safe-themes
   '("38c0c668d8ac3841cb9608522ca116067177c92feeabc6f002a27249976d7434" "badd1a5e20bd0c29f4fe863f3b480992c65ef1fa63951f59aa5d6b129a3f9c4c" "6adeb971e4d5fe32bee0d5b1302bc0dfd70d4b42bad61e1c346599a6dc9569b5" "aec7b55f2a13307a55517fdf08438863d694550565dee23181d2ebd973ebd6b8" "dccf4a8f1aaf5f24d2ab63af1aa75fd9d535c83377f8e26380162e888be0c6a9" "8c7e832be864674c220f9a9361c851917a93f921fedb7717b1b5ece47690c098" "e1f4f0158cd5a01a9d96f1f7cdcca8d6724d7d33267623cc433fe1c196848554" "75b2a02e1e0313742f548d43003fcdc45106553af7283fb5fad74359e07fe0e2" "8d3ef5ff6273f2a552152c7febc40eabca26bae05bd12bc85062e2dc224cde9a" "be84a2e5c70f991051d4aaf0f049fa11c172e5d784727e0b525565bb1533ec78" "02d422e5b99f54bd4516d4157060b874d14552fe613ea7047c4a5cfa1288cf4f" "7964b513f8a2bb14803e717e0ac0123f100fb92160dcf4a467f530868ebaae3e" "a44e2d1636a0114c5e407a748841f6723ed442dc3a0ed086542dc71b92a87aee" "631c52620e2953e744f2b56d102eae503017047fb43d65ce028e88ef5846ea3b" "b194290f97b32989529a03b315c769d03e64eed675b7f57500357d6cc8ae6f01" "c517e98fa036a0c21af481aadd2bdd6f44495be3d4ac2ce9d69201fcb2578533" "ab2cbf30ab758c5e936b527377d543ce4927001742f79519b62c45ba9dd9f55e" "3da4d7317a707d720dcc332565510fc5631d3637fe10b046b2373af705b6042b" "6395575116fccbcc921a7134c3da729795fdf018660e56d901514410a5ad9c26" default))
 '(debug-on-error nil)
 '(desktop-save-mode nil)
 '(dired-sidebar-display-alist '((side . right) (slot . -1)))
 '(global-evil-vimish-fold-mode t)
 '(imenu-list-position 'left)
 '(imenu-list-size 0.2)
 '(ls-lisp-use-insert-directory-program t)
 '(markdown-enable-math t)
 '(markdown-fontify-code-blocks-natively t)
 '(org-adapt-indentation nil)
 '(org-agenda-files nil)
 '(org-cycle-emulate-tab nil)
 '(org-download-heading-lvl nil)
 '(org-download-image-dir "./error-global-org-download-image-dir")
 '(org-download-method 'directory)
 '(org-edit-src-content-indentation 0)
 '(org-file-apps
   '(("\\.docx?\\'" . "wps %s")
     (auto-mode . emacs)
     (directory . emacs)
     ("\\.mm\\'" . default)
     ("\\.x?html?\\'" . default)
     ("\\.pdf\\'" . default)))
 '(org-html-mathjax-options
   '((path "https://cdn.jsdelivr.net/npm/mathjax@3/es5/tex-mml-chtml.js")
     (scale "100")
     (align "center")
     (font "TeX")
     (linebreaks "false")
     (autonumber "AMS")
     (indent "0em")
     (multlinewidth "85%")
     (tagindent ".8em")
     (tagside "right")))
 '(org-image-actual-width nil)
 '(org-list-indent-offset 2)
 '(org-preview-latex-process-alist
   '((dvipng :programs
             ("latex" "dvipng")
             :description "dvi > png" :message "you need to install the programs: latex and dvipng." :image-input-type "dvi" :image-output-type "png" :image-size-adjust
             (1.46 . 1.32)
             :latex-compiler
             ("latex -interaction nonstopmode -output-directory %o %f")
             :image-converter
             ("dvipng -D %D -T tight -o %O %f"))
     (dvisvgm :programs
              ("latex" "dvisvgm")
              :description "dvi > svg" :message "you need to install the programs: latex and dvisvgm." :image-input-type "dvi" :image-output-type "svg" :image-size-adjust
              (1.7 . 1.5)
              :latex-compiler
              ("latex -interaction nonstopmode -output-directory %o %f")
              :image-converter
              ("dvisvgm %f -n -b min -c %S -o %O"))
     (imagemagick :programs
                  ("latex" "convert")
                  :description "pdf > png" :message "you need to install the programs: latex and imagemagick." :image-input-type "pdf" :image-output-type "png" :image-size-adjust
                  (1.0 . 1.0)
                  :latex-compiler
                  ("pdflatex -interaction nonstopmode -output-directory %o %f")
                  :image-converter
                  ("convert -density %D -trim -antialias %f -quality 100 %O"))))
 '(org-startup-with-inline-images nil)
 '(package-selected-packages
   '(gnu-elpa-keyring-update add-node-modules-path company-web web-completion-data counsel-css flycheck pkg-info epl helm-css-scss helm helm-core impatient-mode simple-httpd prettier-js web-beautify undo-tree queue spinner magit-section compat shrink-path fcitx org-fragtog org-elp web-mode tagedit slim-mode scss-mode sass-mode pug-mode haml-mode emmet-mode org-preview-html company yasnippet cdlatex json-mode dash-functional anaconda-mode pythonic evil-vimish-fold vimish-fold yaml-mode vimrc-mode phi-rectangle rectangle-utils edit-indirect auto-complete-auctex company-auctex auto-completion-auctex auctex doom-modeline ewal-doom-themes doom-acario-dark-theme doom-solarized-dark-theme doom-material-theme doom-dark+-theme doom-theme doom-themes-theme spaceline-all-the-icons all-the-icons org-category-capture alert log4e gntp markdown-mode magit-popup gitignore-mode magit git-commit with-editor transient ivy-posframe packed wgrep smex ivy-hydra counsel-projectile counsel swiper ivy yapfify ws-butler winum which-key volatile-highlights vi-tilde-fringe uuidgen use-package unfill toc-org spaceline smeargle restart-emacs rainbow-delimiters pyvenv pytest pyenv-mode py-isort popwin pip-requirements persp-mode pcre2el paradox orgit org-projectile org-present org-pomodoro org-mime org-download org-bullets open-junk-file neotree mwim move-text mmm-mode markdown-toc magit-gitflow macrostep lorem-ipsum live-py-mode linum-relative link-hint indent-guide imenu-list hy-mode hungry-delete htmlize hl-todo highlight-parentheses highlight-numbers highlight-indentation helm-themes helm-swoop helm-pydoc helm-projectile helm-mode-manager helm-make helm-gitignore helm-flx helm-descbinds helm-company helm-c-yasnippet helm-ag google-translate golden-ratio gnuplot gitconfig-mode gitattributes-mode git-timemachine git-messenger git-link gh-md fuzzy flx-ido fill-column-indicator fancy-battery eyebrowse expand-region exec-path-from-shell evil-visualstar evil-visual-mark-mode evil-unimpaired evil-tutor evil-surround evil-search-highlight-persist evil-numbers evil-nerd-commenter evil-mc evil-matchit evil-magit evil-lisp-state evil-indent-plus evil-iedit-state evil-exchange evil-escape evil-ediff evil-args evil-anzu eval-sexp-fu elisp-slime-nav dumb-jump diminish define-word cython-mode company-statistics company-anaconda column-enforce-mode cnfonts clean-aindent-mode auto-yasnippet auto-highlight-symbol auto-compile aggressive-indent adaptive-wrap ace-window ace-link ace-jump-helm-line ac-ispell))
 '(safe-local-variable-values
   '((eval load-file
           (expand-file-name "log.el"
                             (file-name-directory
                              (or load-file-name buffer-file-name))))
     (eval progn
           (font-lock-add-keywords nil
                                   '(("\\<Buy\\>" 0
                                      '(:foreground "red" :weight bold)
                                      t))
                                   'append)
           (font-lock-add-keywords nil
                                   '(("\\<Sell\\>" 0
                                      '(:foreground "green" :weight bold)
                                      t))
                                   'append)
           (font-lock-add-keywords nil
                                   '((ek/match-pos-decimal 1 'pos-decimal-face t))
                                   'append)
           (font-lock-add-keywords nil
                                   '((ek/match-neg-dicimal 1 'neg-decimal-face t))
                                   'append)
           (font-lock-add-keywords nil
                                   '((ek/match-integer 1 'integer-face t))
                                   'append))
     (eval progn
           (font-lock-add-keywords nil
                                   '((ek/match-pos-decimal 1 'pos-decimal-face t))
                                   'append)
           (font-lock-add-keywords nil
                                   '((ek/match-neg-dicimal 1 'neg-decimal-face t))
                                   'append)
           (font-lock-add-keywords nil
                                   '((ek/match-integer 1 'integer-face t))
                                   'append)
           (font-lock-flush))
     (eval font-lock-add-keywords nil
           '(("\\(| [0-9-]+ | [0-9:]+ | [^|]+ | \\)B\\( |\\)" 3
              '(:foreground "red")
              prepend)
             ("\\(| [0-9-]+ | [0-9:]+ | [^|]+ | \\)S\\( |\\)" 3
              '(:foreground "green")
              prepend)))
     (org-image-actual-width quote
                             (400))
     (org-image-actual-width quote
                             (600))
     (eval setq-local org-download-image-dir
           (concat
            (file-name-base
             (buffer-file-name))
            ".assets"))))
 '(smtpmail-smtp-server "smtp.qq.com")
 '(smtpmail-smtp-service 25)
 '(warning-suppress-types '((use-package)))
 '(yaml-indent-offset 4))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(evil-search-highlight-persist-highlight-face ((t (:inherit lazy-highlight :background "LightGoldenrod2" :foreground "black"))))
 '(font-latex-sectioning-0-face ((t (:height 1.0))))
 '(font-latex-sectioning-1-face ((t (:height 1.0))))
 '(font-latex-sectioning-2-face ((t (:height 1.0))))
 '(font-latex-sectioning-3-face ((t (:height 1.0))))
 '(font-latex-sectioning-4-face ((t (:height 1.0))))
 '(font-latex-sectioning-5-face ((t (:height 1.0))))
 '(font-latex-slide-title-face ((t (:height 1.0))))
 '(hl-line ((t (:extend t :background "sienna4"))))
 '(hlt-regexp-level-1 ((t (:background "orange"))))
 '(info-title-1 ((t (:height 1.0))))
 '(info-title-2 ((t (:height 1.0))))
 '(info-title-3 ((t (:height 1.0))))
 '(info-title-4 ((t (:height 1.0))))
 '(isearch ((t nil)))
 '(lazy-highlight ((t (:background "light slate blue" :foreground "black"))))
 '(markdown-blockquote-face ((t (:inherit font-lock-doc-face))))
 '(markdown-code-face ((t (:inherit fixed-pitch :family "Sarasa Fixed SC"))))
 '(markdown-header-face ((t (:height 1.0))))
 '(markdown-header-face-1 ((t (:height 1.0))))
 '(markdown-header-face-2 ((t (:height 1.0))))
 '(markdown-header-face-3 ((t (:height 1.0))))
 '(markdown-header-face-4 ((t (:height 1.0))))
 '(markdown-header-face-5 ((t (:height 1.0))))
 '(markdown-header-face-6 ((t (:height 1.0))))
 '(mode-line ((t (:background "#222226" :foreground "#b2b2b2" :box (:line-width 1 :color "#5d4d7a") :height 129 :foundry "yahei" :family "consolas"))))
 '(org-document-title ((t (:height 1.0))))
 '(org-level-1 ((t (:height 1.0))))
 '(org-level-2 ((t (:height 1.0))))
 '(org-level-3 ((t (:height 1.0))))
 '(org-level-4 ((t (:height 1.0))))
 '(org-level-5 ((t (:height 1.0))))
 '(org-level-6 ((t (:height 1.0))))
 '(org-level-7 ((t (:height 1.0))))
 '(org-level-8 ((t (:height 1.0)))))
)
