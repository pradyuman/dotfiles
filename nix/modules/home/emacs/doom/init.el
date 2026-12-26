;;; init.el -*- lexical-binding: t; -*-

(require 'treesit nil t)

(setenv "LSP_USE_PLISTS" "true")

(doom! :completion
       corfu
       vertico

       :ui
       doom
       hl-todo
       ligatures
       modeline
       (popup +defaults)
       treemacs
       (vc-gutter +pretty)
       workspaces

       :editor
       (evil +everywhere)
       fold
       (format +onsave)

       :emacs
       dired
       electric
       (ibuffer +icons)
       undo
       vc

       :term
       ghostel

       :checkers
       (syntax +flymake)

       :tools
       (eval +overlay)
       lookup
       (lsp +peek)
       magit
       tree-sitter

       :os
       (:if (featurep :system 'macos) macos)

       :lang
       emacs-lisp
       markdown
       (nix +lsp +tree-sitter)
       (rust +lsp +tree-sitter)

       :config
       (default +bindings +smartparens))
