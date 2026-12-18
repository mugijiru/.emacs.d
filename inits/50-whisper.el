(el-get-bundle whisper)
(require 'whisper)

(defun my/whisper-command (input-file)
  (list "/usr/bin/whisper-cli"
        "--threads" (number-to-string whisper-use-threads)
        "--language" whisper-language
        "--model"
        (expand-file-name
         (format "ggml-%s.bin" whisper-model)
         "~/.local/share/whisper/")
        "--print-progress"
        "--no-timestamps"
        "--file" input-file))

(advice-add 'whisper-command :override #'my/whisper-command)

(setopt whisper-install-whispercpp nil)

(setopt whisper-language "ja")
(setopt whisper-model "large-v3-turbo")
(setopt whisper-use-threads 8)
(setopt whisper-return-cursor 'end)

(defun my/whisper-record-command (orig-fun output-file)
  "Use SoX for microphone recording with automatic silence detection."
  (if whisper--ffmpeg-input-file
      (funcall orig-fun output-file)
    (list "env" "AUDIODRIVER=pulseaudio"
          "/usr/bin/rec" "-q"
          "-r" "16000"
          "-c" "1"
          "-b" "16"
          output-file
          "silence" "-l"
          "1" "0.05" "0.3%"
          "1" "2.0" "0.5%")))

(advice-add 'whisper--record-command :around #'my/whisper-record-command)

(defun my/whisper-busy-p ()
  (or (process-live-p whisper--recording-process)
      (process-live-p whisper--transcribing-process)))

(defun my/whisper-wake ()
  (unless (my/whisper-busy-p)
    (with-current-buffer (window-buffer (selected-window))
      (whisper-run))
    t))

(defvar my/whisper-listener-process nil)

(defun my/whisper-listener-start ()
  (interactive)
  (unless (process-live-p my/whisper-listener-process)
    (let ((default-directory
           (expand-file-name "~/.local/share/openwakeword/")))
      (setq my/whisper-listener-process
            (make-process
             :name "whisper-listener"
             :buffer "*whisper-listener*"
             :command (list
                       (expand-file-name ".venv/bin/python")
                       "listener.py")
             :connection-type 'pipe
             :noquery t))
      (message "Whisper listener started."))))

(defun my/whisper-listener-stop ()
  (interactive)
  (when (process-live-p my/whisper-listener-process)
    (delete-process my/whisper-listener-process))
  (setq my/whisper-listener-process nil)
  (message "Whisper listener stopped."))

(defun my/toggle-whisper-listener ()
  (interactive)
  (if (process-live-p my/whisper-listener-process)
      (my/whisper-listener-stop)
    (my/whisper-listener-start)))

(add-hook 'emacs-startup-hook #'my/whisper-listener-start)
(add-hook 'kill-emacs-hook #'my/whisper-listener-stop)
