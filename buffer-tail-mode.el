;;; buffer-tail-mode.el --- Auto-scroll buffers to end -*- lexical-binding: t; -*-
;;
;; Author: Andreas Jonsson <ajdev8@gmail.com>
;; Maintainer: Andreas Jonsson <ajdev8@gmail.com>
;; URL: https://github.com/sonofjon/buffer-tail-mode.el
;; Version: 0.1
;; Package-Requires: ((emacs "26.1"))
;; Keywords: convenience
;;
;;; Commentary:
;;
;; A simple minor mode that makes buffers auto-scroll to the end
;; whenever their content changes.
;;
;; When enabled in a buffer, a timer periodically checks for changes
;; and scrolls the window to the end.  This is useful for log buffers,
;; compilation outputs, or any buffer where you want to follow along
;; with streaming content.
;;
;; Usage:
;;
;;   (use-package buffer-tail-mode
;;     :load-path "/path/to/buffer-tail-mode"
;;     :commands (buffer-tail-mode))
;;
;;   ;; Enable in specific buffers:
;;   (add-hook 'compilation-mode-hook
;;             (lambda () (buffer-tail-mode 1)))
;;
;;; Code:

(defvar-local buffer-tail-mode--timer nil
  "Buffer-local timer object used by `buffer-tail-mode'.")

(defvar-local buffer-tail-mode--last-tick nil
  "Buffer-local variable to store the last known modification tick.")

(defun buffer-tail-mode--check-and-scroll (buffer)
  "If BUFFER has changed, scroll its window to the end.
This function is intended to be run from an idle timer."
  (when (buffer-live-p buffer)
    (with-current-buffer buffer
      (let ((current-tick (buffer-modified-tick)))
        (unless (equal current-tick buffer-tail-mode--last-tick)
          (let ((win (get-buffer-window buffer 'visible)))
            (when win
              (with-selected-window win
                (goto-char (point-max)))))
          (setq buffer-tail-mode--last-tick current-tick))))))

;;;###autoload
(define-minor-mode buffer-tail-mode
  "A buffer-local minor mode to make the current buffer auto-scroll.
When enabled in a buffer, a timer periodically checks for changes
in that buffer and scrolls its window to the end."
  :init-value nil
  :lighter " Tail"
  (if buffer-tail-mode
      (unless buffer-tail-mode--timer
        (setq buffer-tail-mode--last-tick (buffer-modified-tick))
        (setq buffer-tail-mode--timer
              (run-with-idle-timer 0.2 'repeat
                                   #'buffer-tail-mode--check-and-scroll
                                   (current-buffer))))
    (when buffer-tail-mode--timer
      (cancel-timer buffer-tail-mode--timer)
      (setq buffer-tail-mode--timer nil))))

(provide 'buffer-tail-mode)

;;; buffer-tail-mode.el ends here
