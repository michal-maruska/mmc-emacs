;; -*-no-byte-compile: t; -*-

(setq debug-on-error t)
;; this provides the base: under-x etc:
(require 'mmc-simple)
;; mmc:
(require 'mmc-cli-options)
;; attention: this requires  url from w3. Gentoo declared it dead, and masks it!
(require 'mmc-url)
(require 'mmc-line)
(require 'mmc-sed)
(require 'mmc-tempo)

(require 'mmc-outline)
(require 'mmc-infodock)

(require 'mmc-compile)

(if (under-x)
    (add-hook 'before-init-hook
      (lambda ()
        (require 'mmc-frame))))

(require 'mmc-region)
(require 'mmc-syntax)
(require 'mmc-minibuffer)

(require 'mmc-xterm)
;; (autoload 'xterm "my-xterm.el" "" 't)

(require 'mmc-scroll-bar)
(require 'mmc-recenter)
(require 'mmc-kill-buffer)


(require 'mmc-modes)
(require 'mmc-ediff)
(require 'mmc-std)

;; (eval-after-load "dired")
(require 'mmc-dired)

(require 'mmc-keys)
(require 'mmc-skeleton)
(require 'mmc-help)
(require 'mmc-sh)


;; fixme:  why not in 22 ?
;; (unless emacs-22
;; only -devel ?
;; (require 'mmc-sawfish)
;; (require 'mmc-portage)
;; (require 'mmc-backup)

(require 'proc-menu)
(require 'mmc-paren)


;; Maybe not used:
;; (require 'mmc-ring)
(define-key my-global-keymap [?u] 'bury-buffer)


;; todo:  move to mmc-emacs-config!

;; fixme: see `mmc-cli-options.el'
(add-to-list 'command-switch-alist
             ;(list
             (cons "-erc" 'relax))

(if (member "-erc" command-line-args)

    (unless running-xemacs
      (when (locate-library "erc")
        (require 'mmc-erc)
        (require 'erc)
        (wid-assign "c")
                                        ;(eval-after-load "erc" '(require 'my-erc))
        (setq erc-prompt-for-password nil)))
  ;; erc-opn
  ;; sawfish wid "c"
  )


(when (member "-gnus" command-line-args)
  (wid-assign "M")
  ;; after init!
  (require 'mmc-gnus)
  (add-hook 'after-init-hook 'gnus)
  )

(add-to-list 'command-switch-alist
             ;(list
             (cons "-desktop" 'relax))


;;
(require 'uniquify)
(setq uniquify-buffer-name-style 'forward)

(if (condition-case nil
        (find-library "gnuserv")
      (error nil))

    (require 'mmc-gnuserv)
  (eval-after-load
      "gnuserv"
    '(require 'mmc-gnuserv)
    ))


(eval-after-load
    "iswitchb"
  '(load "mmc-patches"))

(eval-after-load
    "ibuffer"
  '(load "mmc-ibuffer"))
(global-set-key (kbd "C-x C-b") 'ibuffer)


(require 'mmc-session)

(autoload 'crontab-mode "crontab-mode" "" 't)
(require 'mmc-quail)


; (iswitchb-mode 1)
(ido-mode 'buffers)
;; ido-minibuffer-setup-hook

;; ~/repo/emacs/mmc-emacs/mmc-minibuffer.el
(defun ido-my-keys ()
  "Add my keybindings for ido."
  (define-key ido-completion-map [(meta ?m)] 'ido-other-window))

;; ~/repo/emacs/mmc-emacs/mmc-minibuffer.el

(eval-after-load
    "ido"
  '(progn
     ;; must load, not require!
     (load "mmc-patches")
     (add-hook 'ido-setup-hook 'ido-my-keys)
     ))

(defun ido-other-window ()
  "visit the candidate buffer in the other window."
  (interactive)
  ;; method
  ;(setq ido-default-buffer-method 'other-window)
  (setq ido-exit 'other-window)
  (ido-exit-minibuffer))


;; not all ido variables are initialized at load time. keymaps for example:


;; maybe ido-exit ... but have to patch the ido!

;; still indispensable:
(message "mmc-emacs-init loaded")
