;;; TODO
; "C-M-<up>" conflict

;;; ==============================================================================
;;; EMACS BUILT-IN CONFIGURATIONS
;;; ==============================================================================
(setq inhibit-startup-screen t)
(electric-pair-mode t)
(show-paren-mode t)
(column-number-mode t)
(global-auto-revert-mode t)
(delete-selection-mode t)
(add-hook 'prog-mode-hook #'hs-minor-mode)
(setq visible-bell nil)
(setq ring-bell-function 'ignore)
(tool-bar-mode -1)
(menu-bar-mode -1)
(scroll-bar-mode -1)
(when (display-graphic-p) (toggle-scroll-bar -1))
(setq dired-listing-switches "-lah --group-directories-first")
(setq make-backup-files nil)
(setq auto-save-default nil)
(fset 'yes-or-no-p 'y-or-n-p)
(setq confirm-kill-emacs #'y-or-n-p)
(setq display-line-numbers-type 'relative)
(setq compilation-scroll-output t)
;;; enable use system clipboard
(setq select-enable-clipboard t)
;; ido
(ido-mode 1)
(ido-everywhere 1)

;;; ==============================================================================
;;; CONFIGURATIONS ABOUT LOCAL ENVIRONMENTS
;;; ==============================================================================
;; Set emacs-gui fonts
(when (display-graphic-p)
  (set-frame-font (font-spec :family "JetBrains Maple Mono" :size 23)))
;; custom file path (emacs auto gen file)
(setq custom-file (expand-file-name "~/.emacs.d/custom.el"))
(load custom-file 'noerror 'nomessage)
;; load local theme
(add-to-list 'custom-theme-load-path "~/.emacs.local/themes")
(load-theme 'paperdrake t)

;;; ==============================================================================
;;; PACKAGES
;;; ==============================================================================
;; package source
(require 'package)
(setq package-archives '(("gnu" . "https://mirrors.ustc.edu.cn/elpa/gnu/")
                         ("melpa" . "https://mirrors.ustc.edu.cn/elpa/melpa/")
                         ("nongnu" . "https://mirrors.ustc.edu.cn/elpa/nongnu/")))
(setq package-check-signature nil) ; prevent check failure if use mirror source
(unless (bound-and-true-p package--initialized)
  (package-initialize))

;; use-package global configuration
(eval-and-compile
  (setq use-package-always-ensure t
	use-package-always-defer t
	use-package-always-demand nil
	use-package-expand-minimally t
	use-package-verbose t))

;; wrap use-package configurations
(unless (package-installed-p 'use-package)
  (package-refresh-contents)
  (package-install 'use-package))
(require 'use-package)
;; add packages here
(use-package dracula-theme
  :ensure t)
(use-package restart-emacs
  :ensure t
  :defer t)
(use-package exec-path-from-shell
  :ensure t
  :when (memq window-system '(x pgtk ns))
  :init (exec-path-from-shell-initialize)
  )
(use-package clang-format
  :ensure t)
(use-package ggtags
  :ensure t
  :hook ((c++-ts-mode c-ts-mode) . ggtags-mode)
  :config
  (setq ggtags-update-on-save t)
  (define-key ggtags-navigation-map (kbd "M-<") nil)
  (define-key ggtags-navigation-map (kbd "M->") nil))
(use-package move-dup
  :ensure t
  :defer t
  :hook (after-init . global-move-dup-mode))
;  :config ; conflict with custom kbd: shrink-window & enlarge-window
;  (define-key move-dup-duplicate-up (kbd "C-M-<up>") nil)
;  (define-key move-dup-duplicate-down (kbd "C-M-<down>") nil))
(use-package highlight-doxygen
  :ensure t)
(use-package smart-mode-line
  :init
  (setq sml/no-confirm-load-theme t
	sml/theme 'respectful)
  (sml/setup))
(use-package lsp-mode
  :ensure t
  :commands (lsp lsp-defereed)
  :config
  (setq lsp-clients-clangd-args
	'("--background-index"
	  "--compile-commands-dir=build"
	  "-header-insertion=never")))
(use-package rime
  :ensure t
  :custom
  (default-input-method "rime")
  :config
  (setq rime-share-data-dir "~/.local/share/fcitx5/rime"))
(use-package multiple-cursors
  :bind (("C->"           . mc/mark-next-like-this)
         ("C-<"           . mc/mark-previous-like-this)
         ("C-M->"         . mc/skip-to-next-like-this)
         ("C-M-<"         . mc/skip-to-previous-like-this)
         ("C-c C-<"       . mc/mark-all-like-this)
         ("C-S-<mouse-1>" . mc/add-cursor-on-click)
         :map mc/keymap
         ("C-|" . mc/vertical-align-with-space))
  :config
  (setq mc/insert-numbers-default 1))
(use-package doxymacs
  :bind (;; Lookup documentation for the symbol at point.
         ("C-c d ?" . doxymacs-lookup)
         ;; Rescan your Doxygen tags file.
         ("C-c d r" . doxymacs-rescan-tags)
         ;; Prompt you for a Doxygen command to enter, and its
         ;; arguments.
         ("C-c d RET" . doxymacs-insert-command)
         ;; Insert a Doxygen comment for the next function.
         ("C-c d f" . doxymacs-insert-function-comment)
         ;; Insert a Doxygen comment for the current file.
         ("C-c d i" . doxymacs-insert-file-comment)
         ;; Insert a Doxygen comment for the current member.
	 ("C-c d ;" . doxymacs-insert-member-comment)
         ;; Insert a blank multi-line Doxygen comment.
         ("C-c d m" . doxymacs-insert-blank-multiline-comment)
         ;; Insert a blank single-line Doxygen comment.
         ("C-c d s" . doxymacs-insert-blank-singleline-comment)
         ;; Insert a grouping comments around the current region.
         ("C-c d @" . doxymacs-insert-grouping-comments))
  )
(use-package company
  :hook (prog-mode . company-mode)
  :bind (:map company-mode-map
	     ("C-<tab>" . company-complete))
  :config
  (setq company-idle-delay 0.2)
  (setq company-minimum-prefix-length 2))
(use-package popwin
  :ensure t)
(popwin-mode 1)

;;; ==============================================================================
;;; CUSTOMIZE FUNCTIONS & KEY BINDINGS
;;; ==============================================================================
(put 'downcase-region 'disabled nil)
(put 'upcase-region 'disabled nil)
;; quick compile
(global-set-key (kbd "<f5>") #'compile)
;;; resize splited window
(global-set-key (kbd "C-M-<down>") 'enlarge-window)
(global-set-key (kbd "C-M-<up>") 'shrink-window)
(global-set-key (kbd "C-M-<left>") 'enlarge-window-horizontally)
(global-set-key (kbd "C-M-<right>") 'shrink-window-horizontally)

;;; window control
(defun split-window-below-and-focus ()
  "Split the window vertically and focus the new window."
  (interactive)
  (split-window-below)
  (windmove-down))
(defun split-window-right-and-focus ()
  "Split the window vertically and focus the new window."
  (interactive)
  (split-window-right)
  (windmove-right))
;; override built-in function
(global-set-key (kbd "C-x 2") 'split-window-below-and-focus)
(global-set-key (kbd "C-x 3") 'split-window-right-and-focus)

;; relative jump
(defun my-goto-line-relative (n)
  (interactive "nMove lines: ")
  (goto-char
   (save-excursion
     (forward-line n)
     (point))))
(global-set-key (kbd "C-c g") 'my-goto-line-relative)

;;; ==============================================================================
;;; HOOKS: add hooks after initializing packages & functions (unless use locally)
;;; ==============================================================================
;; prog-mode -> relative line number
(add-hook 'prog-mode-hook #'display-line-numbers-mode)

;;; ======== SPECIFIED LANGUAGE CONFIGURATIONS ========
;;; ==== c/c++ ====
;; tree sitter
(setq major-mode-remap-alist
      '((c++-mode . c++-ts-mode)
	(c-mode . c-ts-mode)))

;; traditional mode offset
(setq c-default-style "linux")
(setq c-basic-offset 4)
(setq c++-basic-offset 4)

;; tree-sitter mode offset
(setq c-ts-mode-indent-style 'k&r)
(setq c-ts-mode-indent-offset '4)

;; clang-format
(defun my-cpp-format()
  (interactive)
  (shell-command-on-region
   (point-min)
   (point-max)
   "clang-format"
   t t))
(global-set-key (kbd "C-c f") #'my-cpp-format)

(defun my-cpp-mode-hook ()
  (highlight-doxygen-mode 1)
  (add-hook 'before-save-hook #'clang-format-buffer nil t))

(add-hook 'c++-ts-mode-hook #'my-cpp-mode-hook)
(add-hook 'c-ts-mode-hook #'my-cpp-mode-hook)
(add-hook 'c++-ts-mode-hook #'doxymacs-mode)
(add-hook 'c-ts-mode-hook #'doxymacs-mode)

;;; ==============================================================================
;;; LSP Configurations
;;; ==============================================================================
;;; Eglot configuratiosn
(with-eval-after-load 'eglot
  (add-to-list 'eglot-server-programs
	       '((c-mode c-ts-mode c++-mode c++-ts-mode) . ("clice" "serve"))))
