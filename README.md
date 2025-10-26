# buffer-tail-mode

Auto-scroll buffers to the end when their content changes.

## Description

Buffer Tail Mode is a simple Emacs minor mode that makes buffers auto-scroll
to the end whenever their content changes. This is useful for log buffers,
compilation outputs, or any buffer where you want to follow along with
streaming content.

When enabled in a buffer, a timer periodically checks for changes and
scrolls the window to the end, ensuring you always see the latest content.

## Installation

```elisp
(use-package buffer-tail-mode
  ;; Load from a local copy
  :load-path "/path/to/buffer-tail-mode.el"
  ;; ... or clone from the GitHub
  ;; :vc (:url "https://github.com/sonofjon/buffer-tail-mode.el"
  ;;          :rev :newest)
  :commands (buffer-tail-mode)
  :config
  ;; Enable in specific buffers:
  (add-hook 'compilation-mode-hook
            (lambda () (buffer-tail-mode 1))))
```

## Usage

- `M-x buffer-tail-mode` — Toggle auto-scrolling in the current buffer.

The mode displays " Tail" in the mode line when active.
