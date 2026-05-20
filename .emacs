;;; Startup config without third packages
(setq inhibit-startup-screen t)
(electric-pair-mode t)
(add-hook 'prog-mode-hook #'show-paren-mode)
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
(global-display-line-numbers-mode t)
(setq display-line-numbers-type 'relative)
(column-number-mode 1)
(setq dired-listing-switches "-lah --group-directories-first")
(setq make-backup-files nil)
(setq auto-save-default nil)
(fset 'yes-or-no-p 'y-or-n-p)
(setq confirm-kill-emacs #'y-or-n-p)

;;; keybind: resize splited window
(global-set-key (kbd "M-<down>") 'enlarge-window)
(global-set-key (kbd "M-<up>") 'shrink-window)
(global-set-key (kbd "M-<left>") 'enlarge-window-horizontally)
(global-set-key (kbd "M-<right>") 'shrink-window-horizontally)

;;; custom file path
(setq custom-file (expand-file-name "~/.emacs.d/custom.el"))
(load custom-file 'no-errer 'no-message)

;;; enable use system clipboard
(setq select-enable-clipboard t)

;;; setup git-commit-mode
(add-hook 'git-commit-setup-hook 'git-commit-turn-on-auto-fill)

;;; Set emacs-gui fonts
(set-frame-font (font-spec :family "JetBrains Maple Mono" :size 23))

;;; Add simpc-mode: download from https://github.com/rexim/simpc-mode
(load-file "~/.emacs.local/simpc-mode.el")
(require 'simpc-mode)
(add-to-list 'auto-mode-alist '("\\.[hc]\\(pp\\)?\\'" . simpc-mode))

;;; ido
(ido-mode 1)
(ido-everywhere 1)

;;; Set package source 
(require 'package)
(setq package-archives '(("gnu" . "https://mirrors.ustc.edu.cn/elpa/gnu/")
                         ("melpa" . "https://mirrors.ustc.edu.cn/elpa/melpa/")
                         ("nongnu" . "https://mirrors.ustc.edu.cn/elpa/nongnu/")))
(setq package-check-signature nil) ; prevent check failure if use mirror source
(unless (bound-and-true-p package--initialized)
  (package-initialize))
;;; refrech delay
(run-with-idle-timer 2 nil (lambda ()
			     (unless package-archive-contents
			       (package-refresh-contents))))

;;; use-package global configuration
(eval-and-compile
  (setq use-package-always-ensure t
	use-package-always-defer t
	use-package-always-demand nil
	use-package-expand-minimally t
	use-package-verbose t))

;;; load use-package-delay
(run-with-idle-timer 3 nil (lambda ()
			     (unless (package-installed-p 'use-package)
			       (condition-case err
				   (package-install 'use-package)
				 (error (message "Failed to insdtall use-package: %s" err))))))

;;; wrap use-package configurations
(defun my/init-use-package ()
  (require 'use-package)
  ;; write config here
  (use-package dracula-theme
    :ensure t)
  (use-package restart-emacs
    :ensure t
    :defer t)
  (use-package smart-mode-line
    :init
    (setq sml/no-confirm-load-theme t
	  sml/theme 'respectful)
    (sml/setup))
  (use-package cmake-mode
    :ensure t
    :mode ("CMakeLists\\.txt\\'" "\\.cmake\\'"))
  (use-package lsp-mode
    :ensure t
    :hook ((c++-mode . lsp))
    :config
    (setq lsp-clients-clangd-args '("--background-index" "--compile-commands-dir=build" "-header-insertion=never")))
  (use-package company
    :ensure t
    :config
    (global-company-mode))
  (use-package rime
    :ensure t
    :custom
    (default-input-method "rime")
    :config
    (setq rime-share-data-dir "~/.local/share/fcitx5/rime")))

(run-with-idle-timer 5 nil #'my/init-use-package)


(put 'downcase-region 'disabled nil)
(put 'upcase-region 'disabled nil)

