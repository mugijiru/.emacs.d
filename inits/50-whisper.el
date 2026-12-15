(el-get-bundle whisper)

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
