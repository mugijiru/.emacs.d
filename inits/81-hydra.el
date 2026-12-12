;;; 81-hydra.el --- Hydra Configuration -*- lexical-binding: t; -*-

(el-get-bundle hydra)

(el-get-bundle hydra-posframe)

(add-hook 'after-init-hook 'hydra-posframe-enable)

(el-get-bundle major-mode-hydra.el)

(setopt pretty-hydra-default-title-body-format-spec "%s\n%s")
