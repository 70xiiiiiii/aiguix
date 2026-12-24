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
;;; Packages that would belong to (gnu packages web) in Guix.
;;;
;;; Code:

(define-module (aiguix packages web)
  #:use-module (guix build-system cmake)
  #:use-module (guix download)
  #:use-module (guix gexp)
  #:use-module (guix git-download)
  #:use-module ((guix licenses) #:prefix license:)
  #:use-module (guix packages)
  #:use-module (gnu packages compression)
  #:use-module (gnu packages dns)
  #:use-module (gnu packages linux)
  #:use-module (gnu packages serialization)
  #:use-module (gnu packages tls))

;; OpenVINO Model Server pins this commit and patches Drogon and its bundled
;; Trantor; the patch comes from its sources, at the same version as ovms.
(define-public drogon-for-ovms
  (let ((commit "686f68a12ff82c6c3114a4c48502334261f258f6")
        (revision "0"))
    (package
      (name "drogon-for-ovms")
      (version (git-version "1.9.9" revision commit))
      (source
       (origin
         (method git-fetch)
         (uri (git-reference
               (url "https://github.com/drogonframework/drogon")
               (commit commit)
               ;; Trantor is a submodule; OVMS patches it as well.
               (recursive? #t)))
         (file-name (git-file-name name version))
         (sha256
          (base32 "0ka88x4n22shgvm4nxpk03xlwg3hwvzi5mh1nlzb3hm9h0wmi9f1"))
         (patches
          (list
           (origin
             (method url-fetch)
             (uri (string-append "https://raw.githubusercontent.com/"
                                 "openvinotoolkit/model_server/v2026.5.1/"
                                 "third_party/drogon/"
                                 "ovms_drogon_trantor.patch"))
             (file-name "drogon-for-ovms-trantor.patch")
             (sha256
              (base32
               "0c66pvp0vf0ls4av6f4a9c89j8y1h99iif1hr6njhkvyrx3rcwcw")))))))
      (build-system cmake-build-system)
      (arguments
       (list
        ;; The same features as in OVMS.
        #:configure-flags
        #~(list "-DBUILD_SHARED_LIBS=ON"
                "-DBUILD_CTL=OFF"
                "-DBUILD_EXAMPLES=OFF"
                "-DBUILD_ORM=OFF"
                "-DBUILD_BROTLI=OFF"
                "-DBUILD_YAML_CONFIG=OFF"
                "-DBUILD_TESTING=ON")
        #:phases
        #~(modify-phases %standard-phases
            (add-before 'check 'copy-test-certificates
              ;; The CookieSameSite test needs the certificate that is only
              ;; copied for the integration tests, which need drogon_ctl.
              (lambda _
                (for-each (lambda (file)
                            (copy-file
                             (string-append "../source/trantor/trantor/tests/"
                                            file)
                             (string-append "lib/tests/" file)))
                          '("server.crt" "server.key")))))))
      ;; Required by the installed CMake configuration.
      (propagated-inputs
       (list c-ares jsoncpp openssl (list util-linux "lib") zlib))
      (home-page "https://github.com/drogonframework/drogon")
      (synopsis "C++ HTTP framework, as used by OpenVINO Model Server")
      (description
       "Drogon is an HTTP(S) web application framework for C++ based on the
non-blocking network library Trantor.  This version carries the changes that
OpenVINO Model Server needs, for example to send the response header of a
streamed response itself.")
      (license license:expat))))
