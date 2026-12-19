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
;;; Packages that would belong to (gnu packages llvm) in Guix.
;;;
;;; Code:

(define-module (aiguix packages llvm)
  #:use-module (guix gexp)
  #:use-module (guix packages)
  #:use-module (guix utils)
  #:use-module (gnu packages llvm))

;; GCC gives the static data of inline functions and templates the binding
;; STB_GNU_UNIQUE, and the dynamic linker merges such symbols across the
;; whole process by their name, ignoring symbol versions.  When a program
;; loads the LLVM of Mesa, for instance through OpenCV, which links to libGL,
;; the OpenCL C compiler of Intel Graphics Compiler then uses objects of
;; that LLVM and crashes.  Without such symbols, each LLVM keeps its own.
(define-public llvm-for-igc
  (hidden-package
   (package
     (inherit llvm-22)
     (name "llvm-for-igc")
     (arguments
      (substitute-keyword-arguments (package-arguments llvm-22)
        ((#:configure-flags flags)
         #~(cons "-DCMAKE_CXX_FLAGS=-fno-gnu-unique" #$flags)))))))

(define-public clang-for-igc
  (let ((base ((@@ (gnu packages llvm) clang-from-llvm)
               llvm-for-igc clang-runtime-22
               #:tools-extra #t)))
    (hidden-package
     (package
       (inherit base)
       (name "clang-for-igc")
       (arguments
        (substitute-keyword-arguments (package-arguments base)
          ((#:configure-flags flags)
           `(cons "-DCMAKE_CXX_FLAGS=-fno-gnu-unique" ,flags))))))))

(define-public lld-for-igc
  (hidden-package
   (package
     (inherit lld-22)
     (name "lld-for-igc")
     (arguments
      (substitute-keyword-arguments (package-arguments lld-22)
        ((#:configure-flags flags ''())
         `(cons "-DCMAKE_CXX_FLAGS=-fno-gnu-unique" ,flags))))
     (inputs (list llvm-for-igc)))))
