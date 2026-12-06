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
;;; Packages that Guix has in (gnu packages protobuf).  Packages with the
;;; same name as in Guix are newer versions.  Only those with trivial
;;; changes inherit from a Guix package.
;;;
;;; Code:

(define-module (aiguix packages protobuf)
  #:use-module (guix gexp)
  #:use-module (guix packages)
  #:use-module (guix utils)
  #:use-module (gnu packages protobuf))

;; ONNX Runtime 1.31 needs protobuf 6; the one of Guix is protobuf 3.
(define-public protobuf-static-for-onnxruntime
  (package
    (inherit protobuf-6)
    (name "protobuf-static")
    (arguments
     (substitute-keyword-arguments (package-arguments protobuf-6)
       ((#:configure-flags _)
        #~(list "-DBUILD_SHARED_LIBS=OFF"
                "-Dprotobuf_BUILD_SHARED_LIBS=OFF"
                "-Dprotobuf_USE_EXTERNAL_GTEST=ON"
                ;; The archives are linked into the shared libraries of
                ;; ONNX Runtime.
                "-DCMAKE_POSITION_INDEPENDENT_CODE=ON"
                "-DCMAKE_CXX_STANDARD=17"))))))
