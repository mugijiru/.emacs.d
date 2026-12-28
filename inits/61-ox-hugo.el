(el-get-bundle ox-hugo)

(with-eval-after-load 'ox
  (require 'ox-hugo))

(defun my/org-hugo-fix-id-link (orig-fn link info)
  (let ((anchor (funcall orig-fn link info)))
    (if (and (stringp anchor)
             (string-prefix-p "#" anchor))
        (let ((marker
               (org-id-find
                (org-element-property :path link) t)))
          (or
           (when marker
             (org-with-point-at marker
               (org-with-wide-buffer
                (let* ((subtree
                        (org-hugo--get-valid-subtree))
                       (file-name
                        (when subtree
                          (org-element-property
                           :EXPORT_FILE_NAME subtree))))
                  (when file-name
                    (concat file-name anchor))))))
           anchor))
      anchor)))

(with-eval-after-load 'ox-hugo
  (advice-add 'org-hugo-link--heading-anchor-maybe
              :around #'my/org-hugo-fix-id-link))
