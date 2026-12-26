;; -*- lexical-binding: t; -*-
;; vim is bettern

(menu-bar-mode 0)
(scroll-bar-mode 0)
(tool-bar-mode 0)
(setq inhibit-startup-screen t)
(setq ring-bell-function 'ignore)
;; (load-theme 'deeper-blue t)

;; key bindings
;; TODO C-S-d to move text down
;; (keymap-global-set "C-=" 'text-scale-increase) ;; C-x c-= does the samee

;; notes
;; use c-x c-m-{0,+,=,-} for global text scale
;; take a look at icomplete-mode

;; Display/Text Display
(setq-default tab-width 4)
(setq auto-save-default nil)
(setq make-backup-files nil)

;;misc
(setq custom-file (locate-user-emacs-file "custom.el"))
(setq load-prefer-newer t) ;;if forgot to byte-compile-file after changing init
;; TODO do i need load-prefer-newer to early-init.el ??

;; experimental
(global-completion-preview-mode t)
;; these are not the defaults but stupid emacs docs figure them
(with-eval-after-load 'completion-preview
  (keymap-set completion-preview-active-mode-map "M-n" #'completion-preview-next-candidate)
  (keymap-set completion-preview-active-mode-map "M-p" #'completion-preview-prev-candidate))

(when (eq system-type 'windows-nt)
  (setq package-check-signature nil)  ;; disable gpg in win32
  (set-face-attribute 'default nil :family "Consolas" :height 110)
  (set-fontset-font	t 'emoji
					(font-spec :family "Segoe UI Emoji")
					nil 'prepend)
  ;; (set-face-attribute 'variable-pitch nil :family "Segoe UI")
  )

(setq speedbar-prefer-window t)
;; quiet https://github.com/vim/colorschemes/blob/master/colortemplate/quiet.colortemplate
(deftheme quiet)
(let ((fg "#dadada")
	  (bg "#181818")
	  (amber "#ffaf00")
	  (invis "#a8a8a8")
	  (dark8 "#707070")
	  (moblu "#5688af")
	  (burl4 "#8b7355")
	  (uiblu "#00afff")
	  (olive "#c0c000")
	  (uipin "#ff00af") ;;cool byte-compile-file complaining about unused var
	  (uteal "#00ffaf")
	  )
  (custom-theme-set-faces
   'quiet
   `(default ((t (:foreground ,fg :background ,bg))))
   `(isearch ((t (:foreground ,bg :background ,amber))))
   `(lazy-highlight ((t (:foreground ,bg :background ,uiblu))))
   `(region ((t (:foreground ,bg :background ,amber))))
   `(mode-line-active ((t (:foreground ,invis :background "#2c2c2c" :height 0.75 :weight bold)))) ;; TODO
   `(mode-line-inactive ((t (:foreground "#636363" :background "#222222" :weight normal))))
   `(vertical-border ((t (:foreground ,dark8 :background ,bg)))) ;; scroll-bar-mode
   ;; `(show-paren-match ((t (:foreground ,uipin :background ,bg :weight bold)))) ;; show-paren-mode slow af
   `(show-paren-mismatch ((t (:foreground ,fg :background ,uipin :weight bold))))

   ;; syntax groups
   `(elisp-shorthand-font-lock-face ((t (:inherit default))))
   `(font-lock-builtin-face ((t (:inherit default))))
   ;; `(font-lock-comment-face  ((t (:foreground ,dark8 :weight bold))))
   `(font-lock-comment-face  ((t (:foreground ,olive ))))
   `(font-lock-constant-face ((t (:inherit default))))
   `(font-lock-function-name-face ((t (:inherit default))))
   `(font-lock-keyword-face ((t (:inherit default))))
   `(font-lock-property-name-face ((t (:inherit default))))
   `(font-lock-string-face ((t (:foreground ,moblu))))
   `(font-lock-type-face ((t (:foreground ,burl4))))
   `(font-lock-variable-name-face ((t (:inherit default))))
   )
  ;; custom defined faces
  (defface todo-face
	`((t :foreground ,bg :background ,uteal :weight bold ))
	"face for wodo keywords."
	:group 'cman-face
	)
  )
(provide-theme 'quiet)
(enable-theme 'quiet)

;; global overrides
(set-face-background 'fringe (face-background 'default nil t))

;; (setq fancy-splash-image
;;       (expand-file-name "images/icons/hicolor/128x128/apps/emacs.png" data-directory))

;; cavemens
;; getting prefix key issues TODO
;; (keymap-global-set "( RET" "( RET RET ) C-p TAB")

;; Tree-sitter
(setopt treesit-enabled-modes t) ;; maps default major-modes to ts ones
;; can also enable specific modes by passing a quoted list instead of t
;; (setq treesit-enabled-modes '(c-ts-mode  c++-ts-mode  rust-ts-mode))
;; (mapc #'treesit-ensure-installed '(c cpp)) ;; needs a recipe TODO
(setq-default c-ts-indent-offset 4)
(setq-default html-ts-indent-offset 4)
;; TODO make indent-offset of ts-modes respect tab-width

;; plugins
;; TODO plugins are slowing down the gui launch

;; builtin
;; https://rahuljuliato.com/posts/markdown-ts-mode-emacs-31
(use-package markdown-ts-mode
  :ensure nil ;; builtin
  :mode ("\\.md\\'" "\\.mdx\\'" "\\.markdown\\'")
  :config
  (require 'markdown-ts-mode-x))

;; use packages might show byte-compilation errors if packages use older lisp
(use-package multiple-cursors
  :ensure t
  :defer t
  :bind (("C-S-c C-S-c" . mc/edit-lines)
		 ("C->" . mc/mark-next-like-this)
		 ("C-<" . mc/mark-previous-like-this)
		 ("C-c C-<" . mc/mark-all-like-this))
  :custom-face
  (mc/cursor-face ((t (:inverse-video nil
									  :background "#87afd7"
									  :foreground "#181818"))))
  )

;; testing
;; (setq-default header-line-format mode-line-format) ;https://www.reddit.com/r/emacs/s/2sJybNoxvG
;; (set-face-attribute 'header-line nil :height 0.75) ;;using in 0. notation passes relative height
(setq-default mode-line-format nil) ;; this doesnt show horizontal splits look into windowdividers
(window-divider-mode t)
(setopt window-divider-default-places 'bottom-only)
(setopt window-divider-default-bottom-width 2)

;; highilight TODO:, FIXME: etc
;; (if (facep 'todo-face)
;; 	nil
;;   (defface todo-face
;; 	'((t :inherit font-lock-warning-face))
;; 	"if undefined use warning-face"))
(add-hook 'after-change-major-mode-hook
		  (lambda ()
			(font-lock-add-keywords
			 nil
			 '(("\\<\\(FIXME\\|TODO\\|XXX\\)" 1 'todo-face prepend)))))
