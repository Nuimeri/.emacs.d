;;; markdown-paste-image.el --- Paste clipboard image into Markdown -*- lexical-binding: t; -*-

(require 'subr-x)

(defgroup markdown-paste-image nil
  "Paste clipboard images into Markdown."
  :group 'markdown)

(defcustom markdown-paste-image-directory "images"
  "Directory relative to current markdown file."
  :type 'string)

(defcustom markdown-paste-image-filename-format "%Y%m%d-%H%M%S"
  "Filename timestamp format."
  :type 'string)

(defun markdown-paste-image--image-dir ()
  (expand-file-name
   markdown-paste-image-directory
   (file-name-directory buffer-file-name)))

(defun markdown-paste-image--new-file ()
  (let* ((dir (markdown-paste-image--image-dir))
         (base (format-time-string markdown-paste-image-filename-format))
         (n 0)
         file)
    (unless (file-directory-p dir)
      (make-directory dir t))

    (while
        (progn
          (setq file
                (expand-file-name
                 (format "%s%s.png"
                         base
                         (if (= n 0)
                             ""
                           (format "-%d" n)))
                 dir))
          (setq n (1+ n))
          (file-exists-p file)))

    file))

(defun markdown-paste-image--save (outfile)
  (let* ((script
          (format
           (concat
            "Add-Type -AssemblyName System.Windows.Forms;"
            "$img=[Windows.Forms.Clipboard]::GetImage();"
            "if($null -eq $img){exit 1};"
            "$img.Save('%s',[System.Drawing.Imaging.ImageFormat]::Png)")
           (replace-regexp-in-string "/" "\\\\" outfile)))
         (status
          (call-process
           "powershell.exe"
           nil
           nil
           nil
           "-NoProfile"
           "-STA"
           "-Command"
           script)))
    (= status 0)))

;;;###autoload
(defun markdown-paste-image ()
  "Paste clipboard image into current markdown buffer."
  (interactive)

  (unless buffer-file-name
    (user-error "Buffer is not visiting a file"))

  (unless (derived-mode-p 'markdown-mode)
    (user-error "Not in markdown-mode"))

  (let ((outfile (markdown-paste-image--new-file)))
    (unless (markdown-paste-image--save outfile)
      (user-error "Clipboard does not contain an image"))

    (insert
     (format
      "![](%s)"
      (file-relative-name
       outfile
       (file-name-directory buffer-file-name))))

    (message "Saved %s"
             (file-name-nondirectory outfile))))

(provide 'markdown-paste-image)

;;; markdown-paste-image.el ends here