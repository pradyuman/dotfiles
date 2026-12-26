;;; $DOOMDIR/config.el -*- lexical-binding: t; -*-

;; ---------
;; Interface
;; ---------

(setq doom-theme 'pmn-zenbadger)
(setq display-line-numbers-type t)

(defun set-doom-font-by-monitor-resolution ()
  (let* ((attrs (frame-monitor-attributes))
         (geometry (alist-get 'geometry attrs))
         (width-pixels (nth 2 geometry))
         (font-size (if (> width-pixels 1920) 14 12)))
    (setq doom-font (font-spec :family "Hasklig" :size font-size))))

;; Set initial font size
(set-doom-font-by-monitor-resolution)

;; Reset font when window is focused
(add-function
 :after after-focus-change-function (lambda ()
                                      (set-doom-font-by-monitor-resolution)
                                      (doom/reload-font)))

(setq +treemacs-git-mode 'deferred)

(after! treemacs
  (treemacs-follow-mode 1)
  (map! :map treemacs-mode-map
        [mouse-1] #'treemacs-single-click-expand-action))

(after! corfu-auto
  (setq corfu-auto-delay 0.1
        corfu-auto-prefix 1))

(after! corfu
  ;; Hide Corfu suggestions without exiting insert mode.
  (map! :map corfu-map
        :i "ESC" #'corfu-quit
        :i [escape] #'corfu-quit))

;; --------------------
;; Programming Defaults
;; --------------------

(setq-default tab-width 2)

;; --------------
;; Language Tools
;; --------------

(after! treesit
  (dolist (mapping
           '(("\\.js\\'"  . typescript-ts-mode)
             ("\\.mjs\\'" . typescript-ts-mode)
             ("\\.mts\\'" . typescript-ts-mode)
             ("\\.cjs\\'" . typescript-ts-mode)
             ("\\.jsx\\'" . tsx-ts-mode)))
    (add-to-list 'auto-mode-alist mapping))

  (dolist (mapping
           '((css-mode . css-ts-mode)
             (js-mode . typescript-ts-mode)
             (js-json-mode . json-ts-mode)))
    (add-to-list 'major-mode-remap-alist mapping)))

(after! lsp-mode
  (setq lsp-idle-delay 0.1))

;; Use language-server diagnostics instead of the standalone Rust checker.
(defun +rust-disable-standalone-flymake-h ()
  (remove-hook 'flymake-diagnostic-functions #'rust-ts-flymake t))

(add-hook! 'rust-ts-mode-hook #'+rust-disable-standalone-flymake-h)

(use-package! lsp-biome
  :preface
  (defun +biome-setup-h ()
    (setq-local apheleia-formatter '(biome))
    (add-hook 'before-save-hook #'lsp-biome-organize-imports nil t)
    (add-hook 'before-save-hook #'lsp-biome-fix-all nil t))
  :config
  (add-hook 'lsp-biome-active-hook #'+biome-setup-h))

(after! lsp-javascript
  (setq lsp-clients-tsgo-path "tsc"))

(add-hook! '(typescript-ts-mode-hook tsx-ts-mode-hook) #'lsp-deferred)

(use-package! rainbow-mode
  :hook
  (prog-mode . rainbow-mode)
  (text-mode . rainbow-mode)
  (conf-mode . rainbow-mode))

(use-package! rainbow-delimiters
  :hook
  (typescript-ts-mode . rainbow-delimiters-mode)
  (tsx-ts-mode . rainbow-delimiters-mode))
