;;; aiguix --- Guix channel for packages written by or with AI
;;; Copyright © 2026 Goran Vukoman <g@odyss3us.net>
;;;
;;; This file is part of aiguix.
;;;
;;; aiguix is free software; you can redistribute it and/or modify it
;;; under the terms of the GNU General Public License as published by
;;; the Free Software Foundation; either version 3 of the License, or (at
;;; your option) any later version.
;;;
;;; aiguix is distributed in the hope that it will be useful, but
;;; WITHOUT ANY WARRANTY; without even the implied warranty of
;;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
;;; GNU General Public License for more details.
;;;
;;; You should have received a copy of the GNU General Public License
;;; along with aiguix.  If not, see <http://www.gnu.org/licenses/>.

;;; Commentary:
;;;
;;; Packages that would belong to (gnu packages video) in Guix.
;;;
;;; Code:

(define-module (aiguix packages video)
  #:use-module (guix build-system copy)
  #:use-module (guix download)
  #:use-module (guix gexp)
  #:use-module (guix git-download)
  #:use-module ((guix licenses) #:prefix license:)
  #:use-module (guix packages))

;; OpenVINO Model Server pins this commit and fixes bounds checks and memory
;; handling of the MP4 demuxer with patches in its sources
;; (third_party/minimp4_*.patch).  minimp4 has no releases.
(define-public minimp4-for-ovms
  (let ((commit "2a3014a7753cfcba4442adeb469431967238fe6a")
        (revision "0"))
    (package
      (name "minimp4-for-ovms")
      (version (git-version "0.0.0" revision commit))
      (source
       (origin
         (method git-fetch)
         (uri (git-reference
               (url "https://github.com/lieff/minimp4")
               (commit commit)))
         (file-name (git-file-name name version))
         (sha256
          (base32 "0wzf1xdzzipyw2hzm57bpqff7ilgsc87x7kj718ld2apr5xrc9kw"))
         (patches
          (map (lambda (patch hash)
                 (origin
                   (method url-fetch)
                   (uri (string-append
                         "https://raw.githubusercontent.com/openvinotoolkit/"
                         "model_server/v2026.5.1/third_party/minimp4_"
                         patch ".patch"))
                   (file-name (string-append "minimp4-for-ovms-" patch
                                             ".patch"))
                   (sha256 (base32 hash))))
               '("avcc_bounds" "metadata_budget" "nal_length" "realloc")
               '("1h3qkgfmiw4v5kayv1gshzpbh63i1bbbn1mk53hhdjd3xdwab7w6"
                 "1fls0p3r11j4kmchf63wcc2n59vivka2p1y7vzy68dhiqfhbqb3n"
                 "03p1r9caqhh4qs8035s73d48qmj3ls3ck6f85zlkw90b53i2ig38"
                 "103mk55ir1lq1jv5rl837m4qwz1b7m6x2bjdhky64ysmchfxh56l")))
         ;; minimp4.h and the patches have CRLF line endings, which
         ;; patch only keeps in binary mode, as upstream applies them.
         (patch-flags '("-p1" "--binary"))))
      (build-system copy-build-system)
      (arguments
       (list #:install-plan #~'(("minimp4.h" "include/"))))
      (home-page "https://github.com/lieff/minimp4")
      (synopsis "Header-only MP4 muxer and demuxer")
      (description
       "minimp4 is a small MP4 muxer and demuxer in a single C header.  It
reads and writes the H.264, H.265 and AAC tracks of MP4 files, and can write
fragmented MP4.  This variant carries the fixes of OpenVINO Model Server for
bounds checks and memory handling of the demuxer.")
      (license license:cc0))))
