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

(define-module (aiguix packages rust-crates)
  #:use-module (guix gexp)
  #:use-module (guix git-download)
  #:use-module (guix packages)
  #:use-module (guix build-system cargo)
  #:export (lookup-cargo-inputs))

;;;
;;; This file is managed by ‘guix import’.  Do NOT add definitions manually.
;;;
;;; Rust libraries fetched from crates.io.  Packages take them with
;;; (cargo-inputs '<package> #:module '(aiguix packages rust-crates)).
;;;

(define qqqq-separator 'begin-of-crates)

(define rust-addr2line-0.25.1
  (crate-source "addr2line" "0.25.1"
                "0jwb96gv17vdr29hbzi0ha5q6jkpgjyn7rjlg5nis65k41rk0p8v"))

(define rust-adler2-2.0.1
  (crate-source "adler2" "2.0.1"
                "1ymy18s9hs7ya1pjc9864l30wk8p2qfqdi7mhhcc5nfakxbij09j"))

(define rust-aead-0.5.2
  (crate-source "aead" "0.5.2"
                "1c32aviraqag7926xcb9sybdm36v5vh9gnxpn4pxdwjc50zl28ni"))

(define rust-aes-0.8.4
  (crate-source "aes" "0.8.4"
                "1853796anlwp4kqim0s6wm1srl4ib621nm0cl2h3c8klsjkgfsdi"))

(define rust-aes-0.9.3
  (crate-source "aes" "0.9.3"
                "0cpascsyy7mzjmx3q3q0fjz8aqyhcf0slj49dpfc6f4fwxngkw1m"))

(define rust-aes-gcm-0.10.3
  (crate-source "aes-gcm" "0.10.3"
                "1lgaqgg1gh9crg435509lqdhajg1m2vgma6f7fdj1qa2yyh10443"))

(define rust-agent-client-protocol-2.2.0
  (crate-source "agent-client-protocol" "2.2.0"
                "0qqpd7nmap730m0124pshqgpark3x31vq295s21sp21cgdcq1xqk"))

(define rust-agent-client-protocol-derive-2.2.0
  (crate-source "agent-client-protocol-derive" "2.2.0"
                "1pi9ja4j49whki8md5c7n6n6fxg8dq91lqb4bam97qg027xkp2gl"))

(define rust-agent-client-protocol-http-2.2.0
  (crate-source "agent-client-protocol-http" "2.2.0"
                "13y2ihx5r7qxkfli0bbq3w7kjkn1kd9zfaay9cydpsa8g88xgqqq"))

(define rust-agent-client-protocol-schema-1.9.1
  (crate-source "agent-client-protocol-schema" "1.9.1"
                "038ybi6fql2i3djv3md3q1fff0c527fvxlbx3k4h4pb6w5wmln8x"))

(define rust-ahash-0.8.12
  (crate-source "ahash" "0.8.12"
                "0xbsp9rlm5ki017c0w6ay8kjwinwm8knjncci95mii30rmwz25as"))

(define rust-aho-corasick-1.1.4
  (crate-source "aho-corasick" "1.1.4"
                "00a32wb2h07im3skkikc495jvncf62jl6s96vwc7bhi70h9imlyx"))

(define rust-aho-corasick-1.1.5
  (crate-source "aho-corasick" "1.1.5"
                "1fhjkp2nbs7gg4y1b68hpc8028rpax8aiscfh9b60q78m4pn90n9"))

(define rust-aligned-vec-0.6.4
  (crate-source "aligned-vec" "0.6.4"
                "16vnf78hvfix5cwzd5xs5a2g6afmgb4h7n6yfsc36bv0r22072fw"))

(define rust-alloc-no-stdlib-2.0.4
  (crate-source "alloc-no-stdlib" "2.0.4"
                "1cy6r2sfv5y5cigv86vms7n5nlwhx1rbyxwcraqnmm1rxiib2yyc"))

(define rust-alloc-stdlib-0.2.4
  (crate-source "alloc-stdlib" "0.2.4"
                "159iyap790nflvdhl1gbkxp9l5w4x7qp5ybg01wx490jx4cs0xhf"))

(define rust-allocator-api2-0.2.21
  (crate-source "allocator-api2" "0.2.21"
                "08zrzs022xwndihvzdn78yqarv2b9696y67i6h78nla3ww87jgb8"))

(define rust-android-system-properties-0.1.5
  (crate-source "android_system_properties" "0.1.5"
                "04b3wrz12837j7mdczqd95b732gw5q7q66cv4yn4646lvccp57l1"))

(define rust-android-system-properties-0.1.6
  (crate-source "android_system_properties" "0.1.6"
                "1g3z4ga15a9022vbgi31qqyb7pgk23saq7xfarn6yslpr54ic8mf"))

(define rust-ansi-colours-1.2.3
  (crate-source "ansi_colours" "1.2.3"
                "1zimwh84gs1r0g0chy6x5lm9v0ksxxlzwy8nyj80f6cq08zc9vhl"))

(define rust-anstream-1.0.0
  (crate-source "anstream" "1.0.0"
                "13d2bj0xfg012s4rmq44zc8zgy1q8k9yp7yhvfnarscnmwpj2jl2"))

(define rust-anstyle-1.0.14
  (crate-source "anstyle" "1.0.14"
                "0030szmgj51fxkic1hpakxxgappxzwm6m154a3gfml83lq63l2wl"))

(define rust-anstyle-parse-1.0.0
  (crate-source "anstyle-parse" "1.0.0"
                "03hkv2690s0crssbnmfkr76kw1k7ah2i6s5amdy9yca2n8w7zkjj"))

(define rust-anstyle-query-1.1.5
  (crate-source "anstyle-query" "1.1.5"
                "1p6shfpnbghs6jsa0vnqd8bb8gd7pjd0jr7w0j8jikakzmr8zi20"))

(define rust-anstyle-wincon-3.0.11
  (crate-source "anstyle-wincon" "3.0.11"
                "0zblannm70sk3xny337mz7c6d8q8i24vhbqi42ld8v7q1wjnl7i9"))

(define rust-anyhow-1.0.102
  (crate-source "anyhow" "1.0.102"
                "0b447dra1v12z474c6z4jmicdmc5yxz5bakympdnij44ckw2s83z"))

(define rust-anyhow-1.0.103
  (crate-source "anyhow" "1.0.103"
                "1wsav2g6vxcvf2c0fv3jhxfr55l0p2g8nygy7rmmvcsfwgi8ahra"))

(define rust-anyhow-1.0.104
  (crate-source "anyhow" "1.0.104"
                "0w34jjcm02p5g9kvsjr1dvpw0zs2fi7igi6nr414fkm5gz85w2ik"))

(define rust-approx-0.5.1
  (crate-source "approx" "0.5.1"
                "1ilpv3dgd58rasslss0labarq7jawxmivk17wsh8wmkdm3q15cfa"))

(define rust-arbitrary-1.5.0
  (crate-source "arbitrary" "1.5.0"
                "1v8a080p8z746w8pi7lggaa5791qpk1i9mb313sj2cy3gk4jmiiv"))

(define rust-arboard-3.7.0
  (crate-source "arboard" "3.7.0"
                "05vr0gvk5fgs6xqf38c6b7mvpa3xdpy594lplmb8fb1ic8z5bfdf"))

(define rust-arc-swap-1.9.2
  (crate-source "arc-swap" "1.9.2"
                "02w1n3kiz02ml6is3biqia4bgxcf7dml2m9mrd2v3w5f9nzc0jf0"))

(define rust-arrayref-0.3.9
  (crate-source "arrayref" "0.3.9"
                "1jzyp0nvp10dmahaq9a2rnxqdd5wxgbvp8xaibps3zai8c9fi8kn"))

(define rust-arrayvec-0.7.6
  (crate-source "arrayvec" "0.7.6"
                "0l1fz4ccgv6pm609rif37sl5nv5k6lbzi7kkppgzqzh1vwix20kw"))

(define rust-arrayvec-0.7.8
  (crate-source "arrayvec" "0.7.8"
                "0mmd8lrijbvg1qp4c5zis5dq41a3mjv2rb6bxkyj9kwaw2k6gyyk"))

(define rust-askama-0.16.1
  (crate-source "askama" "0.16.1"
                "195spsg79shd4593pwskxi33lzzfdzmbz0dqsb61agzlg4qxf930"))

(define rust-askama-derive-0.16.1
  (crate-source "askama_derive" "0.16.1"
                "0f9z2lmywyswjbcl2drkv3kbbjn281lwzap0h38km3hkybmya7h7"))

(define rust-askama-macros-0.16.1
  (crate-source "askama_macros" "0.16.1"
                "0ys82r6kw9pm0gdh51nb7lkrw8fqq2km3zij0f91vv3apdy1qgk4"))

(define rust-askama-parser-0.16.1
  (crate-source "askama_parser" "0.16.1"
                "10v58ygnrr1l5fa5ccp2kqbbc5r1s76xr2xb0f5jcp97f9byfnic"))

(define rust-asn1-rs-0.7.2
  (crate-source "asn1-rs" "0.7.2"
                "1n6raa3ak53nhjk98m76vqf0lzwr6nw22p48ivgsbp2gmi83mx5p"))

(define rust-asn1-rs-derive-0.6.0
  (crate-source "asn1-rs-derive" "0.6.0"
                "0b7fpyjs2kyb2i922br5mbg8rml46rihr8qmcpdyj2a93sdy829i"))

(define rust-asn1-rs-impl-0.2.0
  (crate-source "asn1-rs-impl" "0.2.0"
                "1xv56m0wrwix4av3w86sih1nsa5g1dgfz135lz1qdznn5h60a63v"))

(define rust-assert-json-diff-2.0.2
  (crate-source "assert-json-diff" "2.0.2"
                "04mg3w0rh3schpla51l18362hsirl23q93aisws2irrj32wg5r27"))

(define rust-async-channel-2.5.0
  (crate-source "async-channel" "2.5.0"
                "1ljq24ig8lgs2555myrrjighycpx2mbjgrm3q7lpa6rdsmnxjklj"))

(define rust-async-compression-0.4.47
  (crate-source "async-compression" "0.4.47"
                "1ylcimi4889g1aqiq3598gkkyq2v8kf82g2vkamksvkam1vpl8gg"))

(define rust-async-io-2.6.0
  (crate-source "async-io" "2.6.0"
                "1z16s18bm4jxlmp6rif38mvn55442yd3wjvdfhvx4hkgxf7qlss5"))

(define rust-async-io-stream-0.3.3
  (crate-source "async_io_stream" "0.3.3"
                "0k5rv51935p3il74q59hwaaid6sy9kv05vz3lw48jpgkrpgbkmxn"))

(define rust-async-lock-3.4.2
  (crate-source "async-lock" "3.4.2"
                "04c3xrrdrfrvh9v0ajxrangpy38qi76qq268zslphnxxjqjpy3r9"))

(define rust-async-process-2.5.0
  (crate-source "async-process" "2.5.0"
                "0xfswxmng6835hjlfhv7k0jrfp7czqxpfj6y2s5dsp05q0g94l7w"))

(define rust-async-signal-0.2.14
  (crate-source "async-signal" "0.2.14"
                "11dlpb15la279r5cazppy18gbk2xzzl60ahzl19m1kr0l2psmdaj"))

(define rust-async-stream-0.3.6
  (crate-source "async-stream" "0.3.6"
                "0xl4zqncrdmw2g6241wgr11dxdg4h7byy6bz3l6si03qyfk72nhb"))

(define rust-async-stream-impl-0.3.6
  (crate-source "async-stream-impl" "0.3.6"
                "0kaplfb5axsvf1gfs2gk6c4zx6zcsns0yf3ssk7iwni7bphlvhn7"))

(define rust-async-task-4.7.1
  (crate-source "async-task" "4.7.1"
                "1pp3avr4ri2nbh7s6y9ws0397nkx1zymmcr14sq761ljarh3axcb"))

(define rust-async-trait-0.1.89
  (crate-source "async-trait" "0.1.89"
                "1fsxxmz3rzx1prn1h3rs7kyjhkap60i7xvi0ldapkvbb14nssdch"))

(define rust-async-trait-0.1.92
  (crate-source "async-trait" "0.1.92"
                "0rqn5iga1hlv2lm8xzav1zhar46jb4dvx89i6kfv93kb53maxxl2"))

(define rust-async-tungstenite-0.32.1
  (crate-source "async-tungstenite" "0.32.1"
                "1m7bb021wa399a1c8xpyrkfjby6a5bq0d7v068hk855y71fl1k4a"))

(define rust-atoi-2.0.0
  (crate-source "atoi" "2.0.0"
                "0a05h42fggmy7h0ajjv6m7z72l924i7igbx13hk9d8pyign9k3gj"))

(define rust-atomic-waker-1.1.2
  (crate-source "atomic-waker" "1.1.2"
                "1h5av1lw56m0jf0fd3bchxq8a30xv0b4wv8s4zkp4s0i7mfvs18m"))

(define rust-audio-codec-algorithms-0.8.1
  (crate-source "audio-codec-algorithms" "0.8.1"
                "01vizdkmd32gcv6891d3fly9x030x6v5myxcj7266dwzabvfnm0j"))

(define rust-audioadapter-5.0.0
  (crate-source "audioadapter" "5.0.0"
                "1i4sxkxfai5d174x12zmj9j8jhhs095h12fhdr1bg0gnxpwjwafi"))

(define rust-audioadapter-buffers-5.2.0
  (crate-source "audioadapter-buffers" "5.2.0"
                "1kn8nf0j642wmxl0a5ca61k9mppckp5gh594ic7nv8mzlf0rla26"))

(define rust-audioadapter-sample-5.2.0
  (crate-source "audioadapter-sample" "5.2.0"
                "0zcd1smawqaldff2c68qi68v7riqfhgrpniv93n3bgpdykngln2j"))

(define rust-autocfg-1.5.0
  (crate-source "autocfg" "1.5.0"
                "1s77f98id9l4af4alklmzq46f21c980v13z2r1pcxx6bqgw0d1n0"))

(define rust-autocfg-1.5.1
  (crate-source "autocfg" "1.5.1"
                "0lqasy5i30flcgih1b50kvsk6z32g09r1q4ql7q81pj6228jy0zj"))

(define rust-aws-config-1.12.0
  (crate-source "aws-config" "1.12.0"
                "196agnjgflh2iv898b48ch9zykimig1piisybaqnsfpwm64b7mxq"))

(define rust-aws-credential-types-1.3.0
  (crate-source "aws-credential-types" "1.3.0"
                "0vjmpdhqyw293gqh0iwkkrlvnw3mynjncdmy8ksmfy7mvbzn8fg9"))

(define rust-aws-lc-rs-1.18.1
  (crate-source "aws-lc-rs" "1.18.1"
                "07k2hf51mp5sh47f3dbj5xkygqjr4rrr0j4743llsqwdb03x70dj"))

(define rust-aws-lc-rs-1.19.0
  (crate-source "aws-lc-rs" "1.19.0"
                "0lzbsbhak63niy7a1pdaj89af0p7wyricmkcir43q4040iwhd004"))

(define rust-aws-lc-sys-0.45.0
  ;; TODO: Unbundle aws-lc.
  (crate-source "aws-lc-sys" "0.45.0"
                "09qvqgsy424myj9g1xf1jwa726aqaspjq45qc0p9mmzsahxnrzwv"
                #:snippet '(delete-file-recursively "builder/prebuilt-nasm")))

(define rust-aws-lc-sys-0.47.0
  ;; TODO: Unbundle aws-lc.
  (crate-source "aws-lc-sys" "0.47.0"
                "0lig4i9c4n2f58zqxmczd2fh5i0v31j58cffjs344g3bqcmf7ywb"
                #:snippet '(delete-file-recursively "builder/prebuilt-nasm")))

(define rust-aws-runtime-1.9.2
  (crate-source "aws-runtime" "1.9.2"
                "0mv68aqj5ynk6hi1a93qi4h0hc63lxgp3md5yhlbb2243mx8aizg"))

(define rust-aws-sdk-bedrockruntime-1.143.0
  (crate-source "aws-sdk-bedrockruntime" "1.143.0"
                "0aahc3dg1dhzwkpa08ygd2i1pmvmzh2yydvmqzvvi9q3x6l66aj9"))

(define rust-aws-sdk-sagemakerruntime-1.113.0
  (crate-source "aws-sdk-sagemakerruntime" "1.113.0"
                "14lg3x2dj8kpjqswblpik8rlmpmks3m0si76fygc27xc3mkpgn6q"))

(define rust-aws-sdk-sso-1.109.0
  (crate-source "aws-sdk-sso" "1.109.0"
                "1awva6syssk8aqjpk366lcklzgqyab9km5wisvnjzbfrym6ygky3"))

(define rust-aws-sdk-ssooidc-1.111.0
  (crate-source "aws-sdk-ssooidc" "1.111.0"
                "0qfibpjr42kyqlh0mjsh2fr2v3qr0hh4pbha6l8vv4b1xlqyrc41"))

(define rust-aws-sdk-sts-1.114.0
  (crate-source "aws-sdk-sts" "1.114.0"
                "0jll1dmb1xmx81925r46d9gpwbh09fpdhszq9q6c6zhh4r878igg"))

(define rust-aws-sigv4-1.5.1
  (crate-source "aws-sigv4" "1.5.1"
                "17rh0x503bv7hkx9dyzyj1awbxvgpavidc7acgpww4bmmls24g3j"))

(define rust-aws-smithy-async-1.3.0
  (crate-source "aws-smithy-async" "1.3.0"
                "05mkpsracm2pz4dgl015aigx7zbiiangzf9489rr2j5mndzl0bph"))

(define rust-aws-smithy-eventstream-0.61.2
  (crate-source "aws-smithy-eventstream" "0.61.2"
                "13y2f33xq4q797rgs9q8zv5c8i8vjakmfdi8phqhlhk7np3jdrbd"))

(define rust-aws-smithy-http-0.64.0
  (crate-source "aws-smithy-http" "0.64.0"
                "0v9h42cixaqdcxdwph7rc3zwvlqmqdnrqh3ghpsszhv7vnd3v11p"))

(define rust-aws-smithy-json-0.63.0
  (crate-source "aws-smithy-json" "0.63.0"
                "1vyrq7yxp2111sxhd3ssap0k7yrnz8agmz0rk5r36jyv3895miix"))

(define rust-aws-smithy-observability-0.3.0
  (crate-source "aws-smithy-observability" "0.3.0"
                "037d69kd1mjygc2n0l07bhngk1vf59v4f4hnpy0safcmhs6371lf"))

(define rust-aws-smithy-query-0.62.0
  (crate-source "aws-smithy-query" "0.62.0"
                "0qmg1a0nk4m6s88mb0qqli2aws54fvcicynpy9nl7dra473lc8si"))

(define rust-aws-smithy-runtime-1.14.0
  (crate-source "aws-smithy-runtime" "1.14.0"
                "01p6sghfg0809c2h2qfqi608mmmfxylkkmiv6rfq4ap0626l6bmq"))

(define rust-aws-smithy-runtime-api-1.19.0
  (crate-source "aws-smithy-runtime-api" "1.19.0"
                "19473rrwd364kqpflrzrv4yqna4rw9vjr4xlmficc90iz4b0qwy0"))

(define rust-aws-smithy-runtime-api-macros-1.1.0
  (crate-source "aws-smithy-runtime-api-macros" "1.1.0"
                "1cvpvhkx0qccvacm1kmkll79qzz4fynjldyic2dsf76zglisl7i2"))

(define rust-aws-smithy-schema-0.2.0
  (crate-source "aws-smithy-schema" "0.2.0"
                "047r0ghia48ghfwniz1w3sgglig01wxn6hsf48rac9riwnjf0mkx"))

(define rust-aws-smithy-types-1.9.4
  (crate-source "aws-smithy-types" "1.9.4"
                "1iyzmrl442zmh4njxh3519mbsg3jgd0j02m8pfr40a2i9h0vzx5g"))

(define rust-aws-smithy-xml-0.62.0
  (crate-source "aws-smithy-xml" "0.62.0"
                "1n5p64dzvam7bwlmaf3khhx6wipvyn1d1rz6vnxcpqpyf8fgg16f"))

(define rust-aws-types-1.6.0
  (crate-source "aws-types" "1.6.0"
                "1z4nb1i1yj5mbxxgaaq084iha73flb3r9vdv9bwybsd6h9nkm7r0"))

(define rust-axum-0.8.8
  (crate-source "axum" "0.8.8"
                "1f4p0m04mgwpn8b40i9r5mgqxk6w11sv4yri6xfqk305nhyayllb"))

(define rust-axum-0.8.9
  (crate-source "axum" "0.8.9"
                "146df5x8dhczm1sp939gr3839220wl6rxc1k65bzc450z72ridii"))

(define rust-axum-core-0.5.6
  (crate-source "axum-core" "0.5.6"
                "1lcjhxysnbc64rh21ag9m9fpiryd1iwcdh9mwxz1yadiswqqziq8"))

(define rust-axum-macros-0.5.1
  (crate-source "axum-macros" "0.5.1"
                "1jhawa9d6pgkcqflbqz7vylv4ksh9wm31kdrcd1jrggv7g16i8ks"))

(define rust-axum-server-0.9.2
  (crate-source "axum-server" "0.9.2"
                "0m4hj10wqn1fm5svrmsjw1hb3r8xb0dj3yznkhm8v3sb6inhhrip"))

(define rust-backon-1.6.0
  (crate-source "backon" "1.6.0"
                "1vzphngmym91xh29x7px6vw1xgcv5vjzw86b9zy6ddkm329hxyyg"))

(define rust-backtrace-0.3.76
  (crate-source "backtrace" "0.3.76"
                "1mibx75x4jf6wz7qjifynld3hpw3vq6sy3d3c9y5s88sg59ihlxv"))

(define rust-base16ct-1.0.0
  (crate-source "base16ct" "1.0.0"
                "1xi6jy6y08hbxfy14pxjlxcggl9kfsvsn3jbyyk7lii4ss878c7x"))

(define rust-base64-0.13.1
  (crate-source "base64" "0.13.1"
                "1s494mqmzjb766fy1kqlccgfg2sdcjb6hzbvzqv2jw65fdi5h6wy"))

(define rust-base64-0.21.7
  (crate-source "base64" "0.21.7"
                "0rw52yvsk75kar9wgqfwgb414kvil1gn7mqkrhn9zf1537mpsacx"))

(define rust-base64-0.22.1
  (crate-source "base64" "0.22.1"
                "1imqzgh7bxcikp5vx3shqvw9j09g9ly0xr0jma0q66i52r7jbcvj"))

(define rust-base64-0.23.1
  (crate-source "base64" "0.23.1"
                "19cdw4vh3d8qndbxjmbf6ddvmpicyddg704b4fjxjlchz7ncs1xc"))

(define rust-base64-simd-0.8.0
  (crate-source "base64-simd" "0.8.0"
                "15cihnjqpxy0h7llpk816czyp5z613yrvsivw9i8f5vkivkvp6ik"))

(define rust-base64ct-1.8.3
  (crate-source "base64ct" "1.8.3"
                "01nyyyx84bhwrcc168hn47d8gvz2pzpv3y3lmck7mq4hw5vh3x9a"))

(define rust-basic-toml-0.1.10
  (crate-source "basic-toml" "0.1.10"
                "12hp59jl28kk229q4sqx6v4fc9p66v8i2byi0vlc9922h9g6fqms"))

(define rust-bat-0.26.1
  (crate-source "bat" "0.26.1"
                "028d7gqblrlwab6d7y46f5xm199nky9x9f4l2vz7m0mn9lbd0rng"))

(define rust-bincode-1.3.3
  (crate-source "bincode" "1.3.3"
                "1bfw3mnwzx5g1465kiqllp5n4r10qrqy88kdlp3jfwnq2ya5xx5i"))

(define rust-bindgen-0.72.1
  (crate-source "bindgen" "0.72.1"
                "15bq73y3wd3x3vxh3z3g72hy08zs8rxg1f0i1xsrrd6g16spcdwr"))

(define rust-bit-field-0.10.3
  (crate-source "bit_field" "0.10.3"
                "1ikhbph4ap4w692c33r8bbv6yd2qxm1q3f64845grp1s6b3l0jqy"))

(define rust-bit-set-0.8.0
  (crate-source "bit-set" "0.8.0"
                "18riaa10s6n59n39vix0cr7l2dgwdhcpbcm97x1xbyfp1q47x008"))

(define rust-bit-vec-0.8.0
  (crate-source "bit-vec" "0.8.0"
                "1xxa1s2cj291r7k1whbxq840jxvmdsq9xgh7bvrxl46m80fllxjy"))

(define rust-bit-vec-0.9.1
  (crate-source "bit-vec" "0.9.1"
                "0l9zc1dkjmqykbfx1j14rnfy9rl1pjj5hwjs8j311zn1lby9h5xp"))

(define rust-bitflags-1.3.2
  (crate-source "bitflags" "1.3.2"
                "12ki6w8gn1ldq7yz9y680llwk5gmrhrzszaa17g1sbrw2r2qvwxy"))

(define rust-bitflags-2.11.0
  (crate-source "bitflags" "2.11.0"
                "1bwjibwry5nfwsfm9kjg2dqx5n5nja9xymwbfl6svnn8jsz6ff44"))

(define rust-bitflags-2.13.0
  (crate-source "bitflags" "2.13.0"
                "1y239gpvl061rfvav7jds8mjs42kmwi39is7yx5d1qw3hvp8nf5l"))

(define rust-bitflags-2.13.2
  (crate-source "bitflags" "2.13.2"
                "01hbgjwvid66850fzi76mvn5f2bqycx6sf165ng1kfjqq9bl1v9x"))

(define rust-blake3-1.8.3
  (crate-source "blake3" "1.8.3"
                "0b9ay320z90xs5hyk48l1v3208yyvdy3gs3nnlb7xyxkaxyyys14"))

(define rust-blake3-1.8.7
  (crate-source "blake3" "1.8.7"
                "1bi7m95sggkkcmlyiykflbb37v84cgzkm283r1yrfxhzq57lb7kd"))

(define rust-block-buffer-0.10.4
  (crate-source "block-buffer" "0.10.4"
                "0w9sa2ypmrsqqvc20nhwr75wbb5cjr4kkyhpjm1z1lv2kdicfy1h"))

(define rust-block-buffer-0.12.1
  (crate-source "block-buffer" "0.12.1"
                "1ak0cvmxz3yifqmzv6aba9606brsz7d5g3piv5xdcvjsx7dwgxnj"))

(define rust-block-padding-0.4.2
  (crate-source "block-padding" "0.4.2"
                "12q66364a5j80iqsi9jg8c447xp7inavmd1qlkw96kpg4b81s3vi"))

(define rust-block2-0.6.2
  (crate-source "block2" "0.6.2"
                "1xcfllzx6c3jc554nmb5qy6xmlkl6l6j5ib4wd11800n0n3rvsyd"))

(define rust-blocking-1.7.0
  (crate-source "blocking" "1.7.0"
                "1ykd0gj18r4v4b8r692hds5dsg2w6y9fq4nlxs2l7fbcvwll63m7"))

(define rust-boa-ast-0.22.0
  (crate-source "boa_ast" "0.22.0"
                "1msfr84vdgxq2nkg11bbak4lpzl10x68gia6ic8llaspj2hb08cj"))

(define rust-boa-engine-0.22.0
  (crate-source "boa_engine" "0.22.0"
                "1nb0gg4lpmwgd6wp2lhz19ik87d581a1lzmnmmldz6a2vizsysjx"))

(define rust-boa-gc-0.22.0
  (crate-source "boa_gc" "0.22.0"
                "0rnrn5vifz606z53m6njfxhm1fry7asmk14cjz8h445bb2ai30mg"))

(define rust-boa-interner-0.22.0
  (crate-source "boa_interner" "0.22.0"
                "1lccnx97ggm6w9hc7i1l1kagzsmhb2kw0hvy078bfp0zg4g66z1i"))

(define rust-boa-macros-0.22.0
  (crate-source "boa_macros" "0.22.0"
                "0p7sqa72s03cl5v9l33maq1r4xxhgdb8kkv72d2bgx601m2gv0mq"))

(define rust-boa-parser-0.22.0
  (crate-source "boa_parser" "0.22.0"
                "1kzv26g92jl6zasj1jg8nh8g5vg96jjkxys70laa5dybr2rq27k4"))

(define rust-boa-string-0.22.0
  (crate-source "boa_string" "0.22.0"
                "03icfvpzpxlvfhfm2cdigi9cl21ibmn53z6bg9ag4nzzpk18dgrh"))

(define rust-bon-3.10.1
  (crate-source "bon" "3.10.1"
                "1jdvkpv70av7pzx2lnh812hw0cqv0k1lc4qx5hlzr8n3fw6zxsk0"))

(define rust-bon-macros-3.10.1
  (crate-source "bon-macros" "3.10.1"
                "1xlzd5ghqkxg6ql14csgpnn057i6xxsxd18rqh9f3bmav0qrc3xx"))

(define rust-borrow-or-share-0.2.4
  (crate-source "borrow-or-share" "0.2.4"
                "0v0nygw2hbzpbzj7lgk5fnvzxssnh1asnm98ii652x0qmm73c2yw"))

(define rust-brotli-8.0.4
  (crate-source "brotli" "8.0.4"
                "1cv6f4hdivllg34slvbwy645p1zidbxwpp1vh8jiwyha0sn1mjaw"))

(define rust-brotli-decompressor-5.0.3
  (crate-source "brotli-decompressor" "5.0.3"
                "10rm4pyqnznh192nzsjl4dh6bjgzglsadcl676y6f6gy2nnaqcis"))

(define rust-bs58-0.5.1
  (crate-source "bs58" "0.5.1"
                "1x3v51n5n2s3l0rgrsn142akdf331n2qsa75pscw71fi848vm25z"))

(define rust-bstr-1.12.1
  (crate-source "bstr" "1.12.1"
                "1arc1v7h5l86vd6z76z3xykjzldqd5icldn7j9d3p7z6x0d4w133"))

(define rust-bstr-1.13.1
  (crate-source "bstr" "1.13.1"
                "0pxyrnp8nb2iwcbadzird7xr2awrbjzi2jwqx47f4i22q531pcvb"))

(define rust-bumpalo-3.20.2
  (crate-source "bumpalo" "3.20.2"
                "1jrgxlff76k9glam0akhwpil2fr1w32gbjdf5hpipc7ld2c7h82x"))

(define rust-bumpalo-3.20.3
  (crate-source "bumpalo" "3.20.3"
                "0jc6va3nwcqikm7chnpdv1s87my3gs2j7g1sc7g3k91brg3arxbj"))

(define rust-bytecount-0.6.9
  (crate-source "bytecount" "0.6.9"
                "0pinq0n8zza8qr2lyc3yf17k963129kdbf0bwnmvdk1bpvh14n0p"))

(define rust-bytemuck-1.25.0
  (crate-source "bytemuck" "1.25.0"
                "1v1z32igg9zq49phb3fra0ax5r2inf3aw473vldnm886sx5vdvy8"))

(define rust-bytemuck-1.25.2
  (crate-source "bytemuck" "1.25.2"
                "15rp2m7j7kq22s76cbjwmrkd5r8lvacnm0mnrj013cnzka22x0wm"))

(define rust-bytemuck-derive-1.12.1
  (crate-source "bytemuck_derive" "1.12.1"
                "17379imphax0d85jzkc50acw746mw89hjbrxqxlw1wmnhxjqj7va"))

(define rust-byteorder-1.5.0
  (crate-source "byteorder" "1.5.0"
                "0jzncxyf404mwqdbspihyzpkndfgda450l0893pz5xj685cg5l0z"))

(define rust-byteorder-lite-0.1.0
  (crate-source "byteorder-lite" "0.1.0"
                "15alafmz4b9az56z6x7glcbcb6a8bfgyd109qc3bvx07zx4fj7wg"))

(define rust-bytes-1.11.1
  (crate-source "bytes" "1.11.1"
                "0czwlhbq8z29wq0ia87yass2mzy1y0jcasjb8ghriiybnwrqfx0y"))

(define rust-bytes-1.12.2
  (crate-source "bytes" "1.12.2"
                "0z6xjs7a66qmhag9nlvv8m4wnk370c8cg8l4qqr8fbay06yzwvbp"))

(define rust-bytes-utils-0.1.4
  (crate-source "bytes-utils" "0.1.4"
                "0dcd0lxfpj367j9nwm7izj4mkib3slg61rg4wqmpw0kvfnlf7bvx"))

(define rust-bytesize-1.3.3
  (crate-source "bytesize" "1.3.3"
                "0nb645ma48nwsv1piylzcza0avjp435sl8krhyws3q18kv5ap4rf"))

(define rust-bzip2-0.6.1
  (crate-source "bzip2" "0.6.1"
                "0v1lgjxy944fdvsl97wmqs7f288crv7xddalk6y82jpk4jn3z9gk"))

(define rust-camino-1.2.6
  (crate-source "camino" "1.2.6"
                "14g55g2pn08yb29rqq8nqdbp4cial62x1bn87jga652c9c7d7fmv"))

(define rust-candle-core-0.11.1
  (crate-source "candle-core" "0.11.1"
                "09dkrp1db92mpvyr7lqi3p6013pws58gicrgnvmzkbpvgkl8n76i"))

(define rust-candle-kernels-0.11.1
  (crate-source "candle-kernels" "0.11.1"
                "0laq65qd05xs4phckk3rdxcxldhlkh1ws9sjb471lfswr6p5gh4d"))

(define rust-candle-metal-kernels-0.11.1
  (crate-source "candle-metal-kernels" "0.11.1"
                "0cjrfpnyqm2lzcz1bymqlbwvvr0mapw04a62zrvvcgxi7ygxz7vf"))

(define rust-candle-nn-0.11.1
  (crate-source "candle-nn" "0.11.1"
                "0pm0m6q80z7p36s7c0a468l9mclxw53cjg6zgdy49hj7fpksnzs3"))

(define rust-candle-transformers-0.11.1
  (crate-source "candle-transformers" "0.11.1"
                "1cl7f63aqyshg7sbxhrp5qrisrmv7lmqb8z8ji7xzmr3mjz1l7ib"))

(define rust-cargo-metadata-0.23.1
  (crate-source "cargo_metadata" "0.23.1"
                "1sddycfscjy47av3ykzykqgz8zjds0i00gcxs76vw4x1n0bpv67g"))

(define rust-cargo-platform-0.3.3
  (crate-source "cargo-platform" "0.3.3"
                "1fm418dzcc5rm8qm8a5vlrql7vamflwic3m05vhzl5crfgd6206x"))

(define rust-cast-0.3.0
  (crate-source "cast" "0.3.0"
                "1dbyngbyz2qkk0jn2sxil8vrz3rnpcj142y184p9l4nbl9radcip"))

(define rust-castaway-0.2.4
  (crate-source "castaway" "0.2.4"
                "0nn5his5f8q20nkyg1nwb40xc19a08yaj4y76a8q2y3mdsmm3ify"))

(define rust-cbc-0.2.1
  (crate-source "cbc" "0.2.1"
                "15l8zvdhfazl994ijjww6b8z0p4a7jrqhb44xc5ixlc8bzpcjbff"))

(define rust-cc-1.2.57
  (crate-source "cc" "1.2.57"
                "08q464b62d03zm7rgiixavkrh5lzfq18lwf884vgycj9735d23bs"))

(define rust-cc-1.4.6
  (crate-source "cc" "1.4.6"
                "1x7za83rw7kd1vmpcc3bsfzp4zzazpr6n7w2i8zxqq63sr10zsx3"))

(define rust-cesu8-1.1.0
  (crate-source "cesu8" "1.1.0"
                "0g6q58wa7khxrxcxgnqyi9s1z2cjywwwd3hzr5c55wskhx6s0hvd"))

(define rust-cexpr-0.6.0
  (crate-source "cexpr" "0.6.0"
                "0rl77bwhs5p979ih4r0202cn5jrfsrbgrksp40lkfz5vk1x3ib3g"))

(define rust-cfb-0.14.0
  (crate-source "cfb" "0.14.0"
                "1qzckkss8bym4rqq4iwwp2nc5jay53nqnspx4l41phz9vamxqix3"))

(define rust-cfg-aliases-0.2.1
  (crate-source "cfg_aliases" "0.2.1"
                "092pxdc1dbgjb6qvh83gk56rkic2n2ybm4yvy76cgynmzi3zwfk1"))

(define rust-cfg-aliases-0.2.2
  (crate-source "cfg_aliases" "0.2.2"
                "09rm3dv28gbsal7w6q76lg2nfyn8wp789ska9b8vr1w750xfhygh"))

(define rust-cfg-if-0.1.10
  (crate-source "cfg-if" "0.1.10"
                "08h80ihs74jcyp24cd75wwabygbbdgl05k6p5dmq8akbr78vv1a7"))

(define rust-cfg-if-1.0.4
  (crate-source "cfg-if" "1.0.4"
                "008q28ajc546z5p2hcwdnckmg0hia7rnx52fni04bwqkzyrghc4k"))

(define rust-chacha20-0.10.2
  (crate-source "chacha20" "0.10.2"
                "01hvvbgdmqkcgs2s4f12s9wa5h2gbq05rqvypv61azlwd55mxhv5"
                #:snippet '(delete-file-recursively "tests")))

(define rust-chrono-0.4.44
  (crate-source "chrono" "0.4.44"
                "1c64mk9a235271j5g3v4zrzqqmd43vp9vki7vqfllpqf5rd0fwy6"))

(define rust-chrono-0.4.45
  (crate-source "chrono" "0.4.45"
                "09rkcgk6is2sdhqs9142zv8xqnj8ryx8m9hknllqwyv9wxi9x9qs"))

(define rust-chrono-tz-0.10.4
  (crate-source "chrono-tz" "0.10.4"
                "1hr6rmdvqwgk748g2f69mnk97fzhdkfzaczvdn0wz4pdjy2rl4x6"))

(define rust-cipher-0.4.4
  (crate-source "cipher" "0.4.4"
                "1b9x9agg67xq5nq879z66ni4l08m6m3hqcshk37d4is4ysd3ngvp"))

(define rust-cipher-0.5.2
  (crate-source "cipher" "0.5.2"
                "0v7sic43nmz4rgql62wmxq0z63s80gnmd0w5q1vlhw6djcn2mkz8"))

(define rust-clang-sys-1.9.1
  (crate-source "clang-sys" "1.9.1"
                "12kqa3wywpxw3jk7n2dqz9fjm8p0qczx37y0yib3nwc0njkqnyhm"))

(define rust-clap-4.6.9
  (crate-source "clap" "4.6.9"
                "0z1k2mq1fdh3vj2c0fafs8ql8i5644dwl32pinv2q6dycl5mqk44"))

(define rust-clap-builder-4.6.7
  (crate-source "clap_builder" "4.6.7"
                "0kbhai5rv1vj9r4np52g2b9fmhvy3y82digs9v40c57bgbxrf1zc"))

(define rust-clap-complete-4.6.12
  (crate-source "clap_complete" "4.6.12"
                "0j3q33q3kalkglzi94j4aiznjz3jq4cspl8l3ka1h07jhc1j0dba"))

(define rust-clap-complete-nushell-4.6.3
  (crate-source "clap_complete_nushell" "4.6.3"
                "0c91i57qlh6r2k3ri5r0vpdgdqrq68m8ayxmykj5r1vcdsvcfwi5"))

(define rust-clap-derive-4.6.9
  (crate-source "clap_derive" "4.6.9"
                "1mqc10w212v411pm03kmaiabv71b51g95005qsl9r6wl3zqp9hdl"))

(define rust-clap-lex-1.1.1
  (crate-source "clap_lex" "1.1.1"
                "11k4m4ngn39iz39lnq6nn6kyxzp62mnm1d86qfad3q0vlk33n4qw"))

(define rust-clap-mangen-0.3.4
  (crate-source "clap_mangen" "0.3.4"
                "0vfs63mvrdhm9ayhhnzg2aanmf4rb2pvj9ryd48z48qpgf8aidm3"))

(define rust-cliclack-0.5.7
  (crate-source "cliclack" "0.5.7"
                "147kybw69327n0di7rxzg7rl9jzaj39np5m7vzxpn9dg5gmig87m"))

(define rust-clipboard-win-5.4.3
  (crate-source "clipboard-win" "5.4.3"
                "16isdlcwrj0jgjs5k5c0jvr15mqrs1knlyms2bdcrzk6hj3zfah5"))

(define rust-clircle-0.6.1
  (crate-source "clircle" "0.6.1"
                "06mccyq791x9gznl9cxd9w27wn1jm53rn2sqv2zbjvxl4pvk94vx"))

(define rust-cmake-0.1.57
  (crate-source "cmake" "0.1.57"
                "0zgg10qgykig4nxyf7whrqfg7fkk0xfxhiavikmrndvbrm23qi3m"))

(define rust-cmake-0.1.58
  (crate-source "cmake" "0.1.58"
                "0y06zxw5sv1p5vvpp5rz1qwbrq7ccawrl09nqy5ahx1a5418mxy0"))

(define rust-cmov-0.5.4
  (crate-source "cmov" "0.5.4"
                "0yh22sqdvcdrfbhvnja4kaq5dyklpb4s70w5r6rplfdw4jna17hc"))

(define rust-cms-0.2.3
  (crate-source "cms" "0.2.3"
                "0c5733qqaf3cdg8ykkczwk2x6pllpa4lrhs5kii1jlpxmccw6xvv"))

(define rust-cobs-0.3.0
  (crate-source "cobs" "0.3.0"
                "18f0kxxa1fqb8pz2dxwssnhsrvhrs5j4p8xllgin5d7h36sn3a8g"))

(define rust-color-quant-1.1.0
  (crate-source "color_quant" "1.1.0"
                "12q1n427h2bbmmm1mnglr57jaz2dj9apk0plcxw7nwqiai7qjyrx"))

(define rust-colorchoice-1.0.5
  (crate-source "colorchoice" "1.0.5"
                "0w75k89hw39p0mnnhlrwr23q50rza1yjki44qvh2mgrnj065a1qx"))

(define rust-colored-3.1.1
  (crate-source "colored" "3.1.1"
                "0d5cpbgvyvmmky199s885s6385ykd75q6qg3d2kcxjxq563ldygs"))

(define rust-combine-4.6.7
  (crate-source "combine" "4.6.7"
                "1z8rh8wp59gf8k23ar010phgs0wgf5i8cx4fg01gwcnzfn5k0nms"))

(define rust-combine-4.6.8
  (crate-source "combine" "4.6.8"
                "0ppwzwdmszpan9ybx1myc6ldg5zih2sazf9idckdxrh9gn9j1hyg"))

(define rust-comfy-table-8.0.1
  (crate-source "comfy-table" "8.0.1"
                "1p9pari1q1sbbv9pia75ig02k2ypbsja9b6xdrkh0pjs76nlcsmr"))

(define rust-compact-str-0.9.1
  (crate-source "compact_str" "0.9.1"
                "1aq0vx3xnaxf9k8p1pwch5v5av0xj2ddq2av25aa76jd4z1d3zcx"))

(define rust-compression-codecs-0.4.42
  (crate-source "compression-codecs" "0.4.42"
                "045wjdqcigm66k6bj8i2kxfnvn03igqdyzmriwnyf6xprf2p0z15"))

(define rust-compression-core-0.4.33
  (crate-source "compression-core" "0.4.33"
                "056ll4gqcx1kfkg0837j2nni7n8i3m3ns3rc20nw7b7nm57cr33f"))

(define rust-concurrent-queue-2.5.0
  (crate-source "concurrent-queue" "2.5.0"
                "0wrr3mzq2ijdkxwndhf79k952cp4zkz35ray8hvsxl96xrx1k82c"))

(define rust-console-0.16.6
  (crate-source "console" "0.16.6"
                "1qv4mgi3kyvasw15mj9lcn14skrqg6m4vbxmm0kc24scfxb4jsp9"))

(define rust-console-api-0.9.0
  (crate-source "console-api" "0.9.0"
                "1lr09fzbaq8gf8wmlbd5k3v3y5h1d7zhs78cj462yzk6nr4rfng8"))

(define rust-console-subscriber-0.5.0
  (crate-source "console-subscriber" "0.5.0"
                "14kmygqvdrks4jmr8ln6wwlgfi199h8q1hxnl5bh95nxv2viajgv"))

(define rust-const-oid-0.10.2
  (crate-source "const-oid" "0.10.2"
                "0p7m286mp8aai4sa72g7ji6qm0d4ns8wg4i4b2hj9p9615zm3vx6"))

(define rust-const-oid-0.9.6
  (crate-source "const-oid" "0.9.6"
                "1y0jnqaq7p2wvspnx7qj76m7hjcqpz73qzvr9l2p9n2s51vr6if2"))

(define rust-const-panic-0.2.15
  (crate-source "const_panic" "0.2.15"
                "0lp6i96dnbpal6k6zdmlpmwa2zgbrpwnjff46jpf7514qjmcsqp2"))

(define rust-const-panic-0.2.17
  (crate-source "const_panic" "0.2.17"
                "18yaswwm286qndxr174y4m3gwv5k3h9352bg94y1ds7c52azf0wn"))

(define rust-const-str-1.1.0
  (crate-source "const-str" "1.1.0"
                "0br169v5x31pljc2wg5yrh0r83r7dv4cgpfd61161ncfjk4jrw8q"))

(define rust-constant-time-eq-0.4.2
  (crate-source "constant_time_eq" "0.4.2"
                "16zamq60dq80k3rqlzh9j9cpjhishmh924lnwbplgrnmkkvfylix"))

(define rust-constant-time-eq-0.6.1
  (crate-source "constant_time_eq" "0.6.1"
                "1nbi63dr76nlkx8z0d409rkarl20x6239rykrjix0rfzfnqzxdly"))

(define rust-content-inspector-0.2.4
  (crate-source "content_inspector" "0.2.4"
                "0f1gwv4axxw9wck4a4jxlkm7xjjakb3616isll2k0s4chmpadgdp"))

(define rust-convert-case-0.10.0
  (crate-source "convert_case" "0.10.0"
                "1fff1x78mp2c233g68my0ag0zrmjdbym8bfyahjbfy4cxza5hd33"))

(define rust-cookie-0.18.3
  (crate-source "cookie" "0.18.3"
                "12jzc4ihcd1dabk7xfga55b8kcdbsjal7gcqdxf7vv7f61n2spym"))

(define rust-cookie-store-0.22.1
  (crate-source "cookie_store" "0.22.1"
                "01jjqwlg3v76b627ar6mm8bgshjv51kag16swg5cc3k1rw1w3chm"))

(define rust-cordyceps-0.3.5
  (crate-source "cordyceps" "0.3.5"
                "0qcjr9crbys6sj5l9qhvv06gmiq3fawv4wh1z8l9c5qxrbhbg6jv"))

(define rust-core-detect-1.0.0
  (crate-source "core_detect" "1.0.0"
                "0j0xp1j6f9lrp4ybylc3d0zdg8jq2hkmr1122qyil14qk84q13vz"))

(define rust-core-foundation-0.10.1
  (crate-source "core-foundation" "0.10.1"
                "1xjns6dqf36rni2x9f47b65grxwdm20kwdg9lhmzdrrkwadcv9mj"))

(define rust-core-foundation-0.9.4
  (crate-source "core-foundation" "0.9.4"
                "13zvbbj07yk3b61b8fhwfzhy35535a583irf23vlcg59j7h9bqci"))

(define rust-core-foundation-sys-0.8.7
  (crate-source "core-foundation-sys" "0.8.7"
                "12w8j73lazxmr1z0h98hf3z623kl8ms7g07jch7n4p8f9nwlhdkp"))

(define rust-countio-0.3.0
  (crate-source "countio" "0.3.0"
                "1jyyxxpvjwy7cia3h0s90678j3wm9xj1as9gv00lqx0xbpp2lw5r"))

(define rust-cow-utils-0.1.3
  (crate-source "cow-utils" "0.1.3"
                "0y9cxf0hm2hy4bn050wl2785md5q4i5gy9asjq006ip1mwjfyys1"))

(define rust-cpp-demangle-0.5.1
  (crate-source "cpp_demangle" "0.5.1"
                "1vwx8a999mpqywx0736v54909y52x77w1myjsr6cnmpa69630rq6"))

(define rust-cpubits-0.1.1
  (crate-source "cpubits" "0.1.1"
                "1bh6rvanxm00myf1rmnh44hq2jdxn69971c92s4klz0k76f5zf0m"))

(define rust-cpufeatures-0.2.17
  (crate-source "cpufeatures" "0.2.17"
                "10023dnnaghhdl70xcds12fsx2b966sxbxjq5sxs49mvxqw5ivar"))

(define rust-cpufeatures-0.3.0
  (crate-source "cpufeatures" "0.3.0"
                "00fjhygsqmh4kbxxlb99mcsbspxcai6hjydv4c46pwb67wwl2alb"))

(define rust-cpufeatures-0.3.1
  (crate-source "cpufeatures" "0.3.1"
                "0rkm1l35jy1z1yfg723fddsxc7vr0gc1hhfvc138hnqiwc58p8jw"))

(define rust-crc-3.4.0
  (crate-source "crc" "3.4.0"
                "03dsq5qsv86m35ikg84l80d00wnkjm8q4pjxgac0vaqjrnhs5f2y"))

(define rust-crc-catalog-2.5.0
  (crate-source "crc-catalog" "2.5.0"
                "0lq8dl60g457za8la86pak6i7ydxanm2lrpkqh5kyjkbz7m9hxi1"))

(define rust-crc-fast-1.10.0
  (crate-source "crc-fast" "1.10.0"
                "19fv025y2yb0hrvirvfqb3zkrigr56v0b2n67akpsnksx61j8nz7"))

(define rust-crc32fast-1.5.0
  (crate-source "crc32fast" "1.5.0"
                "04d51liy8rbssra92p0qnwjw8i9rm9c4m3bwy19wjamz1k4w30cl"))

(define rust-crc32fast-1.5.2
  (crate-source "crc32fast" "1.5.2"
                "0y0f955n2hr5a8rd9nw9sr23nhjc42ddx3bjc47dnlmqssgpk9q1"))

(define rust-croner-3.0.1
  (crate-source "croner" "3.0.1"
                "0xn5adii12hp4vvbyvn6q73d2xbz138jimavw5kbyvl47p6jp92a"))

(define rust-crossbeam-channel-0.5.15
  (crate-source "crossbeam-channel" "0.5.15"
                "1cicd9ins0fkpfgvz9vhz3m9rpkh6n8d3437c3wnfsdkd3wgif42"))

(define rust-crossbeam-channel-0.5.17
  (crate-source "crossbeam-channel" "0.5.17"
                "1wcy7y77hw7z5m140114iqxb90gsq062djd9zpkndisvgcrcrc4q"))

(define rust-crossbeam-deque-0.8.8
  (crate-source "crossbeam-deque" "0.8.8"
                "06kip6ay8wcx5y4flg6wxbnyd44ay8308c8lf8y3iglh6v3kybv2"))

(define rust-crossbeam-epoch-0.9.21
  (crate-source "crossbeam-epoch" "0.9.21"
                "17bdp2linl0milbmx00s3bda3fphgc85im1gqwa3p6hhhw39hx6w"))

(define rust-crossbeam-queue-0.3.14
  (crate-source "crossbeam-queue" "0.3.14"
                "1bizbcv98anbink3gr3xhnb757d9vj6pcv7df2f4hybl5xvbvs03"))

(define rust-crossbeam-utils-0.8.21
  (crate-source "crossbeam-utils" "0.8.21"
                "0a3aa2bmc8q35fb67432w16wvi54sfmb69rk9h5bhd18vw0c99fh"))

(define rust-crossbeam-utils-0.8.23
  (crate-source "crossbeam-utils" "0.8.23"
                "1ilan2nw7fvka8hki80fr57a5dgd4mvcsvwq60437j6yvlwyw7m3"))

(define rust-crossterm-0.29.0
  (crate-source "crossterm" "0.29.0"
                "0yzqxxd90k7d2ac26xq1awsznsaq0qika2nv1ik3p0vzqvjg5ffq"))

(define rust-crossterm-winapi-0.9.1
  (crate-source "crossterm_winapi" "0.9.1"
                "0axbfb2ykbwbpf1hmxwpawwfs8wvmkcka5m561l7yp36ldi7rpdc"))

(define rust-crunchy-0.2.4
  (crate-source "crunchy" "0.2.4"
                "1mbp5navim2qr3x48lyvadqblcxc1dm0lqr0swrkkwy2qblvw3s6"))

(define rust-crypto-common-0.1.7
  (crate-source "crypto-common" "0.1.7"
                "02nn2rhfy7kvdkdjl457q2z0mklcvj9h662xrq6dzhfialh2kj3q"))

(define rust-crypto-common-0.2.2
  (crate-source "crypto-common" "0.2.2"
                "0lql5wjlrjkd3r0w32rwbgqfmgg84ms3h65ldnlckmkc3nb4qvnf"))

(define rust-ctor-1.0.14
  (crate-source "ctor" "1.0.14"
                "1x70wiws6i947v3phh8b70hrdn17xyijp2wv863x12b4ygciwsga"))

(define rust-ctor-1.0.3
  (crate-source "ctor" "1.0.3"
                "1051dzxswyb03dqd78hgc2s19jm7rl6zvj65nzzjyan1nyrd492w"))

(define rust-ctr-0.9.2
  (crate-source "ctr" "0.9.2"
                "0d88b73waamgpfjdml78icxz45d95q7vi2aqa604b0visqdfws83"))

(define rust-ctutils-0.4.6
  (crate-source "ctutils" "0.4.6"
                "0sjgvbrcgk69pz3745la7pi8xy142ii5ngg08vzkjvwyschrsgpy"))

(define rust-cudaforge-0.1.6.e7c1967
  (origin
    (method git-fetch)
    (uri (git-reference (url "https://github.com/jbg/cudaforge")
                        (commit "e7c1967340e40673db98dc9e17da0f04834a456f")))
    (file-name (git-file-name "rust-cudaforge" "0.1.6.e7c1967"))
    (sha256 (base32 "0dnc9dqgpw8ix4k6v207z2xrj76bdrn1219ihhlikw3lzjcvyiy3"))))

(define rust-cudarc-0.19.10
  (crate-source "cudarc" "0.19.10"
                "0qlmx390rfh11ds9wvhc81l383q4kgnarhr94yksvp9pw0fvynbk"))

(define rust-curve25519-dalek-5.1.0
  (crate-source "curve25519-dalek" "5.1.0"
                "0vsizwph4h6ysh5w5fkz064syiqm9yfymx8cmijys9knkddamhcl"))

(define rust-curve25519-dalek-derive-0.1.1
  (crate-source "curve25519-dalek-derive" "0.1.1"
                "1cry71xxrr0mcy5my3fb502cwfxy6822k4pm19cwrilrg7hq4s7l"))

(define rust-daachorse-3.0.3
  (crate-source "daachorse" "3.0.3"
                "0gas8mv4mslk8izw7v4fnq9c0jlh1d2acsl0l83wqcxwxd7j052n"))

(define rust-darling-0.20.11
  (crate-source "darling" "0.20.11"
                "1vmlphlrlw4f50z16p4bc9p5qwdni1ba95qmxfrrmzs6dh8lczzw"))

(define rust-darling-0.23.0
  (crate-source "darling" "0.23.0"
                "179fj6p6ajw4dnkrik51wjhifxwy02x5zhligyymcb905zd17bi5"))

(define rust-darling-0.24.1
  (crate-source "darling" "0.24.1"
                "1v625grpyqddgaslgc0kzha41vzqy91yyg80ra9vjc363f8ga5zd"))

(define rust-darling-core-0.20.11
  (crate-source "darling_core" "0.20.11"
                "0bj1af6xl4ablnqbgn827m43b8fiicgv180749f5cphqdmcvj00d"))

(define rust-darling-core-0.23.0
  (crate-source "darling_core" "0.23.0"
                "1c033vrks38vpw8kwgd5w088dsr511kfz55n9db56prkgh7sarcq"))

(define rust-darling-core-0.24.1
  (crate-source "darling_core" "0.24.1"
                "1zyxlb9ypzb3pzm0l8jy09x2kvd7x7qd50b1z0caxal5fk7y4dv8"))

(define rust-darling-macro-0.20.11
  (crate-source "darling_macro" "0.20.11"
                "1bbfbc2px6sj1pqqq97bgqn6c8xdnb2fmz66f7f40nrqrcybjd7w"))

(define rust-darling-macro-0.23.0
  (crate-source "darling_macro" "0.23.0"
                "13fvzji9xyp304mgq720z5l0xgm54qj68jibwscagkynggn88fdc"))

(define rust-darling-macro-0.24.1
  (crate-source "darling_macro" "0.24.1"
                "1197l1qqsxssys3nnz58x36nv5kzpbjipsxv6dw2yazh7rf17ira"))

(define rust-dary-heap-0.3.9
  (crate-source "dary_heap" "0.3.9"
                "1ghfwvax6l79bfc2vgkh1qir49bwg81byyxpr2bg05f1bcr3l7lb"))

(define rust-dashmap-6.2.1
  (crate-source "dashmap" "6.2.1"
                "1705w9fx4g30287dx2b0xlmy86l29hnvipba2y5cfq920rf1sdp6"))

(define rust-data-encoding-2.11.1
  (crate-source "data-encoding" "2.11.1"
                "01hzn6jwv19320gvk85vvvay5ljhx12srvicz292fvpl3mas90s5"))

(define rust-data-encoding-macro-0.1.21
  (crate-source "data-encoding-macro" "0.1.21"
                "1n6wds83d2hd57m7jank8k5qvkrz1i6f102kabhk4iiwpgn2g8f6"))

(define rust-data-encoding-macro-internal-0.1.19
  (crate-source "data-encoding-macro-internal" "0.1.19"
                "1bafkga6xrhw6iphcsx9cb9vxqyh5wm3znqmflr8ngkqa6lh6kn5"))

(define rust-dbus-0.9.12
  (crate-source "dbus" "0.9.12"
                "0bmk4bn1r8isjxbl780nkdd7grjq2r7125g3r34l0hwcrh1rzdis"))

(define rust-dbus-secret-service-4.1.0
  (crate-source "dbus-secret-service" "4.1.0"
                "19jgbqb841kbzmfgaqnbbhsc5ijck7fzl3zvgqyyb2bqvyg512vh"))

(define rust-deadpool-0.12.3
  (crate-source "deadpool" "0.12.3"
                "06wvsfyni5f04ia6jczgjnpkq4w91cnjjdz10mpq93gcsv8v3qhb"))

(define rust-deadpool-runtime-0.1.4
  (crate-source "deadpool-runtime" "0.1.4"
                "0arbchl5j887hcfvjy4gq38d32055s5cf7pkpmwn0lfw3ss6ca89"))

(define rust-debugid-0.8.0
  (crate-source "debugid" "0.8.0"
                "13f15dfvn07fa7087pmacixqqv0lmj4hv93biw4ldr48ypk55xdy"))

(define rust-defmt-1.1.1
  (crate-source "defmt" "1.1.1"
                "1lc8xlfj700xqjmvp7n9hhc1czgpaqkq960iqw6d5fwk9zz3p5g2"))

(define rust-defmt-macros-1.1.1
  (crate-source "defmt-macros" "1.1.1"
                "1s2zkcbaj1l306ph1n1gsfm6vzc2sah4acl1qc6pw4x2ghpcgnds"))

(define rust-defmt-parser-1.0.0
  (crate-source "defmt-parser" "1.0.0"
                "0gpfky9sssil5qfaix5wxcwiqk7snszhl5gq3vcwkrxjncs07mhh"))

(define rust-der-0.7.10
  (crate-source "der" "0.7.10"
                "1jyxacyxdx6mxbkfw99jz59dzvcd9k17rq01a7xvn1dr6wl87hg7"))

(define rust-der-0.8.2
  (crate-source "der" "0.8.2"
                "02m8k3wix7gzc9mjc72l0zx8aiqfhsf1zd79c81b48g4x58chy58"))

(define rust-der-derive-0.7.3
  (crate-source "der_derive" "0.7.3"
                "065d2wy7zd0dank99hh58l5x7lv50hxnr7j6f3sphlb7i4ihjd40"))

(define rust-der-parser-10.0.0
  (crate-source "der-parser" "10.0.0"
                "19n13gjidjcbj23ps6fww322zx8mz4kfs4cvsd6kqnjx84b51nh7"))

(define rust-deranged-0.5.8
  (crate-source "deranged" "0.5.8"
                "0711df3w16vx80k55ivkwzwswziinj4dz05xci3rvmn15g615n3w"))

(define rust-derive-arbitrary-1.5.0
  (crate-source "derive_arbitrary" "1.5.0"
                "1b51hbv0w97vh0bd8m0qyc1nmqvldz64si3r4hm40cphspbln0qv"))

(define rust-derive-builder-0.20.2
  (crate-source "derive_builder" "0.20.2"
                "0is9z7v3kznziqsxa5jqji3ja6ay9wzravppzhcaczwbx84znzah"))

(define rust-derive-builder-core-0.20.2
  (crate-source "derive_builder_core" "0.20.2"
                "1s640r6q46c2iiz25sgvxw3lk6b6v5y8hwylng7kas2d09xwynrd"))

(define rust-derive-builder-macro-0.20.2
  (crate-source "derive_builder_macro" "0.20.2"
                "0g1zznpqrmvjlp2w7p0jzsjvpmw5rvdag0rfyypjhnadpzib0qxb"))

(define rust-derive-more-2.1.1
  (crate-source "derive_more" "2.1.1"
                "0d5i10l4aff744jw7v4n8g6cv15rjk5mp0f1z522pc2nj7jfjlfp"))

(define rust-derive-more-impl-2.1.1
  (crate-source "derive_more-impl" "2.1.1"
                "1jwdp836vymp35d7mfvvalplkdgk2683nv3zjlx65n1194k9g6kr"))

(define rust-derive-new-0.7.0
  (crate-source "derive-new" "0.7.0"
                "1k5y4lrj182n86zjb3q0rkajgfqazamjzinsi7prw616yi88vp1c"))

(define rust-diatomic-waker-0.2.3
  (crate-source "diatomic-waker" "0.2.3"
                "0k7hkhb4pdjw6qmhvfrajgipdg3kgaxnss15b6gyxczyz83w20xb"))

(define rust-digest-0.10.7
  (crate-source "digest" "0.10.7"
                "14p2n6ih29x81akj097lvz7wi9b6b9hvls0lwrv7b6xwyy0s5ncy"))

(define rust-digest-0.11.3
  (crate-source "digest" "0.11.3"
                "1hnmhd4rkybr11292w42pz9ppzx1h49glrhqg107k4s1b2xnvpgi"
                #:snippet '(delete-file-recursively "tests")))

(define rust-dirs-6.0.0
  (crate-source "dirs" "6.0.0"
                "0knfikii29761g22pwfrb8d0nqpbgw77sni9h2224haisyaams63"))

(define rust-dirs-7.0.0
  (crate-source "dirs" "7.0.0"
                "13yd3nyg81jrqqk8vlnvdsi5dx31xqghk8sclawqjbn8ncix8mwd"))

(define rust-dirs-sys-0.5.0
  (crate-source "dirs-sys" "0.5.0"
                "1aqzpgq6ampza6v012gm2dppx9k35cdycbj54808ksbys9k366p0"))

(define rust-dispatch2-0.3.1
  (crate-source "dispatch2" "0.3.1"
                "0f5xmnbzpaz1g80m27kd804p75nswh0ikb6wvqh4ba3x9rz3c3hy"))

(define rust-displaydoc-0.2.5
  (crate-source "displaydoc" "0.2.5"
                "1q0alair462j21iiqwrr21iabkfnb13d6x5w95lkdg21q2xrqdlp"))

(define rust-displaydoc-0.2.7
  (crate-source "displaydoc" "0.2.7"
                "1a42mwpgpwcqq2qqgkcc630wvsc2p2dkmgacjnclginwfz9js8y6"))

(define rust-dlopen2-0.8.2
  (crate-source "dlopen2" "0.8.2"
                "1m647mg11ly4f78z34hcndkk4byn25z876y42pid2rlf2pa5nb2y"))

(define rust-document-features-0.2.12
  (crate-source "document-features" "0.2.12"
                "0qcgpialq3zgvjmsvar9n6v10rfbv6mk6ajl46dd4pj5hn3aif6l"))

(define rust-docx-rs-0.4.22
  (crate-source "docx-rs" "0.4.22"
                "0b70agkc5gbcs553447kh3m892rxfxpvgydvsj93w2vdmzl01pvz"))

(define rust-dotenvy-0.15.7
  (crate-source "dotenvy" "0.15.7"
                "16s3n973n5aqym02692i1npb079n5mb0fwql42ikmwn8wnrrbbqs"))

(define rust-downcast-0.11.0
  (crate-source "downcast" "0.11.0"
                "1wa78ahlc57wmqyq2ncr80l7plrkgz57xsg7kfzgpcnqac8gld8l"))

(define rust-dtor-1.0.7
  (crate-source "dtor" "1.0.7"
                "0m5jrsx5wl3dwv0zx2xazb115jfhcfky9n6yczvvw8yagap80pli"))

(define rust-dunce-1.0.5
  (crate-source "dunce" "1.0.5"
                "04y8wwv3vvcqaqmqzssi6k0ii9gs6fpz96j5w9nky2ccsl23axwj"))

(define rust-dyn-clone-1.0.20
  (crate-source "dyn-clone" "1.0.20"
                "0m956cxcg8v2n8kmz6xs5zl13k2fak3zkapzfzzp7pxih6hix26h"))

(define rust-dyn-stack-0.13.2
  (crate-source "dyn-stack" "0.13.2"
                "1s4g722dxp0irrf5axbsrxm128npjdnac6i7p1rbm1i87vj16iqw"))

(define rust-dyn-stack-macros-0.1.3
  (crate-source "dyn-stack-macros" "0.1.3"
                "1adzl0xcy5qiag9wnb4n6afw4hk1d52b8fzr87qp5lq7sjs2dng1"))

(define rust-dynify-0.1.2
  (crate-source "dynify" "0.1.2"
                "0irpf9rsxafzqydgrddwgmvql2rnc9z5xpkkpxc27qm351bb3b41"))

(define rust-dynify-macros-0.1.2
  (crate-source "dynify-macros" "0.1.2"
                "0zdadka855zabr7caf9xvl7dcifnqmcm4lsnjc1dac44f36k3i0y"))

(define rust-ecb-0.2.1
  (crate-source "ecb" "0.2.1"
                "1b213xmmrpd4yc9nsbl89rwqa0xd0cvk9p13fa3s1sv4wnrsiwi6"))

(define rust-ed25519-3.0.0
  (crate-source "ed25519" "3.0.0"
                "02lqd21jz8l6g8iwcf2zd8s205nqw8nphkdbhfghglbkdhpg7z19"))

(define rust-ed25519-dalek-3.0.0
  (crate-source "ed25519-dalek" "3.0.0"
                "1pi598aab0y6j4bah68wf6rgmgqf0lfpfysszqxsp40jpyia3fkf"))

(define rust-either-1.15.0
  (crate-source "either" "1.15.0"
                "069p1fknsmzn9llaizh77kip0pqmcwpdsykv2x30xpjyija5gis8"))

(define rust-either-1.18.0
  (crate-source "either" "1.18.0"
                "0d7dx31sf8rakcgp63070ngb2vkjynrni866pnx879pawndgnai5"))

(define rust-email-address-0.2.9
  (crate-source "email_address" "0.2.9"
                "0jf4v3npa524c7npy7w3jl0a6gng26f51a4bgzs3jqna12dz2yg0"))

(define rust-embedded-io-0.4.0
  (crate-source "embedded-io" "0.4.0"
                "1v9wrc5nsgaaady7i3ya394sik5251j0iq5rls7mrx7fv696h6pg"))

(define rust-embedded-io-0.6.1
  (crate-source "embedded-io" "0.6.1"
                "0v901xykajh3zffn6x4cnn4fhgfw3c8qpjwbsk6gai3gaccg3l7d"))

(define rust-encode-unicode-1.0.0
  (crate-source "encode_unicode" "1.0.0"
                "1h5j7j7byi289by63s3w4a8b3g6l5ccdrws7a67nn07vdxj77ail"))

(define rust-encoding-rs-0.8.44
  (crate-source "encoding_rs" "0.8.44"
                "1xb9w64hibnyh68sfh9qll8h43k3716j5nzr0jdqdaq4wxsk29c9"))

(define rust-endian-type-0.2.0
  (crate-source "endian-type" "0.2.0"
                "1wk235wxf0kqwlbjp3racbl55jwzmh52fg8cbjf1lr93vbdhm6w6"))

(define rust-enum-as-inner-0.6.1
  (crate-source "enum-as-inner" "0.6.1"
                "1g3cywc65d9w974l2xy86ij13njss3qjc7b0kfbzbws9qrjs5rm1"))

(define rust-enum-assoc-1.4.1
  (crate-source "enum-assoc" "1.4.1"
                "14bv8wwkyvp6mw0v3qz4nqq6h9p2lrang59v961jwdx39nlw9405"))

(define rust-enumflags2-0.7.12
  (crate-source "enumflags2" "0.7.12"
                "1vzcskg4dca2jiflsfx1p9yw1fvgzcakcs7cpip0agl51ilgf9qh"))

(define rust-enumflags2-derive-0.7.12
  (crate-source "enumflags2_derive" "0.7.12"
                "09rqffacafl1b83ir55hrah9gza0x7pzjn6lr6jm76fzix6qmiv7"))

(define rust-env-home-0.1.0
  (crate-source "env_home" "0.1.0"
                "1zn08mk95rjh97831rky1n944k024qrwjhbcgb0xv9zhrh94xy67"))

(define rust-env-lock-1.0.2
  (crate-source "env-lock" "1.0.2"
                "1b8k1jvrccpc45cw6ja00f3p23g9mqj4ps2lcmsy50lmmcr1mdxw"))

(define rust-equator-0.4.2
  (crate-source "equator" "0.4.2"
                "1z760z5r0haxjyakbqxvswrz9mq7c29arrivgq8y1zldhc9v44a7"))

(define rust-equator-macro-0.4.2
  (crate-source "equator-macro" "0.4.2"
                "1cqzx3cqn9rxln3a607xr54wippzff56zs5chqdf3z2bnks3rwj4"))

(define rust-equivalent-1.0.2
  (crate-source "equivalent" "1.0.2"
                "03swzqznragy8n0x31lqc78g2af054jwivp7lkrbrc0khz74lyl7"))

(define rust-errno-0.3.14
  (crate-source "errno" "0.3.14"
                "1szgccmh8vgryqyadg8xd58mnwwicf39zmin3bsn63df2wbbgjir"))

(define rust-error-code-3.4.0
  (crate-source "error-code" "3.4.0"
                "1dv1fs1h1zkgvpvck23cgw61jji3rysdm26579j5ldm8sjpl6lqb"))

(define rust-esaxx-rs-0.1.10
  (crate-source "esaxx-rs" "0.1.10"
                "1rm6vm5yr7s3n5ly7k9x9j6ra5p2l2ld151gnaya8x03qcwf05yq"))

(define rust-etcetera-0.11.0
  (crate-source "etcetera" "0.11.0"
                "15myc4rl62iah8acdl1sxmrdxb8ci55zbphrv07s55qx3i6wqj6y"))

(define rust-event-listener-5.4.2
  (crate-source "event-listener" "5.4.2"
                "1lk9sv7r07l58jk263s18896l55mx9jv0g1rm4hj2mpi3paas8ss"))

(define rust-event-listener-strategy-0.5.4
  (crate-source "event-listener-strategy" "0.5.4"
                "14rv18av8s7n8yixg38bxp5vg2qs394rl1w052by5npzmbgz7scb"))

(define rust-exr-1.74.2
  (crate-source "exr" "1.74.2"
                "1wxd45pcgcc1zs7dcl39i2c4plp1w2gkzfizxq0mwab4k4nf87vi"))

(define rust-extended-0.1.0
  (crate-source "extended" "0.1.0"
                "0r830ak1a9775i9yl5lljm29zbnlncw7xlfz35mhgjrz43c775mg"))

(define rust-fancy-regex-0.17.0
  (crate-source "fancy-regex" "0.17.0"
                "1f314z64ilbbnn17ic1hghpq9dm2sqyn8gspvjvjp1jwhqgldkvj"))

(define rust-fancy-regex-0.18.0
  (crate-source "fancy-regex" "0.18.0"
                "0xvjlhqf3waq02ss4d9j4qmrms5vcvavvi2i2g7xz0i01p6xmqg1"))

(define rust-fancy-regex-0.19.2
  (crate-source "fancy-regex" "0.19.2"
                "04hryammpy62r9iiq5bbbz6br81pa23x6s34rrgjjg3v32zza0fk"))

(define rust-fancy-regex-0.20.2
  (crate-source "fancy-regex" "0.20.2"
                "0lwbxxnhhba37rjh0xf2i1h7h1h9r8q2rqp5w3qh5dl4lnwicbha"))

(define rust-fast-float2-0.2.4
  (crate-source "fast-float2" "0.2.4"
                "07vn7nyl7r1726cynkyhiq8sgp4malcflfa7m410ml3rws699s66"))

(define rust-fastrand-2.3.0
  (crate-source "fastrand" "2.3.0"
                "1ghiahsw1jd68df895cy5h3gzwk30hndidn3b682zmshpgmrx41p"))

(define rust-fastrand-2.4.1
  (crate-source "fastrand" "2.4.1"
                "1mnqxxnxvd69ma9mczabpbbsgwlhd6l78yv3vd681453a9s247wz"))

(define rust-fastrand-2.5.0
  (crate-source "fastrand" "2.5.0"
                "08q2r30y62winysimnlpbvw9kiwn0rmdlidqlmzd6z90mv764z6s"))

(define rust-fax-0.2.7
  (crate-source "fax" "0.2.7"
                "0nmc65jjdym0f7lr4qm2q7awz1p5arm8i19wv1cmsg92cfahgwfa"))

(define rust-fdeflate-0.3.7
  (crate-source "fdeflate" "0.3.7"
                "130ga18vyxbb5idbgi07njymdaavvk6j08yh1dfarm294ssm6s0y"))

(define rust-fiat-crypto-0.3.0
  (crate-source "fiat-crypto" "0.3.0"
                "094z20x40qws7ca8khvjqssiajf5sy1b1cgdwqd0cl6kvlr1xkb4"))

(define rust-filedescriptor-0.8.3
  (crate-source "filedescriptor" "0.8.3"
                "0bb8qqa9h9sj2mzf09yqxn260qkcqvmhmyrmdjvyxcn94knmh1z4"))

(define rust-filetime-0.2.29
  (crate-source "filetime" "0.2.29"
                "0napyyfccb26r7fyh9hg7ixrh4vph9h7y7k4iv1j19phqwrpla2w"))

(define rust-find-cuda-helper-0.2.0
  (crate-source "find_cuda_helper" "0.2.0"
                "1bdxg8bmcqvnxb43y6bn2xnhszyi9bm0kndagp3iml1xb5ffdygr"))

(define rust-find-msvc-tools-0.1.12
  (crate-source "find-msvc-tools" "0.1.12"
                "0bcxgbc8g33fkpzx71ws9307ad2jyxsm35my1bc6zikj79y1q3ry"))

(define rust-find-msvc-tools-0.1.9
  (crate-source "find-msvc-tools" "0.1.9"
                "10nmi0qdskq6l7zwxw5g56xny7hb624iki1c39d907qmfh3vrbjv"))

(define rust-findshlibs-0.10.2
  (crate-source "findshlibs" "0.10.2"
                "0r3zy2r12rxzwqgz53830bk38r6b7rl8kq2br9n81q7ps2ffbfa0"))

(define rust-fixedbitset-0.5.7
  (crate-source "fixedbitset" "0.5.7"
                "16fd3v9d2cms2vddf9xhlm56sz4j0zgrk3d2h6v1l7hx760lwrqx"))

(define rust-flagset-0.4.7
  (crate-source "flagset" "0.4.7"
                "1zplx30g76kl5la3ayl9ns5p3diqd9zphbcggqcm4nm7411q5b5p"))

(define rust-flate2-1.1.11
  (crate-source "flate2" "1.1.11"
                "1i44w2j9sw5lqvkrw0d0d3dnn84zrz3nzlsyyrq6wr3b68l4jvb2"))

(define rust-flate2-1.1.9
  (crate-source "flate2" "1.1.9"
                "0g2pb7cxnzcbzrj8bw4v6gpqqp21aycmf6d84rzb6j748qkvlgw4"
                #:snippet '(for-each delete-file-recursively '("examples" "tests"))))

(define rust-float8-0.7.0
  (crate-source "float8" "0.7.0"
                "1g2663lcd8yvp6y8v8f1scr4ik36qjipaa04x3l0db58153z1lf2"))

(define rust-fluent-uri-0.4.1
  (crate-source "fluent-uri" "0.4.1"
                "13ij9dqj3hnv8029293i6j7wzr8rjqh15m866mi71bjrhd6sqx5w"))

(define rust-flume-0.12.0
  (crate-source "flume" "0.12.0"
                "1gnk7gji9r12ig35czj2cq441zf5ijmz0bgnz9gfnxx7dk29n4sy"))

(define rust-fnv-1.0.7
  (crate-source "fnv" "1.0.7"
                "1hc2mcqha06aibcaza94vbi81j6pr9a1bbxrxjfhc91zin8yr7iz"))

(define rust-foldhash-0.1.5
  (crate-source "foldhash" "0.1.5"
                "1wisr1xlc2bj7hk4rgkcjkz3j2x4dhd1h9lwk7mj8p71qpdgbi6r"))

(define rust-foldhash-0.2.0
  (crate-source "foldhash" "0.2.0"
                "1nvgylb099s11xpfm1kn2wcsql080nqmnhj1l25bp3r2b35j9kkp"))

(define rust-foreign-types-0.3.2
  (crate-source "foreign-types" "0.3.2"
                "1cgk0vyd7r45cj769jym4a6s7vwshvd0z4bqrb92q1fwibmkkwzn"))

(define rust-foreign-types-shared-0.1.1
  (crate-source "foreign-types-shared" "0.1.1"
                "0jxgzd04ra4imjv8jgkmdq59kj8fsz6w4zxsbmlai34h26225c00"))

(define rust-form-urlencoded-1.2.2
  (crate-source "form_urlencoded" "1.2.2"
                "1kqzb2qn608rxl3dws04zahcklpplkd5r1vpabwga5l50d2v4k6b"))

(define rust-form-urlencoded-1.2.3
  (crate-source "form_urlencoded" "1.2.3"
                "0vph40jb1qvkvl52aigslr0hvbg1dhiwdwaxg48i5yxgkqcqk95g"))

(define rust-fraction-0.17.0
  (crate-source "fraction" "0.17.0"
                "002m55m7v92il8lq1hif0gjnhkyf0v263cj3r6yfps6xhhh5cip2"))

(define rust-fragile-2.1.0
  (crate-source "fragile" "2.1.0"
                "1ygw6asivdkyiy7a427hq17bvspr31pzsas1ia0nxf2bl55qcy48"))

(define rust-fs-err-3.3.2
  (crate-source "fs-err" "3.3.2"
                "0aazlhygf35w2ys2y7jcwv1086yq89b1rqcs48sp4vwg7dkmpjdm"))

(define rust-fs-extra-1.3.0
  (crate-source "fs_extra" "1.3.0"
                "075i25z70j2mz9r7i9p9r521y8xdj81q7skslyb7zhqnnw33fw22"))

(define rust-fs2-0.4.3
  (crate-source "fs2" "0.4.3"
                "04v2hwk7035c088f19mfl5b1lz84gnvv2hv6m935n0hmirszqr4m"))

(define rust-futures-0.3.32
  (crate-source "futures" "0.3.32"
                "0b9q86r5ar18v5xjiyqn7sb8sa32xv98qqnfz779gl7ns7lpw54b"))

(define rust-futures-0.3.34
  (crate-source "futures" "0.3.34"
                "18yhwmbdalhz2z9i1vm10hy2v0cfm82dkgcb6vr2msxazfix4ccs"))

(define rust-futures-buffered-0.2.13
  (crate-source "futures-buffered" "0.2.13"
                "1mac3maqs4cdpdxmfz8vr3kmiw2h7jflg4q01036naqpxrwcn8a4"))

(define rust-futures-channel-0.3.32
  (crate-source "futures-channel" "0.3.32"
                "07fcyzrmbmh7fh4ainilf1s7gnwvnk07phdq77jkb9fpa2ffifq7"))

(define rust-futures-channel-0.3.34
  (crate-source "futures-channel" "0.3.34"
                "1i4kwcanpaphn1ax62ci3nx176kglxqx0gnhzqpqdr1rkpbf7ydi"))

(define rust-futures-concurrency-7.7.1
  (crate-source "futures-concurrency" "7.7.1"
                "19lfx85mc4p15pj86bsyzv2f7690iw47bylgy63mpm71m76dhp0p"))

(define rust-futures-core-0.3.32
  (crate-source "futures-core" "0.3.32"
                "07bbvwjbm5g2i330nyr1kcvjapkmdqzl4r6mqv75ivvjaa0m0d3y"))

(define rust-futures-core-0.3.34
  (crate-source "futures-core" "0.3.34"
                "0pjgv4fx0np6hrs5sz5a2phabwv0z70yr51v03injbi44bjrkmlj"))

(define rust-futures-executor-0.3.32
  (crate-source "futures-executor" "0.3.32"
                "17aplz3ns74qn7a04qg7qlgsdx5iwwwkd4jvdfra6hl3h4w9rwms"))

(define rust-futures-executor-0.3.34
  (crate-source "futures-executor" "0.3.34"
                "0cjl3y7jgg60wwb96ikxj23r6q91ylvx8v675yychv1w3b7lf6q3"))

(define rust-futures-intrusive-0.5.0
  (crate-source "futures-intrusive" "0.5.0"
                "0vwm08d1pli6bdaj0i7xhk3476qlx4pll6i0w03gzdnh7lh0r4qx"))

(define rust-futures-io-0.3.32
  (crate-source "futures-io" "0.3.32"
                "063pf5m6vfmyxj74447x8kx9q8zj6m9daamj4hvf49yrg9fs7jyf"))

(define rust-futures-io-0.3.34
  (crate-source "futures-io" "0.3.34"
                "1v9z6wj92ra18kpv0xig21hgpzrvcwmcr8fszyzh64yyay0zmh2k"))

(define rust-futures-lite-2.6.1
  (crate-source "futures-lite" "2.6.1"
                "1ba4dg26sc168vf60b1a23dv1d8rcf3v3ykz2psb7q70kxh113pp"))

(define rust-futures-macro-0.3.32
  (crate-source "futures-macro" "0.3.32"
                "0ys4b1lk7s0bsj29pv42bxsaavalch35rprp64s964p40c1bfdg8"))

(define rust-futures-macro-0.3.34
  (crate-source "futures-macro" "0.3.34"
                "0i0czvcvsqq4hrccibq2f23004si5z34zjwdxfmqhlrmm15nbfcz"))

(define rust-futures-sink-0.3.32
  (crate-source "futures-sink" "0.3.32"
                "14q8ml7hn5a6gyy9ri236j28kh0svqmrk4gcg0wh26rkazhm95y3"))

(define rust-futures-sink-0.3.34
  (crate-source "futures-sink" "0.3.34"
                "07cfvrgc3vxk6sw5g8a8dnrm1mzg6d5mwy08ywa1sgyhyxml4i0r"))

(define rust-futures-task-0.3.32
  (crate-source "futures-task" "0.3.32"
                "14s3vqf8llz3kjza33vn4ixg6kwxp61xrysn716h0cwwsnri2xq3"))

(define rust-futures-task-0.3.34
  (crate-source "futures-task" "0.3.34"
                "1zfilqs8nwlfqz4prk7ihvpp5avvzins87ibzlxzq5fhs7ipshfd"))

(define rust-futures-util-0.3.32
  (crate-source "futures-util" "0.3.32"
                "1mn60lw5kh32hz9isinjlpw34zx708fk5q1x0m40n6g6jq9a971q"))

(define rust-futures-util-0.3.34
  (crate-source "futures-util" "0.3.34"
                "1g3r9ghzq7c2fh34lis43i72xavk9p84npgfwgb5vfpqcwjajl0d"))

(define rust-gearhash-0.1.3
  (crate-source "gearhash" "0.1.3"
                "04yj8ni60v8756qfc2qsky671kkmqxvi6ni9arg4h5ndfv7q5ky8"))

(define rust-gearhash-0.1.4
  (crate-source "gearhash" "0.1.4"
                "1adxagmdx5sn3x3jp7khgscjf7q7g8gy5v4yil3invsqd93qyvk1"))

(define rust-gemm-0.19.0
  (crate-source "gemm" "0.19.0"
                "1jza153naf745ykipdpnsr0wbv7vd1x36s1v20yjc4jb6vdp61ma"))

(define rust-gemm-c32-0.19.0
  (crate-source "gemm-c32" "0.19.0"
                "130jxddzk0ryaxqfx2x9alg3rrbhysc0ychxv2m3g7mrvkdkcs88"))

(define rust-gemm-c64-0.19.0
  (crate-source "gemm-c64" "0.19.0"
                "0grsvd0zggj8iqifdld0j0d518cv09j7d0nrljymjna2xkpaxj10"))

(define rust-gemm-common-0.19.0
  (crate-source "gemm-common" "0.19.0"
                "0giairy4wpjvq8rjni93sfm3cfmv8syc98dab84b3j8cj4jpc0l8"))

(define rust-gemm-f16-0.19.0
  (crate-source "gemm-f16" "0.19.0"
                "0vj8v4jibrl0nx60xcsr510f3iz0r2ck7bl2kmrxcv1f41apmpz3"))

(define rust-gemm-f32-0.19.0
  (crate-source "gemm-f32" "0.19.0"
                "075887yzjxabypny9lzhyssqxwcy4nyfcb5bwgiwdghzvb4viq02"))

(define rust-gemm-f64-0.19.0
  (crate-source "gemm-f64" "0.19.0"
                "0snwmbnbsnr7v7lhj4nq02bwf815cp6lr01g6amvy8d5ybl32q85"))

(define rust-generator-0.8.9
  (crate-source "generator" "0.8.9"
                "1bhk2m8alf9nfmmq2y2whyriigppgjnzrchq7yix3sl4wnq59f5k"))

(define rust-generic-array-0.14.7
  (crate-source "generic-array" "0.14.7"
                "16lyyrzrljfq424c3n8kfwkqihlimmsg5nhshbbp48np3yjrqr45"))

(define rust-gethostname-1.1.0
  (crate-source "gethostname" "1.1.0"
                "1n6bj9gh503ggjblfjcai96gmxynxsrykaynljlrfdra34q95m0v"))

(define rust-getrandom-0.2.17
  (crate-source "getrandom" "0.2.17"
                "1l2ac6jfj9xhpjjgmcx6s1x89bbnw9x6j9258yy6xjkzpq0bqapz"))

(define rust-getrandom-0.3.4
  (crate-source "getrandom" "0.3.4"
                "1zbpvpicry9lrbjmkd4msgj3ihff1q92i334chk7pzf46xffz7c9"))

(define rust-getrandom-0.4.2
  (crate-source "getrandom" "0.4.2"
                "0mb5833hf9pvn9dhvxjgfg5dx0m77g8wavvjdpvpnkp9fil1xr8d"))

(define rust-getrandom-0.4.3
  (crate-source "getrandom" "0.4.3"
                "16b0202fkdwz3p2cyll82dv24ljbn0wiyy829v4lwbkbflyqh3ih"))

(define rust-ghash-0.5.1
  (crate-source "ghash" "0.5.1"
                "1wbg4vdgzwhkpkclz1g6bs4r5x984w5gnlsj4q5wnafb5hva9n7h"))

(define rust-gif-0.13.3
  (crate-source "gif" "0.13.3"
                "06z6gll24q7psbz9fb86jbcbmgwnxkym8jsp0fbq5qikbqilgq2a"))

(define rust-gif-0.14.2
  (crate-source "gif" "0.14.2"
                "0n81js7vlb9bwrjb765sicza3k0vrihjddrgm2mvpbfr272gr37f"))

(define rust-gimli-0.32.3
  (crate-source "gimli" "0.32.3"
                "1iqk5xznimn5bfa8jy4h7pa1dv3c624hzgd2dkz8mpgkiswvjag6"))

(define rust-git-version-0.3.9
  (crate-source "git-version" "0.3.9"
                "06ddi3px6l2ip0srn8512bsh8wrx4rzi65piya0vrz5h7nm6im8s"))

(define rust-git-version-macro-0.3.9
  (crate-source "git-version-macro" "0.3.9"
                "1h1s08fgh9bkwnc2hmjxcldv69hlxpq7a09cqdxsd5hb235hq0ak"))

(define rust-glob-0.3.4
  (crate-source "glob" "0.3.4"
                "02zby4rsidb2ksrnysyrsaap7rk6wpp7vl5chflndafhl5gaisz4"))

(define rust-globset-0.4.20
  (crate-source "globset" "0.4.20"
                "1249r63326pzaz6z1c04mmdp6dqg6z3kni47jyylans622a4mhq7"))

(define rust-gloo-timers-0.3.0
  (crate-source "gloo-timers" "0.3.0"
                "1519157n7xppkk6pdw5w52vy1llzn5iljkqd7q1h5609jv7l7cdv"))

(define rust-gloo-timers-0.4.1
  (crate-source "gloo-timers" "0.4.1"
                "19s0dlznn8n79p82iiy0rxzn53yi8yn64aibfaswssk6v900aim4"))

(define rust-goblin-0.8.2
  (crate-source "goblin" "0.8.2"
                "0isg7yzqv7y9s4xs594niy4vqzpc7d6h58z65x06dxk5q4q3ldhv"))

(define rust-h2-0.4.19
  (crate-source "h2" "0.4.19"
                "05mw60jmsq97vjgj607nxjkx8dl6rxv6jj9i4r2z92056id5x3pg"))

(define rust-half-2.7.1
  (crate-source "half" "2.7.1"
                "0jyq42xfa6sghc397mx84av7fayd4xfxr4jahsqv90lmjr5xi8kf"))

(define rust-hashbrown-0.12.3
  (crate-source "hashbrown" "0.12.3"
                "1268ka4750pyg2pbgsr43f0289l5zah4arir2k4igx5a8c6fg7la"))

(define rust-hashbrown-0.14.5
  (crate-source "hashbrown" "0.14.5"
                "1wa1vy1xs3mp11bn3z9dv0jricgr6a2j0zkf1g19yz3vw4il89z5"))

(define rust-hashbrown-0.15.5
  (crate-source "hashbrown" "0.15.5"
                "189qaczmjxnikm9db748xyhiw04kpmhm9xj9k9hg0sgx7pjwyacj"))

(define rust-hashbrown-0.16.1
  (crate-source "hashbrown" "0.16.1"
                "004i3njw38ji3bzdp9z178ba9x3k0c1pgy8x69pj7yfppv4iq7c4"))

(define rust-hashbrown-0.17.1
  (crate-source "hashbrown" "0.17.1"
                "0jmqz7i4yl6cm7rbn0i2ffkfrmwi6xkmzkaldr2v8bcsx2v0jngd"))

(define rust-hashlink-0.11.1
  (crate-source "hashlink" "0.11.1"
                "0pxkfi2jrcs9a3y05hdnvslpr9h32j0yqjr6db8js0gkqhd00kl2"))

(define rust-hdrhistogram-7.5.4
  (crate-source "hdrhistogram" "7.5.4"
                "07ai0r66l1n53f2757gv07za1l5g1bprb7zz4v75kpbky6c92p3n"
                #:snippet '(delete-file-recursively "tests")))

(define rust-heapify-0.2.0
  (crate-source "heapify" "0.2.0"
                "0bn5bky8dnbp1zhanlba29h40i7y8wmv4xalnadcl0gjnxjv4j80"))

(define rust-heck-0.5.0
  (crate-source "heck" "0.5.0"
                "1sjmpsdl8czyh9ywl3qcsfsq9a307dg4ni2vnlwgnzzqhc4y0113"))

(define rust-hermit-abi-0.5.2
  (crate-source "hermit-abi" "0.5.2"
                "1744vaqkczpwncfy960j2hxrbjl1q01csm84jpd9dajbdr2yy3zw"))

(define rust-hermit-abi-0.5.3
  (crate-source "hermit-abi" "0.5.3"
                "115jzi6ixx2nhkzbr2ijj36634agz32n6ilz2rg7vk5s1vb94xg1"))

(define rust-hex-0.4.3
  (crate-source "hex" "0.4.3"
                "0w1a4davm1lgzpamwnba907aysmlrnygbqmfis2mqjx5m552a93z"))

(define rust-hf-hub-1.0.0
  (crate-source "hf-hub" "1.0.0"
                "0p3f6wisqgxqgra05mwfasj7qjd5z5wri57m7r0ibv2xr2ybdk77"))

(define rust-hf-xet-1.6.0
  (crate-source "hf-xet" "1.6.0"
                "0m07iyhhr1512iyz37bah8lidd2l8k3xi2vz26jn46ffn17yydy2"))

(define rust-hkdf-0.13.0
  (crate-source "hkdf" "0.13.0"
                "061halz93gjbshffck2xzrrz9rmkch95rvwn5ipqd2y6433jdaja"))

(define rust-hmac-0.13.0
  (crate-source "hmac" "0.13.0"
                "0gw6avmix6ah63lf70dapxhml4dlcakl9f2lnm6b0hdf6abvq0v3"))

(define rust-home-0.5.12
  (crate-source "home" "0.5.12"
                "13bjyzgx6q9srnfvl43dvmhn93qc8mh5w7cylk2g13sj3i3pyqnc"))

(define rust-html5gum-0.8.4
  (crate-source "html5gum" "0.8.4"
                "0dhw5s91kdbrzyw1ddpwmjlj4ixw8bvswwaq05gc6hhpxk9h51a2"))

(define rust-http-0.2.12
  (crate-source "http" "0.2.12"
                "1w81s4bcbmcj9bjp7mllm8jlz6b31wzvirz8bgpzbqkpwmbvn730"))

(define rust-http-1.4.0
  (crate-source "http" "1.4.0"
                "06iind4cwsj1d6q8c2xgq8i2wka4ps74kmws24gsi1bzdlw2mfp3"))

(define rust-http-1.5.0
  (crate-source "http" "1.5.0"
                "1q4wpz5hb4cf37g3jrdyffrpa6ngidmd9wrfph92fddzprl3b3ci"))

(define rust-http-body-0.4.6
  (crate-source "http-body" "0.4.6"
                "1lmyjfk6bqk6k9gkn1dxq770sb78pqbqshga241hr5p995bb5skw"))

(define rust-http-body-1.0.1
  (crate-source "http-body" "1.0.1"
                "111ir5k2b9ihz5nr9cz7cwm7fnydca7dx4hc7vr16scfzghxrzhy"))

(define rust-http-body-1.1.0
  (crate-source "http-body" "1.1.0"
                "0b5wj0rdj8p03k20q8x0jy249amg2db919fnmh7zcrgf2clqyana"))

(define rust-http-body-util-0.1.3
  (crate-source "http-body-util" "0.1.3"
                "0jm6jv4gxsnlsi1kzdyffjrj8cfr3zninnxpw73mvkxy4qzdj8dh"))

(define rust-http-body-util-0.1.5
  (crate-source "http-body-util" "0.1.5"
                "07773iilap808wjp6vywlq15zkgwnswqzrv270zxvg2z9biry5i3"))

(define rust-httparse-1.10.1
  (crate-source "httparse" "1.10.1"
                "11ycd554bw2dkgw0q61xsa7a4jn1wb1xbfacmf3dbwsikvkkvgvd"))

(define rust-httpdate-1.0.3
  (crate-source "httpdate" "1.0.3"
                "1aa9rd2sac0zhjqh24c9xvir96g188zldkx0hr6dnnlx5904cfyz"))

(define rust-humantime-2.3.0
  (crate-source "humantime" "2.3.0"
                "092lpipp32ayz4kyyn4k3vz59j9blng36wprm5by0g2ykqr14nqk"))

(define rust-humantime-2.4.0
  (crate-source "humantime" "2.4.0"
                "059w9i1g0gmfg30axhqh10fvqpym4frsz9iggqlm673h0xkx5k8m"))

(define rust-hybrid-array-0.4.13
  (crate-source "hybrid-array" "0.4.13"
                "133c3dg885v2i2xllzq42cjg93z7zdmajz431zjys7rc2g2md0w1"))

(define rust-hybrid-array-0.4.15
  (crate-source "hybrid-array" "0.4.15"
                "05wsyp2n5gyf49qk51mblj9qyb15aay74m6fwmf74mpv1pqn9y17"))

(define rust-hyper-1.11.1
  (crate-source "hyper" "1.11.1"
                "0hxyikj5livhmw5q3x3ifyhphh1g2cjsc32nsg1jcyhflpx03d97"))

(define rust-hyper-1.8.1
  (crate-source "hyper" "1.8.1"
                "04cxr8j5y86bhxxlyqb8xkxjskpajk7cxwfzzk4v3my3a3rd9cia"))

(define rust-hyper-rustls-0.27.7
  (crate-source "hyper-rustls" "0.27.7"
                "0n6g8998szbzhnvcs1b7ibn745grxiqmlpg53xz206v826v3xjg3"))

(define rust-hyper-rustls-0.27.9
  (crate-source "hyper-rustls" "0.27.9"
                "03vfnsm873wsp1dk0q85nxvk7w6syp8c2m5bcdjcyfgg4786ijik"))

(define rust-hyper-timeout-0.5.2
  (crate-source "hyper-timeout" "0.5.2"
                "1c431l5ckr698248yd6bnsmizjy2m1da02cbpmsnmkpvpxkdb41b"))

(define rust-hyper-tls-0.6.0
  (crate-source "hyper-tls" "0.6.0"
                "1q36x2yps6hhvxq5r7mc8ph9zz6xlb573gx0x3yskb0fi736y83h"))

(define rust-hyper-util-0.1.20
  (crate-source "hyper-util" "0.1.20"
                "186zdc58hmm663csmjvrzgkr6jdh93sfmi3q2pxi57gcaqjpqm4n"))

(define rust-iana-time-zone-0.1.65
  (crate-source "iana-time-zone" "0.1.65"
                "0w64khw5p8s4nzwcf36bwnsmqzf61vpwk9ca1920x82bk6nwj6z3"))

(define rust-iana-time-zone-haiku-0.1.2
  (crate-source "iana-time-zone-haiku" "0.1.2"
                "17r6jmj31chn7xs9698r122mapq85mfnv98bb4pg6spm0si2f67k"))

(define rust-icu-collections-2.1.1
  (crate-source "icu_collections" "2.1.1"
                "0hsblchsdl64q21qwrs4hvc2672jrf466zivbj1bwyv606bn8ssc"))

(define rust-icu-collections-2.3.0
  (crate-source "icu_collections" "2.3.0"
                "04x59h6vdq0cnpippim1nr471ivlsnnn470sj1d5v864h48d4s7s"))

(define rust-icu-locale-core-2.1.1
  (crate-source "icu_locale_core" "2.1.1"
                "1djvdc2f5ylmp1ymzv4gcnmq1s4hqfim9nxlcm173lsd01hpifpd"))

(define rust-icu-locale-core-2.3.0
  (crate-source "icu_locale_core" "2.3.0"
                "1sqdj16wwl7h9y6r7j394av4kpdb7zryz9h169ffwbm9imc2hvnm"))

(define rust-icu-normalizer-2.1.1
  (crate-source "icu_normalizer" "2.1.1"
                "16dmn5596la2qm0r3vih0bzjfi0vx9a20yqjha6r1y3vnql8hv2z"))

(define rust-icu-normalizer-2.3.0
  (crate-source "icu_normalizer" "2.3.0"
                "0vv43ixk2wmbxrx7kl33cwkhx1wdyb1q3pa18qkyshan4dgwzy8j"))

(define rust-icu-normalizer-data-2.1.1
  (crate-source "icu_normalizer_data" "2.1.1"
                "02jnzizg6q75m41l6c13xc7nkc5q8yr1b728dcgfhpzw076wrvbs"))

(define rust-icu-normalizer-data-2.3.0
  (crate-source "icu_normalizer_data" "2.3.0"
                "1811h0ppb7lwq1q2492p5x6lcmlwmhbmkf69fhyvzcz0scgdlqqm"))

(define rust-icu-properties-2.1.2
  (crate-source "icu_properties" "2.1.2"
                "1v3lbmhhi7i6jgw51ikjb1p50qh5rb67grlkdnkc63l7zq1gq2q2"))

(define rust-icu-properties-2.3.0
  (crate-source "icu_properties" "2.3.0"
                "0j51hi8qgf0l6a7qzvnwsc61598w2fpnsklicld6ci9immva4z3y"))

(define rust-icu-properties-data-2.1.2
  (crate-source "icu_properties_data" "2.1.2"
                "1bvpkh939rgzrjfdb7hz47v4wijngk0snmcgrnpwc9fpz162jv31"))

(define rust-icu-properties-data-2.3.0
  (crate-source "icu_properties_data" "2.3.0"
                "1akw1gp5rcaiz377xzsnkx8f92qax4kh3lfn9y4rcjj6q4wg1475"))

(define rust-icu-provider-2.1.1
  (crate-source "icu_provider" "2.1.1"
                "0576b7dizgyhpfa74kacv86y4g1p7v5ffd6c56kf1q82rvq2r5l5"))

(define rust-icu-provider-2.3.1
  (crate-source "icu_provider" "2.3.1"
                "0wrydhwprwgyka3r3sw6276syjnlw6fpqr2zsm2srvxv7afvnyyj"))

(define rust-id-arena-2.3.0
  (crate-source "id-arena" "2.3.0"
                "0m6rs0jcaj4mg33gkv98d71w3hridghp5c4yr928hplpkgbnfc1x"))

(define rust-ident-case-1.0.1
  (crate-source "ident_case" "1.0.1"
                "0fac21q6pwns8gh1hz3nbq15j8fi441ncl6w4vlnd1cmc55kiq5r"))

(define rust-identity-hash-0.1.0
  (crate-source "identity-hash" "0.1.0"
                "1nj5byyh6z6myps53qzry70ha33y4l8gwii37gqxhdh4j2m7rpfz"))

(define rust-idna-1.1.0
  (crate-source "idna" "1.1.0"
                "1pp4n7hppm480zcx411dsv9wfibai00wbpgnjj4qj0xa7kr7a21v"))

(define rust-idna-adapter-1.2.1
  (crate-source "idna_adapter" "1.2.1"
                "0i0339pxig6mv786nkqcxnwqa87v4m94b2653f6k3aj0jmhfkjis"))

(define rust-ignore-0.4.34
  (crate-source "ignore" "0.4.34"
                "1irw1gd8y55aba2wqqd7cv9fkjsgzdkzjzaqcy6qdmsifmjyajs8"))

(define rust-image-0.24.9
  (crate-source "image" "0.24.9"
                "17gnr6ifnpzvhjf6dwbl9hki8x6bji5mwcqp0048x1jm5yfi742n"))

(define rust-image-0.25.10
  (crate-source "image" "0.25.10"
                "0131b9fsd5grxf3lchfs2ci0rg8ga2mh1ygai7k2zh1k8cwq1aw5"))

(define rust-imagesize-0.14.0
  (crate-source "imagesize" "0.14.0"
                "1725g398w4v35qrv9s3gl8gl5cqj5cwkamn7mvvl12y4niblxr89"))

(define rust-include-dir-0.7.4
  (crate-source "include_dir" "0.7.4"
                "1pfh3g45z88kwq93skng0n6g3r7zkhq9ldqs9y8rvr7i11s12gcj"))

(define rust-include-dir-macros-0.7.4
  (crate-source "include_dir_macros" "0.7.4"
                "0x8smnf6knd86g69p19z5lpfsaqp8w0nx14kdpkz1m8bxnkqbavw"))

(define rust-indexmap-1.9.3
  (crate-source "indexmap" "1.9.3"
                "16dxmy7yvk51wvnih3a3im6fp5lmx0wx76i03n06wyak6cwhw1xx"))

(define rust-indexmap-2.13.0
  (crate-source "indexmap" "2.13.0"
                "05qh5c4h2hrnyypphxpwflk45syqbzvqsvvyxg43mp576w2ff53p"))

(define rust-indexmap-2.14.0
  (crate-source "indexmap" "2.14.0"
                "1na9z6f0d5pkjr1lgsni470v98gv2r7c41j8w48skr089x2yjrnl"))

(define rust-indexmap-2.14.2
  (crate-source "indexmap" "2.14.2"
                "0mf86hbjkkcd82cpq683bblbs0zwa8ndla96ci8p1ji6bl7ijknc"))

(define rust-indicatif-0.18.6
  (crate-source "indicatif" "0.18.6"
                "037vk2cr5b0iwri5023wjyww7d4gqpjcf8f0g6x1mv5lsrn80cwl"))

(define rust-indoc-2.0.8
  (crate-source "indoc" "2.0.8"
                "1lc4agds9bqf3lin6kkz2jgmahaqwrkaq1fkij5fpzvcg68jcyx3"))

(define rust-inferno-0.11.21
  (crate-source "inferno" "0.11.21"
                "126v1njhhx1shw0ammn3ngxxp20dmlb78p1xd9brks2zszhjja93"))

(define rust-inout-0.1.4
  (crate-source "inout" "0.1.4"
                "008xfl1jn9rxsq19phnhbimccf4p64880jmnpg59wqi07kk117w7"))

(define rust-inout-0.2.2
  (crate-source "inout" "0.2.2"
                "1iq39s01d3y56j2r6hf75yqhpa7s2ifwr316yzyi0879a9jcwl22"))

(define rust-insta-1.49.0
  (crate-source "insta" "1.49.0"
                "1k91zskbkqjj97rhb7dkpms9py6i6c868frz1g0qcjvy50p3szdn"))

(define rust-intrusive-collections-0.10.3
  (crate-source "intrusive-collections" "0.10.3"
                "1gh62nbzpi71l0zhzbbx952gxr012yisby4dzlrpgkapc07b4xa2"))

(define rust-inventory-0.3.22
  (crate-source "inventory" "0.3.22"
                "09vjkq51bsm08f7i1p0x2h0dsxg03b8crc6sfb5q4w3yr12y16h0"))

(define rust-ipconfig-0.3.4
  (crate-source "ipconfig" "0.3.4"
                "08l2nk7q2kasbsixpdj83jb62rixys7xc2k3n3j6qgg31h64ch2d"))

(define rust-ipnet-2.12.0
  (crate-source "ipnet" "2.12.0"
                "1qpq2y0asyv0jppw7zww9y96fpnpinwap8a0phhqqgyy3znnz3yr"))

(define rust-ipnet-2.12.2
  (crate-source "ipnet" "2.12.2"
                "1h65hw16sqv8nrrmqp0g8drv5wh98n4z7a4h1lb76n8d7js306br"))

(define rust-iri-string-0.7.11
  (crate-source "iri-string" "0.7.11"
                "1sz5y5a9zqhh1n5fb25k2vipl8b5yskpj4hn2s1wh0fcb67l3ryq"))

(define rust-iroh-1.5.0
  (crate-source "iroh" "1.5.0"
                "1nzivn57avdr0i7dl7vlrkblgngiqr5xpdl18ljpd4a3621mvb20"))

(define rust-iroh-base-1.5.0
  (crate-source "iroh-base" "1.5.0"
                "1cralv7cx8ybhnm6zvsq97sfz5dpnkvzrrgj3r3arzj6d4agky7g"))

(define rust-iroh-dns-1.5.0
  (crate-source "iroh-dns" "1.5.0"
                "01hl5bsn508winsjdmr04gy6ypl61crbdxxzqxbk7qdp991arx1c"))

(define rust-iroh-metrics-1.0.2
  (crate-source "iroh-metrics" "1.0.2"
                "02fz9hvaqfknl2c9q9gk8mwn7p1kxh931indywvj7129cd9mbplf"))

(define rust-iroh-metrics-derive-1.0.1
  (crate-source "iroh-metrics-derive" "1.0.1"
                "0j5xny93kvia1jxcl3n36vf963k283525x3gn6gvq7sx832g1r8s"))

(define rust-iroh-relay-1.5.0
  (crate-source "iroh-relay" "1.5.0"
                "0m9gqy6j891mcxsn4n1lxj8znkwwcbzw9am2ysnhv2y7g74ykxmf"))

(define rust-is-docker-0.2.0
  (crate-source "is-docker" "0.2.0"
                "1cyibrv6817cqcpf391m327ss40xlbik8wxcv5h9pj9byhksx2wj"))

(define rust-is-terminal-0.4.17
  (crate-source "is-terminal" "0.4.17"
                "0ilfr9n31m0k6fsm3gvfrqaa62kbzkjqpwcd9mc46klfig1w2h1n"))

(define rust-is-terminal-polyfill-1.70.2
  (crate-source "is_terminal_polyfill" "1.70.2"
                "15anlc47sbz0jfs9q8fhwf0h3vs2w4imc030shdnq54sny5i7jx6"))

(define rust-is-wsl-0.4.0
  (crate-source "is-wsl" "0.4.0"
                "19bs5pq221d4bknnwiqqkqrnsx2in0fsk8fylxm1747iim4hjdhp"))

(define rust-itertools-0.12.1
  (crate-source "itertools" "0.12.1"
                "0s95jbb3ndj1lvfxyq5wanc0fm0r6hg6q4ngb92qlfdxvci10ads"))

(define rust-itertools-0.13.0
  (crate-source "itertools" "0.13.0"
                "11hiy3qzl643zcigknclh446qb9zlg4dpdzfkjaa9q9fqpgyfgj1"))

(define rust-itertools-0.14.0
  (crate-source "itertools" "0.14.0"
                "118j6l1vs2mx65dqhwyssbrxpawa90886m3mzafdvyip41w2q69b"))

(define rust-itertools-0.15.0
  (crate-source "itertools" "0.15.0"
                "1p412hriqm4kxn7x1539vz2p5c5s1v2m36m4kis2ai4dyn9syjwb"))

(define rust-itoa-1.0.18
  (crate-source "itoa" "1.0.18"
                "10jnd1vpfkb8kj38rlkn2a6k02afvj3qmw054dfpzagrpl6achlg"))

(define rust-jetscii-0.5.3
  (crate-source "jetscii" "0.5.3"
                "0pppbawc1v6lshz6zi3d4bkz7xbalph9sd78a5299jd94kz45wa7"))

(define rust-jiff-0.2.37
  (crate-source "jiff" "0.2.37"
                "1nxgdj2wajw9ml8fcc2zq858k6v9618m22864vh6sy885zvvmc8a"))

(define rust-jiff-core-0.1.1
  (crate-source "jiff-core" "0.1.1"
                "130jqxlbrmll1ahvm9lwr06grmzpmnx5wc6j0n8crkiw0ivgwljy"))

(define rust-jiff-static-0.2.37
  (crate-source "jiff-static" "0.2.37"
                "04kjdzg4h4wy38ghm91qva7xg4glr65120c74bk7mmka26hni0ip"))

(define rust-jiff-tzdb-0.1.8
  (crate-source "jiff-tzdb" "0.1.8"
                "07hl9sgzfb9as1x0n5bjk1qxishzcriapy9xa481y8xd6acx6aql"))

(define rust-jiff-tzdb-platform-0.1.3
  (crate-source "jiff-tzdb-platform" "0.1.3"
                "1s1ja692wyhbv7f60mc0x90h7kn1pv65xkqi2y4imarbmilmlnl7"))

(define rust-jni-0.21.1
  (crate-source "jni" "0.21.1"
                "15wczfkr2r45slsljby12ymf2hij8wi5b104ghck9byjnwmsm1qs"))

(define rust-jni-0.22.4
  (crate-source "jni" "0.22.4"
                "161lza8gz071h22pgyqyx4n91ixd691z2dbb1pq2g97k5i49mzay"))

(define rust-jni-macros-0.22.4
  (crate-source "jni-macros" "0.22.4"
                "18v02mcn5c7mb2yw6r930xg6ynsn7hwkxv8z2kdhn3qprjn0j0d0"))

(define rust-jni-sys-0.3.1
  (crate-source "jni-sys" "0.3.1"
                "0n1j8fbz081w1igfrpc79n6vgm7h3ik34nziy5fjgq5nz7hm59j1"))

(define rust-jni-sys-0.4.1
  (crate-source "jni-sys" "0.4.1"
                "1wlahx6f2zhczdjqyn8mk7kshb8x5vsd927sn3lvw41rrf47ldy6"))

(define rust-jni-sys-macros-0.4.1
  (crate-source "jni-sys-macros" "0.4.1"
                "0r32gbabrak15a7p487765b5wc0jcna2yv88mk6m1zjqyi1bkh1q"))

(define rust-jobserver-0.1.34
  (crate-source "jobserver" "0.1.34"
                "0cwx0fllqzdycqn4d6nb277qx5qwnmjdxdl0lxkkwssx77j3vyws"))

(define rust-jobserver-0.1.35
  (crate-source "jobserver" "0.1.35"
                "1crwgbb0wjph42ni4hqryjxlv4vlr0hyk81g76id9fpa56ysq00w"))

(define rust-jpeg-decoder-0.3.2
  (crate-source "jpeg-decoder" "0.3.2"
                "01qs04rnackrc5xhw7w9difn2h3pqsdbhgdz7nqn9gklicfhz080"))

(define rust-js-sys-0.3.105
  (crate-source "js-sys" "0.3.105"
                "17pr58p55pxbflkjl2wz6pyz854j80nlgavjq4mcwr583q6x4myf"))

(define rust-js-sys-0.3.98
  (crate-source "js-sys" "0.3.98"
                "024zjwpxp6fri4j79bh1686q1x4nw4a06fh1a28zv2rzc4973pv7"))

(define rust-jsonschema-0.62.0
  (crate-source "jsonschema" "0.62.0"
                "0dci6fzsckf6zxfi2q0j3vvz868p7j7wys1hfkns63rlvjl00m2c"))

(define rust-jsonschema-regex-0.62.0
  (crate-source "jsonschema-regex" "0.62.0"
                "138ig32fajbp7g7h42fbznwdgi0zh4ykg3czdg2lrvmmv5gyznkz"))

(define rust-jsonschema-value-0.62.0
  (crate-source "jsonschema-value" "0.62.0"
                "09yiaz949iag529frhbg4xdwz4g11j4kx9g05jh1fm3308a5rdgw"))

(define rust-keyring-3.6.3
  (crate-source "keyring" "3.6.3"
                "072mzc4rk2qffdlc8c5s9h38c6fifyr9xxmsix599ra4y2pw7g7f"))

(define rust-konst-0.4.3
  (crate-source "konst" "0.4.3"
                "07fbpslpn69dq3nmskvbsscl0savg644k8glnsd2ymp3hzwdaq7n"))

(define rust-konst-proc-macros-0.4.1
  (crate-source "konst_proc_macros" "0.4.1"
                "0si52sx4v0nk0ffz4pyakvrc20b4bnfs0kkan54vvzfmv3hs4dz0"))

(define rust-lazy-static-1.5.0
  (crate-source "lazy_static" "1.5.0"
                "1zk6dqqni0193xg6iijh7i3i44sryglwgvx20spdvwk3r6sbrlmv"))

(define rust-leb128fmt-0.1.0
  (crate-source "leb128fmt" "0.1.0"
                "1chxm1484a0bly6anh6bd7a99sn355ymlagnwj3yajafnpldkv89"))

(define rust-lebe-0.5.3
  (crate-source "lebe" "0.5.3"
                "1f459clndzzm35nyd15vj5dlasyagfasp7hcgl6lh2b658rs6ybs"))

(define rust-libbz2-rs-sys-0.2.5
  (crate-source "libbz2-rs-sys" "0.2.5"
                "0k6vyakpz7h1m00mywbqkk3fq0lcjbmr8n5s6l3jds1k6wrmgcrl"))

(define rust-libc-0.2.183
  (crate-source "libc" "0.2.183"
                "17c9gyia7rrzf9gsssvk3vq9ca2jp6rh32fsw6ciarpn5djlddmm"))

(define rust-libc-0.2.186
  (crate-source "libc" "0.2.186"
                "0rnyhzjyqq9x56skkllbjzzzwym3r61lq3l4hqj64v71gw0r3av8"))

(define rust-libc-0.2.191
  (crate-source "libc" "0.2.191"
                "02i4j7pjh129y92rijaia4576131fa2xjsii1dc3c1fnlv4qgkb5"))

(define rust-libdbus-sys-0.2.7
  (crate-source "libdbus-sys" "0.2.7"
                "0hzhq0dz6lfzmhsym9m95cfhjzrwq74qdg85xkpg2012sj4lg31j"
                #:snippet '(delete-file-recursively "vendor")))

(define rust-libloading-0.8.9
  (crate-source "libloading" "0.8.9"
                "0mfwxwjwi2cf0plxcd685yxzavlslz7xirss3b9cbrzyk4hv1i6p"))

(define rust-libloading-0.9.0
  (crate-source "libloading" "0.9.0"
                "0q4bvhp4kqy2v3bw4cn2bmyq73hskqd1ansa9125gfq5x0ns4k3m"))

(define rust-libm-0.2.16
  (crate-source "libm" "0.2.16"
                "10brh0a3qjmbzkr5mf5xqi887nhs5y9layvnki89ykz9xb1wxlmn"))

(define rust-libredox-0.1.14
  (crate-source "libredox" "0.1.14"
                "02p3pxlqf54znf1jhiyyjs0i4caf8ckrd5l8ygs4i6ba3nfy6i0p"))

(define rust-libredox-0.1.24
  (crate-source "libredox" "0.1.24"
                "0nhrva4wrys367r8c8yj82k8ny8g3dsj86w9wjr9nf51az0wr034"))

(define rust-libsqlite3-sys-0.40.0
  (crate-source "libsqlite3-sys" "0.40.0"
                "05b21jgwzpk2aljq209k5cm18vrrlzq3426r1hmjc4ky1c3njvmh"
                #:snippet
                '(for-each delete-file
                           (append
                            (find-files "sqlcipher" "\\.(c|h)$")
                            (find-files "sqlite3" "\\.(c|h)$")))))

(define rust-link-section-0.15.0
  (crate-source "link-section" "0.15.0"
                "1m46qddkmnp76kwh9zfrppidkmhya8q5xsq73g35kfyy24bvjha6"))

(define rust-link-section-0.19.4
  (crate-source "link-section" "0.19.4"
                "0g5xcvjhjs6v5ink84rv7syhw8gkab8p8ykp958j66iwcxbsx6jd"))

(define rust-linktime-proc-macro-0.1.0
  (crate-source "linktime-proc-macro" "0.1.0"
                "108gasagydcdmb9hrqcd4a0y49ya21jicw905gikwl0dzw3dfk54"))

(define rust-linktime-proc-macro-0.2.3
  (crate-source "linktime-proc-macro" "0.2.3"
                "05ln47rqwf1gpa2hz9bnzmvnj8fj3pxwv0a2c1yd63w63s6c6mvy"))

(define rust-linux-raw-sys-0.12.1
  (crate-source "linux-raw-sys" "0.12.1"
                "0lwasljrqxjjfk9l2j8lyib1babh2qjlnhylqzl01nihw14nk9ij"))

(define rust-linux-raw-sys-0.4.15
  (crate-source "linux-raw-sys" "0.4.15"
                "1aq7r2g7786hyxhv40spzf2nhag5xbw2axxc1k8z5k1dsgdm4v6j"))

(define rust-litemap-0.8.1
  (crate-source "litemap" "0.8.1"
                "0xsy8pfp9s802rsj1bq2ys2kbk1g36w5dr3gkfip7gphb5x60wv3"))

(define rust-litemap-0.8.3
  (crate-source "litemap" "0.8.3"
                "1bpgpj87560hmckh3875fbahpmfxbk4g8pzns84h3ykf3nfx3na7"))

(define rust-litrs-1.0.0
  (crate-source "litrs" "1.0.0"
                "14p0kzzkavnngvybl88nvfwv031cc2qx4vaxpfwsiifm8grdglqi"))

(define rust-llama-cpp-2-0.1.146
  (crate-source "llama-cpp-2" "0.1.146"
                "15z37vy662gx7r81z2ylkdbddq39qbpawmw2br3zxh3cqxlg7c7k"))

(define rust-llama-cpp-sys-2-0.1.146
  (crate-source "llama-cpp-sys-2" "0.1.146"
                "1pb5v6qmsfkm18wfr5pm4nqkrjq4c6dx85pcip6l636iq95iwacv"
                #:snippet '(delete-file-recursively "llama.cpp")))

(define rust-lock-api-0.4.14
  (crate-source "lock_api" "0.4.14"
                "0rg9mhx7vdpajfxvdjmgmlyrn20ligzqvn8ifmaz7dc79gkrjhr2"))

(define rust-log-0.4.29
  (crate-source "log" "0.4.29"
                "15q8j9c8g5zpkcw0hnd6cf2z7fxqnvsjh3rw5mv5q10r83i34l2y"))

(define rust-log-0.4.32
  (crate-source "log" "0.4.32"
                "0fmdg0cxig7i4fwf1sw7fmg4d1gdbfzniawcfpwydy1q7320fgwm"))

(define rust-log-0.4.34
  (crate-source "log" "0.4.34"
                "1ihkzn0m33ab79fcl4mkb04n5iwqzbxzyw7l7hazqkffaqzbvy7r"))

(define rust-loom-0.7.2
  (crate-source "loom" "0.7.2"
                "1jpszf9qxv8ydpsm2h9vcyvxvyxcfkhmmfbylzd4gfbc0k40v7j1"))

(define rust-lopdf-0.47.0
  (crate-source "lopdf" "0.47.0"
                "1jpyysypg3xn065m224drd49v59rpc6411g0sszx8b96z4pm7bf6"))

(define rust-lru-0.18.5
  (crate-source "lru" "0.18.5"
                "1dc9gxqi3rqv1zpphix7f62454zbsijnrdq26y766kj78y4c36pg"))

(define rust-lru-0.19.2
  (crate-source "lru" "0.19.2"
                "1fh7jh5jygl9rmy0p5niy69w8c9l338xnjia7asyhbmlfyws3qnl"))

(define rust-lru-slab-0.1.2
  (crate-source "lru-slab" "0.1.2"
                "0m2139k466qj3bnpk66bwivgcx3z88qkxvlzk70vd65jq373jaqi"))

(define rust-lru-slab-0.1.3
  (crate-source "lru-slab" "0.1.3"
                "07y5xcnggc4f2ki68kzj93aycjc5z0j8y7scs4f31zx66yc4cl20"))

(define rust-lz4-flex-0.13.0
  (crate-source "lz4_flex" "0.13.0"
                "12j8vd343l1n3xggh38apg0fdz8ggs3f2v51720zcx185ic0v6nv"))

(define rust-lz4-flex-0.13.1
  (crate-source "lz4_flex" "0.13.1"
                "0zmrvmrcwnwgypldakvca19z5a2a11wch3dhds1giy39hvnx9w3y"))

(define rust-mac-addr-0.3.0
  (crate-source "mac-addr" "0.3.0"
                "0pq60czpy0svbwb6rxn6vq0pcwdrmga7lfy21ab8d2k41c75plnk"))

(define rust-mach-sys-0.5.4
  (crate-source "mach-sys" "0.5.4"
                "1iw7dxp1bwlv8cz5a08ma3f3mr6mqb9gizajf4cxx853h8p0qij8"))

(define rust-macro-rules-attribute-0.2.3
  (crate-source "macro_rules_attribute" "0.2.3"
                "0g7dilhaav938fxgfi4fwp4bvpx2616k023680w5fyccc1nqzbmk"))

(define rust-macro-rules-attribute-proc-macro-0.2.3
  (crate-source "macro_rules_attribute-proc_macro" "0.2.3"
                "0g5dfcskgss2w089qkh57952d1blm0zpvx2bl8q7km8jhb2s817w"))

(define rust-matchers-0.2.0
  (crate-source "matchers" "0.2.0"
                "1sasssspdj2vwcwmbq3ra18d3qniapkimfcbr47zmx6750m5llni"))

(define rust-matchit-0.8.4
  (crate-source "matchit" "0.8.4"
                "1hzl48fwq1cn5dvshfly6vzkzqhfihya65zpj7nz7lfx82mgzqa7"))

(define rust-md-5-0.11.0
  (crate-source "md-5" "0.11.0"
                "166yqj8b11pawpys7knnn77cr618cby2iywpp0dq4dh3b4gl9dk9"))

(define rust-memchr-2.8.0
  (crate-source "memchr" "2.8.0"
                "0y9zzxcqxvdqg6wyag7vc3h0blhdn7hkq164bxyx2vph8zs5ijpq"))

(define rust-memchr-2.8.1
  (crate-source "memchr" "2.8.1"
                "1n448jx01h5z2xknj6x2dhxgr8s8fb717cf6vfqj5lmhkpj7m53b"))

(define rust-memchr-2.8.3
  (crate-source "memchr" "2.8.3"
                "161xa63ipfanf8v3nb82xd5hqgydv55nzw59wyngqbz6alfaz2yg"))

(define rust-memmap2-0.9.10
  (crate-source "memmap2" "0.9.10"
                "1qz0n4ch68pz2mp07sdwnk27imdjjqy6aqir3hp9j4g0iw19hh3i"))

(define rust-memmap2-0.9.11
  (crate-source "memmap2" "0.9.11"
                "1h4qnzgarnn488ljjpg9ns5y4bw0sq0xv0fj0iqywagjnz8rw8fi"))

(define rust-memo-map-0.3.4
  (crate-source "memo-map" "0.3.4"
                "0jqjhd2ifgiv08bqnl6inglyrklzk6yi5lmv0akpx87ia33whjal"))

(define rust-micromap-0.3.0
  (crate-source "micromap" "0.3.0"
                "0x4xsjpl9fzhchp7h83k8lbrcjrlcik4yh9wj6srafgd8qqnva62"))

(define rust-mime-0.3.17
  (crate-source "mime" "0.3.17"
                "16hkibgvb9klh0w0jk5crr5xv90l3wlf77ggymzjmvl1818vnxv8"))

(define rust-mime-guess-2.0.5
  (crate-source "mime_guess" "2.0.5"
                "03jmg3yx6j39mg0kayf7w4a886dl3j15y8zs119zw01ccy74zi7p"))

(define rust-minicov-0.3.8
  (crate-source "minicov" "0.3.8"
                "0kg2bajhhzwafpvhqpvfaddrwy6z0ggvqlirdpb0b5jnj6jbcsa8"))

(define rust-minijinja-2.24.0
  (crate-source "minijinja" "2.24.0"
                "1jdlr681pa11773hzpmdgsfqc8ghfnbyq7lskjqi9rplvgv6r246"))

(define rust-minijinja-contrib-2.24.0
  (crate-source "minijinja-contrib" "2.24.0"
                "04av6p5l8aahr8ym7168kzclw491v7ypq7ligl7rydy2gc3mygmx"))

(define rust-minimal-lexical-0.2.1
  (crate-source "minimal-lexical" "0.2.1"
                "16ppc5g84aijpri4jzv14rvcnslvlpphbszc7zzp6vfkddf4qdb8"))

(define rust-miniz-oxide-0.8.9
  (crate-source "miniz_oxide" "0.8.9"
                "05k3pdg8bjjzayq3rf0qhpirq9k37pxnasfn4arbs17phqn6m9qz"))

(define rust-miniz-oxide-0.9.1
  (crate-source "miniz_oxide" "0.9.1"
                "0k2bgjzk2sbsynpsv4wizwxbqp6vs7g08y5anbkrh3l6a15bqgxn"))

(define rust-mio-1.2.3
  (crate-source "mio" "1.2.3"
                "1n5ryp7j5fga38z7php5yy9k7ia24rp6cl9gm27zwar6khz4862b"))

(define rust-mio-1.2.4
  (crate-source "mio" "1.2.4"
                "1vl6px9zy0pwhlwnw3cknsqyzkg8bcpiwiq4cgicf2fwgywfv20p"))

(define rust-mockall-0.15.0
  (crate-source "mockall" "0.15.0"
                "12mgvvd7c9k2rs71cak3dknmpvnwnbyj1x3bx4jljcyfwggysv0s"))

(define rust-mockall-derive-0.15.0
  (crate-source "mockall_derive" "0.15.0"
                "1n3g84c6m7av8x2v1filfvlj7qdic17c46l61gnaw553x3xidzlw"))

(define rust-monostate-0.1.18
  (crate-source "monostate" "0.1.18"
                "0rzgfqn1p7lfrx6hv6pnkdffkc5sgckbf5wgj3qvxmf9yrrs4h9k"))

(define rust-monostate-impl-0.1.18
  (crate-source "monostate-impl" "0.1.18"
                "1sg7wsfnz8smn8wpd3gl9xbiimbgl978s1jr5ycvymxgh1anvnz4"))

(define rust-more-asserts-0.3.1
  (crate-source "more-asserts" "0.3.1"
                "0zj0f9z73nsn1zxk2y21f0mmafvz7dz5v93prlxwdndb3jbadbqz"))

(define rust-moxcms-0.8.1
  (crate-source "moxcms" "0.8.1"
                "0jz4fd5f7pdn1rngqc96lxriqjkym1lswdhdbjr037s8p9ac31dv"))

(define rust-multiversion-no-op-1.0.0
  (crate-source "multiversion_no_op" "1.0.0"
                "03d2k7xk7vky38q48h08miw4jca34ymckggnrqggn60vlddvagvl"))

(define rust-n0-dns-resolver-0.1.0
  (crate-source "n0-dns-resolver" "0.1.0"
                "1xs82h6rmq0xlp31nvjk8cn5qh3p4kyf8bjx2lafggl6lz4rjp2k"))

(define rust-n0-error-1.0.1
  (crate-source "n0-error" "1.0.1"
                "00dhif18vpynwj3vmwws3y5ipqa9a0g8ay3836yfcp37fjhrxi96"))

(define rust-n0-error-macros-1.0.1
  (crate-source "n0-error-macros" "1.0.1"
                "17z73dh45r0lb479cykghmxhqcp5k31563n4d0v6yqfn21j384j4"))

(define rust-n0-future-0.3.2
  (crate-source "n0-future" "0.3.2"
                "1gib66rfk891ffavl09x9668pa23a9kawd1xhml0wib1p3grkaz2"))

(define rust-n0-watcher-1.0.0
  (crate-source "n0-watcher" "1.0.0"
                "09nqzphnqi6jsfnif9sf9pxv4wsmifnif1cx2i5l3dyhb9s1iimv"))

(define rust-nanoid-0.5.0
  (crate-source "nanoid" "0.5.0"
                "0wvqg7iwmj6m663jfwpzv8d54wryxscx5wq7rzqc6k06zr0xwa46"))

(define rust-native-tls-0.2.18
  (crate-source "native-tls" "0.2.18"
                "1wmv0g5p6jwyyslyw88w5fv9kc9qvjd1hi2d4sfl4qm19vhh0ma6"))

(define rust-ndk-context-0.1.1
  (crate-source "ndk-context" "0.1.1"
                "12sai3dqsblsvfd1l1zab0z6xsnlha3xsfl7kagdnmj3an3jvc17"))

(define rust-netdev-0.47.0
  (crate-source "netdev" "0.47.0"
                "1yx9wil2vl2gqvkp0xjaglx57fia4r2zvi91sybhcq31h0zx394q"))

(define rust-netlink-packet-core-0.9.0
  (crate-source "netlink-packet-core" "0.9.0"
                "1par81yylm5kcv64wa8p7ph05gp6l1h6hw0l4wq22blckapjsvid"))

(define rust-netlink-packet-route-0.33.0
  (crate-source "netlink-packet-route" "0.33.0"
                "0xjm1mfvx5hai6zbcxfqqgxjp3v6fa654y08zzhhd9bkigy8zm2r"))

(define rust-netlink-proto-0.13.0
  (crate-source "netlink-proto" "0.13.0"
                "0awg8c5ia89sdq2qgdi2b3c58fdqfa6fj54gkr4xnv3w4kk3mq4p"))

(define rust-netlink-sys-0.9.0
  (crate-source "netlink-sys" "0.9.0"
                "041sm0a1qk3mpwmlrsv8mj1asgbwcrp85q0gjjgg83a21gh3i7f9"))

(define rust-netwatch-0.20.2
  (crate-source "netwatch" "0.20.2"
                "15z5s34ffgdfqs9wlzd0nhvpbanbm29m2nd1r4gpqp90m4f7mkra"))

(define rust-nibble-vec-0.1.0
  (crate-source "nibble_vec" "0.1.0"
                "0hsdp3s724s30hkqz74ky6sqnadhp2xwcj1n1hzy4vzkz4yxi9bp"))

(define rust-nix-0.26.4
  (crate-source "nix" "0.26.4"
                "06xgl4ybb8pvjrbmc3xggbgk3kbs1j0c4c0nzdfrmpbgrkrym2sr"
                #:snippet '(delete-file-recursively "test")))

(define rust-nix-0.31.3
  (crate-source "nix" "0.31.3"
                "0gbwnjfny9rq9hl5bz4ry520n9rnfknna4bg88n66f7zx3yx486g"))

(define rust-nom-7.1.3
  (crate-source "nom" "7.1.3"
                "0jha9901wxam390jcf5pfa0qqfrgh8li787jx2ip0yk5b8y9hwyj"))

(define rust-nom-8.0.0
  (crate-source "nom" "8.0.0"
                "01cl5xng9d0gxf26h39m0l8lprgpa00fcc75ps1yzgbib1vn35yz"))

(define rust-noq-1.5.0
  (crate-source "noq" "1.5.0"
                "18l75mjc8ibcl048s3q5ckr1ci1lawrjqy45hi56ihkq7fzzhb0c"))

(define rust-noq-proto-1.5.0
  (crate-source "noq-proto" "1.5.0"
                "1lr5z28cwn774hj72pxac7rskv4rwzi5w2gmq782kdgrs60mrcdg"))

(define rust-noq-udp-1.5.0
  (crate-source "noq-udp" "1.5.0"
                "17x22xbwbyxwj6vwpka4ais7ivjbsl6kr408avbi30jj3migcvbi"))

(define rust-ntapi-0.4.3
  (crate-source "ntapi" "0.4.3"
                "1bl0d73avwla7laa4pkqvzvifjbs0avg65w01zxjydgx3likbcy3"))

(define rust-nu-ansi-term-0.50.3
  (crate-source "nu-ansi-term" "0.50.3"
                "1ra088d885lbd21q1bxgpqdlk1zlndblmarn948jz2a40xsbjmvr"))

(define rust-num-0.4.3
  (crate-source "num" "0.4.3"
                "08yb2fc1psig7pkzaplm495yp7c30m4pykpkwmi5bxrgid705g9m"))

(define rust-num-bigint-0.4.8
  (crate-source "num-bigint" "0.4.8"
                "0ry3xjal8f5xhdinani268ci13h14mf7j4w0y1gflfzhw3knk7n8"))

(define rust-num-bigint-0.5.1
  (crate-source "num-bigint" "0.5.1"
                "1h77ycws79m3j1s68jq5pvaiifi9z4b76cjhwqw042m8q05q5rwk"))

(define rust-num-cmp-0.1.0
  (crate-source "num-cmp" "0.1.0"
                "1alavi36shn32b3cwbmkncj1wal3y3cwzkm21bxy5yil5hp5ncv3"))

(define rust-num-complex-0.4.6
  (crate-source "num-complex" "0.4.6"
                "15cla16mnw12xzf5g041nxbjjm9m85hdgadd5dl5d0b30w9qmy3k"))

(define rust-num-conv-0.2.0
  (crate-source "num-conv" "0.2.0"
                "0l4hj7lp8zbb9am4j3p7vlcv47y9bbazinvnxx9zjhiwkibyr5yg"))

(define rust-num-conv-0.2.2
  (crate-source "num-conv" "0.2.2"
                "0hg4f9bwmy7cwpxdkm165dmkfc8jhkkayci234jsmi5ssb33j5sj"))

(define rust-num-cpus-1.17.0
  (crate-source "num_cpus" "1.17.0"
                "0fxjazlng4z8cgbmsvbzv411wrg7x3hyxdq8nxixgzjswyylppwi"))

(define rust-num-derive-0.4.2
  (crate-source "num-derive" "0.4.2"
                "00p2am9ma8jgd2v6xpsz621wc7wbn1yqi71g15gc3h67m7qmafgd"))

(define rust-num-enum-0.7.6
  (crate-source "num_enum" "0.7.6"
                "09kg0c2y08npdv0c9dbm4m9a9wz8w2qaiqqxl4gj3v22hj1wl2sx"))

(define rust-num-enum-derive-0.7.6
  (crate-source "num_enum_derive" "0.7.6"
                "1y0x9z49s27vdas6mglqbv02sgkdmbr8ns2kwspzrp2ra81rh2b8"))

(define rust-num-format-0.4.4
  (crate-source "num-format" "0.4.4"
                "1hvjmib117jspyixfr76f900mhz5zfn71dnyqg9iywb339vxjlm6"))

(define rust-num-integer-0.1.47
  (crate-source "num-integer" "0.1.47"
                "02z1p3azy6p10n99skrab4a6hhfd4amf2i9gm8sxqd1p9dfxkqkw"))

(define rust-num-iter-0.1.46
  (crate-source "num-iter" "0.1.46"
                "12q4x0lp9l6bvsak1p5q24lvfzl99ak9vzmwhqbwksm1d6yh0a69"))

(define rust-num-rational-0.4.2
  (crate-source "num-rational" "0.4.2"
                "093qndy02817vpgcqjnj139im3jl7vkq4h68kykdqqh577d18ggq"))

(define rust-num-threads-0.1.7
  (crate-source "num_threads" "0.1.7"
                "1ngajbmhrgyhzrlc4d5ga9ych1vrfcvfsiqz6zv0h2dpr2wrhwsw"))

(define rust-num-traits-0.2.19
  (crate-source "num-traits" "0.2.19"
                "0h984rhdkkqd4ny9cif7y2azl3xdfb7768hb9irhpsch4q3gq787"))

(define rust-oauth2-5.0.0
  (crate-source "oauth2" "5.0.0"
                "0zfn67m93qfh9gyxxx1hj6yprk9dkr3hm1mi4ni23pqlj3kikqji"))

(define rust-objc2-0.6.4
  (crate-source "objc2" "0.6.4"
                "17x8qpl512frscfqbmgjr20kg3y4r0xdqxphja17dz5f0znsh4is"))

(define rust-objc2-app-kit-0.3.2
  (crate-source "objc2-app-kit" "0.3.2"
                "132ijwni8lsi8phq7wnmialkxp46zx998fns3zq5np0ya1mr77nl"))

(define rust-objc2-core-foundation-0.3.2
  (crate-source "objc2-core-foundation" "0.3.2"
                "0dnmg7606n4zifyjw4ff554xvjmi256cs8fpgpdmr91gckc0s61a"))

(define rust-objc2-core-graphics-0.3.2
  (crate-source "objc2-core-graphics" "0.3.2"
                "01x8413pxq0m5rwidlaczni8v5cz9dc3xqzq8l9zlpl9cv8cj8p0"))

(define rust-objc2-encode-4.1.0
  (crate-source "objc2-encode" "4.1.0"
                "0cqckp4cpf68mxyc2zgnazj8klv0z395nsgbafa61cjgsyyan9gg"))

(define rust-objc2-foundation-0.3.2
  (crate-source "objc2-foundation" "0.3.2"
                "0wijkxzzvw2xkzssds3fj8279cbykz2rz9agxf6qh7y2agpsvq73"))

(define rust-objc2-io-kit-0.3.2
  (crate-source "objc2-io-kit" "0.3.2"
                "05dvfcf97w39daaj5qsbfc399lw9hbx3s4h9nwgxrmlpjnizpyik"))

(define rust-objc2-io-surface-0.3.2
  (crate-source "objc2-io-surface" "0.3.2"
                "07fqx4fmwydf2arrc4xs4awv7zyzzxh60fyqdfmrpm9n148qh1qq"))

(define rust-objc2-metal-0.3.2
  (crate-source "objc2-metal" "0.3.2"
                "1527q158b8kagmdzlmvg782s5m7h15j62x1d2ps0ml0hd9vmy4m0"))

(define rust-objc2-open-directory-0.3.2
  (crate-source "objc2-open-directory" "0.3.2"
                "0vb77yig142s54vrhlcq98ykv8qm82x2n1yzzqfj1xgd4z9bx0mv"))

(define rust-objc2-security-0.3.2
  (crate-source "objc2-security" "0.3.2"
                "0nl9dnnjj0z6yaw5s70szkd62acbgmxgg44km6syilcv20vy37vh"))

(define rust-objc2-system-configuration-0.3.2
  (crate-source "objc2-system-configuration" "0.3.2"
                "15m39m325yhkjpcagcygbv3qx19vr4ym4kdqramwqm6src8vs5kj"))

(define rust-object-0.37.3
  (crate-source "object" "0.37.3"
                "1zikiy9xhk6lfx1dn2gn2pxbnfpmlkn0byd7ib1n720x0cgj0xpz"))

(define rust-oid-registry-0.8.1
  (crate-source "oid-registry" "0.8.1"
                "1dxm6qkkkk4dq3ln1v83d80k8bvicm6mspsxrj3n06yy7pzhrx0j"))

(define rust-once-cell-1.21.4
  (crate-source "once_cell" "1.21.4"
                "0l1v676wf71kjg2khch4dphwh1jp3291ffiymr2mvy1kxd5kwz4z"))

(define rust-once-cell-polyfill-1.70.2
  (crate-source "once_cell_polyfill" "1.70.2"
                "1zmla628f0sk3fhjdjqzgxhalr2xrfna958s632z65bjsfv8ljrq"))

(define rust-oneshot-0.1.13
  (crate-source "oneshot" "0.1.13"
                "01x1rp6s5hxx87n2pc5101lxgdrj0gnxj45zss2qb8li4m6cm6r6"))

(define rust-oneshot-0.2.1
  (crate-source "oneshot" "0.2.1"
                "033z8p0w8xcnigwapi0w7l5hpizc62rgrgl0z6wkys9cl0b19qng"))

(define rust-onig-6.5.3
  (crate-source "onig" "6.5.3"
                "1qh9qyv59ca5py5x5bvmfpi9sjyhls80r20sq638jhzrk3vcphqc"))

(define rust-onig-sys-69.9.3
  (crate-source "onig_sys" "69.9.3"
                "1mzd6l3vjb8iw7jwk7l99jvj279wh0d8wf4nb2w56zp70iv32s0y"
                #:snippet '(delete-file-recursively "oniguruma")))

(define rust-oorandom-11.1.5
  (crate-source "oorandom" "11.1.5"
                "07mlf13z453fq01qff38big1lh83j8l6aaglf63ksqzzqxc0yyfn"))

(define rust-opaque-debug-0.3.1
  (crate-source "opaque-debug" "0.3.1"
                "10b3w0kydz5jf1ydyli5nv10gdfp97xh79bgz327d273bs46b3f0"))

(define rust-open-5.4.5
  (crate-source "open" "5.4.5"
                "15faqj24cm451lhj148x9xxhlji9ckqb4vl9sq269ljsfa78p34d"))

(define rust-openssl-0.10.81
  (crate-source "openssl" "0.10.81"
                "0ibsv2ppsjrp62jqyzprhay9vczk1bw9xvdr3h4h7fxsy0kkm0kp"
                #:snippet '(delete-file-recursively "test")))

(define rust-openssl-0.10.82
  (crate-source "openssl" "0.10.82"
                "18is34plw86lmkn6njxpd7mrvya2dmdkcv7yxfkxqsm5jhg13s2d"))

(define rust-openssl-macros-0.1.1
  (crate-source "openssl-macros" "0.1.1"
                "173xxvfc63rr5ybwqwylsir0vq6xsj4kxiv4hmg4c3vscdmncj59"))

(define rust-openssl-probe-0.2.1
  (crate-source "openssl-probe" "0.2.1"
                "1gpwpb7smfhkscwvbri8xzbab39wcnby1jgz1s49vf1aqgsdx1vw"))

(define rust-openssl-src-300.5.5+3.5.5 #f)

(define rust-openssl-src-300.6.1+3.6.3 #f)

(define rust-openssl-sys-0.9.117
  (crate-source "openssl-sys" "0.9.117"
                "159nf6jsqnmsynkh6gjzx088q1ifll7v88sss8qdk363n9mpwzml"
                #:snippet
                #~(begin
                    ;; Remove dependency on boringssl and vendor openssl source.
                    (substitute* "Cargo.toml.orig"
                      (("vendored = .*") "vendored = []\n")
                      ((".*bssl.*") "")
                      ((".*openssl-src.*") "")
                      ;; Allow any version of bindgen.
                      (("(bindgen = \\{ version =) \".*\"," _ bindgen)
                       (string-append bindgen "\"*\",")))
                    (copy-file "Cargo.toml.orig" "Cargo.toml"))))

(define rust-openssl-sys-0.9.118
  (crate-source "openssl-sys" "0.9.118"
                "1bk07k72zm9116z3bw80sxw3fy4z7v5mblr9r3hzbflyxkb17i0r"
                #:snippet
                #~(begin
                    ;; Remove dependency on boringssl and vendor openssl source.
                    (substitute* "Cargo.toml.orig"
                      (("vendored = .*") "vendored = []\n")
                      ((".*bssl.*") "")
                      ((".*openssl-src.*") "")
                      ;; Allow any version of bindgen.
                      (("(bindgen = \\{ version =) \".*\"," _ bindgen)
                       (string-append bindgen "\"*\",")))
                    (copy-file "Cargo.toml.orig" "Cargo.toml"))))

(define rust-opentelemetry-0.33.1
  (crate-source "opentelemetry" "0.33.1"
                "1vnrd8d4khv82xqb80yy4sixmx78c5dhhz2c3saa8xf8r5m1l7wc"))

(define rust-opentelemetry-appender-tracing-0.33.1
  (crate-source "opentelemetry-appender-tracing" "0.33.1"
                "1iy5s849mmdsp5smp2js667zsripy53addwczpjq1kj67k2z208z"))

(define rust-opentelemetry-http-0.33.1
  (crate-source "opentelemetry-http" "0.33.1"
                "04g8nzsqm0p38k37jh3icjw1rilvyz5v5dd7magph178isylj8ih"))

(define rust-opentelemetry-otlp-0.33.1
  (crate-source "opentelemetry-otlp" "0.33.1"
                "06ifiklf5x6qj12r2ivx372vbf1pk6ck3j1ixwl72dhyhhjaymh7"))

(define rust-opentelemetry-proto-0.33.1
  (crate-source "opentelemetry-proto" "0.33.1"
                "1bmgs4j2apyq097j2qwm1i688r15gghlp845rldk969jvkfzaxnm"))

(define rust-opentelemetry-sdk-0.33.1
  (crate-source "opentelemetry_sdk" "0.33.1"
                "0qb0hq325pxarxjkrr1vmpa3zvx0787gs1kh4281jkcpn8nr2aip"))

(define rust-opentelemetry-stdout-0.33.1
  (crate-source "opentelemetry-stdout" "0.33.1"
                "12lh5clq7kl32bf69xh7bya2xmp9zz83a7pgkgkpqy1l35kcdyra"))

(define rust-option-ext-0.2.0
  (crate-source "option-ext" "0.2.0"
                "0zbf7cx8ib99frnlanpyikm1bx8qn8x602sw1n7bg6p9x94lyx04"))

(define rust-os-str-bytes-6.6.1
  (crate-source "os_str_bytes" "6.6.1"
                "1885z1x4sm86v5p41ggrl49m58rbzzhd1kj72x46yy53p62msdg2"))

(define rust-outref-0.5.2
  (crate-source "outref" "0.5.2"
                "03pzw9aj4qskqhh0fkagy2mkgfwgj5a1m67ajlba5hw80h68100s"))

(define rust-papaya-0.2.5
  (crate-source "papaya" "0.2.5"
                "1bn07sad6cq30a1kwjahgfy9s91pyikqk6sh8a66j14l993l496s"))

(define rust-parking-2.2.1
  (crate-source "parking" "2.2.1"
                "1fnfgmzkfpjd69v4j9x737b1k8pnn054bvzcn5dm3pkgq595d3gk"))

(define rust-parking-lot-0.12.5
  (crate-source "parking_lot" "0.12.5"
                "06jsqh9aqmc94j2rlm8gpccilqm6bskbd67zf6ypfc0f4m9p91ck"))

(define rust-parking-lot-core-0.9.12
  (crate-source "parking_lot_core" "0.9.12"
                "1hb4rggy70fwa1w9nb0svbyflzdc69h047482v2z3sx2hmcnh896"))

(define rust-paste-1.0.15
  (crate-source "paste" "1.0.15"
                "02pxffpdqkapy292harq6asfjvadgp1s005fip9ljfsn9fvxgh2p"))

(define rust-pastey-0.2.3
  (crate-source "pastey" "0.2.3"
                "1d1mk45ma9w54ppws8x096q96qhqirxmj9j3hchj7fmi1087zrif"))

(define rust-path-abs-0.5.1
  (crate-source "path_abs" "0.5.1"
                "1hrkjrk9w2mhgzwl84gl2lmajs7yagdrcpxnjf51vh1a6kv05vq5"))

(define rust-pathdiff-0.2.3
  (crate-source "pathdiff" "0.2.3"
                "1lrqp4ip05df8dzldq6gb2c1sq2gs54gly8lcnv3rhav1qhwx56z"))

(define rust-pem-4.0.0
  (crate-source "pem" "4.0.0"
                "087i4xarp8mhlxir1xc23g1p6md0zn5dv3wyx5fmal8j7n5ajm6k"))

(define rust-pem-rfc7468-0.7.0
  (crate-source "pem-rfc7468" "0.7.0"
                "04l4852scl4zdva31c1z6jafbak0ni5pi0j38ml108zwzjdrrcw8"))

(define rust-pem-rfc7468-1.0.0
  (crate-source "pem-rfc7468" "1.0.0"
                "1nck8ig71axy21lsick2f9vcw7329mlx2hs88d382wz7w0im8c56"))

(define rust-percent-encoding-2.3.2
  (crate-source "percent-encoding" "2.3.2"
                "083jv1ai930azvawz2khv7w73xh8mnylk7i578cifndjn5y64kwv"))

(define rust-pharos-0.5.3
  (crate-source "pharos" "0.5.3"
                "055lg1dzrxnryfy34a9cyrg21b7cl6l2frfx2p7fdvkz864p6mp9"))

(define rust-phf-0.12.1
  (crate-source "phf" "0.12.1"
                "1dz85g1wshfca83mrq3va9rm9n8qcdjlpv1i3908y5zc9j4p6cli"))

(define rust-phf-0.14.0
  (crate-source "phf" "0.14.0"
                "1xm2nbg5c59b5wvvv4v3sd3sknrlg2z17bkzk440p2090dw7h0q1"))

(define rust-phf-generator-0.14.0
  (crate-source "phf_generator" "0.14.0"
                "003i8qw6ghkcvs6bmxdhnq1a1kmpwbciakazjsybx8fmb44jxdmf"))

(define rust-phf-macros-0.14.0
  (crate-source "phf_macros" "0.14.0"
                "11g0wm4xric3nf9b9czpign7svk94ik0qq6s61vd496l4v5d1a2z"))

(define rust-phf-shared-0.12.1
  (crate-source "phf_shared" "0.12.1"
                "10cr16wpmbjxd7w6k98sxw9yw3zxnzscybl9jzyq3digi045a006"))

(define rust-phf-shared-0.14.0
  (crate-source "phf_shared" "0.14.0"
                "12dalcsaq83pfydhq81195aal0ld9vdx3swz6kk9ncfrw8kr1zf6"))

(define rust-pin-project-1.1.11
  (crate-source "pin-project" "1.1.11"
                "05zm3y3bl83ypsr6favxvny2kys4i19jiz1y18ylrbxwsiz9qx7i"))

(define rust-pin-project-1.1.13
  (crate-source "pin-project" "1.1.13"
                "09091qp946lpmjz4yp0xil1r5v4hgc91fi19dg5csayhdqrv4ri4"))

(define rust-pin-project-internal-1.1.11
  (crate-source "pin-project-internal" "1.1.11"
                "1ik4mpb92da75inmjvxf2qm61vrnwml3x24wddvrjlqh1z9hxcnr"))

(define rust-pin-project-internal-1.1.13
  (crate-source "pin-project-internal" "1.1.13"
                "12rzlh07i1sdgrvzj6wgkka5bjqyvbfsl8knq6qi7g16m7q9aqy9"))

(define rust-pin-project-lite-0.2.17
  (crate-source "pin-project-lite" "0.2.17"
                "1kfmwvs271si96zay4mm8887v5khw0c27jc9srw1a75ykvgj54x8"))

(define rust-pin-project-lite-0.2.19
  (crate-source "pin-project-lite" "0.2.19"
                "1zhg936sbx39c5mxhs1y9b2xdg3wd2bfxmzzyb9and0v0bawh87i"))

(define rust-pin-utils-0.1.0
  (crate-source "pin-utils" "0.1.0"
                "117ir7vslsl2z1a7qzhws4pd01cg2d3338c47swjyvqv2n60v1wb"))

(define rust-piper-0.2.5
  (crate-source "piper" "0.2.5"
                "1hd3j94mw5dwc457gs9ssb2r5b9iipywndf5srqx7pj38jd4fdf8"))

(define rust-pkcs8-0.11.0
  (crate-source "pkcs8" "0.11.0"
                "1dqwyaj018cb0dyawgj42a799s3ys81r13ga6ihaaxf7d7d166a5"))

(define rust-pkg-config-0.3.32
  (crate-source "pkg-config" "0.3.32"
                "0k4h3gnzs94sjb2ix6jyksacs52cf1fanpwsmlhjnwrdnp8dppby"))

(define rust-pkg-config-0.3.34
  (crate-source "pkg-config" "0.3.34"
                "0j05h08nzg0q8rf6lzw7nry0b7kn7x97vc9n4hwrl52fqzxn9d7n"))

(define rust-plain-0.2.3
  (crate-source "plain" "0.2.3"
                "19n1xbxb4wa7w891268bzf6cbwq4qvdb86bik1z129qb0xnnnndl"))

(define rust-plist-1.10.1
  (crate-source "plist" "1.10.1"
                "1jwmh4wxm67xq8r5zslxk37zcl89bfnaazi9582gf4wc6bgbm5i8"))

(define rust-png-0.17.16
  (crate-source "png" "0.17.16"
                "09kmkms9fmkbkarw0lnf0scqvjwwg3r7riddag0i3q39r0pil5c2"))

(define rust-png-0.18.1
  (crate-source "png" "0.18.1"
                "0qca282xp8a6d7mikxrwji3f52mjn4vnqxz2v9iz5adj665rnxk0"))

(define rust-polling-3.11.0
  (crate-source "polling" "3.11.0"
                "0622qfbxi3gb0ly2c99n3xawp878fkrd1sl83hjdhisx11cly3jx"))

(define rust-polyval-0.6.2
  (crate-source "polyval" "0.6.2"
                "09gs56vm36ls6pyxgh06gw2875z2x77r8b2km8q28fql0q6yc7wx"))

(define rust-portable-atomic-1.13.1
  (crate-source "portable-atomic" "1.13.1"
                "0j8vlar3n5acyigq8q6f4wjx3k3s5yz0rlpqrv76j73gi5qr8fn3"))

(define rust-portable-atomic-1.15.0
  (crate-source "portable-atomic" "1.15.0"
                "11csag858ndk5w4yz17h91vy53ynh67r2903gwwdn2cnilzbdj05"))

(define rust-portable-atomic-util-0.2.8
  (crate-source "portable-atomic-util" "0.2.8"
                "059729m166s1ccvqfyj6lv0wz5kr4qh6yb2gphf3mk5yyfvkxaqh"))

(define rust-postcard-1.1.3
  (crate-source "postcard" "1.1.3"
                "094srff139n7m8g5ssq36ag6s29ikf7fgpz660x2hkj5vnsw6r37"))

(define rust-postcard-derive-0.2.2
  (crate-source "postcard-derive" "0.2.2"
                "1fz2dw506sbsvsfnm39d183diz17yx3bm0f8kkncx5x11782n8z0"))

(define rust-potential-utf-0.1.4
  (crate-source "potential_utf" "0.1.4"
                "0xxg0pkfpq299wvwln409z4fk80rbv55phh3f1jhjajy5x1ljfdp"))

(define rust-potential-utf-0.1.6
  (crate-source "potential_utf" "0.1.6"
                "0qbndl2fpphq7mph41m11vaixs05xrh1s451wxlgap4fdnybjgnq"))

(define rust-powerfmt-0.2.0
  (crate-source "powerfmt" "0.2.0"
                "14ckj2xdpkhv3h6l5sdmb9f1d57z8hbfpdldjc2vl5givq2y77j3"))

(define rust-pprof-0.15.0
  (crate-source "pprof" "0.15.0"
                "11xi8bm2bcas75zf11cnv0bijkr1v3pzhaq37dksgvvmfsj1v81q"))

(define rust-ppv-lite86-0.2.21
  (crate-source "ppv-lite86" "0.2.21"
                "1abxx6qz5qnd43br1dd9b2savpihzjza8gb4fbzdql1gxp2f7sl5"))

(define rust-predicates-3.1.4
  (crate-source "predicates" "3.1.4"
                "1ziwwshyl5d7yf9anyb8ldamqrx0kv1w3mhdnzkpx8i85y9z5a5d"))

(define rust-predicates-core-1.0.10
  (crate-source "predicates-core" "1.0.10"
                "0i6ia05imr1fsppc1z2lg0g2kpalz7crmlx0n4ql0sqnyd38glya"))

(define rust-predicates-tree-1.0.13
  (crate-source "predicates-tree" "1.0.13"
                "1wp2farzvl4aarpa3sdq59bd1rk0zzqrszj6n0fi7j1rgf21ppnh"))

(define rust-prettyplease-0.2.37
  (crate-source "prettyplease" "0.2.37"
                "0azn11i1kh0byabhsgab6kqs74zyrg69xkirzgqyhz6xmjnsi727"))

(define rust-prettyplease-0.3.0
  (crate-source "prettyplease" "0.3.0"
                "1h203bs7923vf7508nsxh8i7jx1lq7qm89pnzb10yi9ffm60zzib"))

(define rust-proc-macro-crate-3.5.0
  (crate-source "proc-macro-crate" "3.5.0"
                "0kv1g1d1zjwxlgcaba2qlshzyy32j03xic8rskqlcr5mnblsfyz6"))

(define rust-proc-macro2-1.0.106
  (crate-source "proc-macro2" "1.0.106"
                "0d09nczyaj67x4ihqr5p7gxbkz38gxhk4asc0k8q23g9n85hzl4g"))

(define rust-proc-macro2-1.0.107
  (crate-source "proc-macro2" "1.0.107"
                "1nb6ly8kp65f724kj73ippc7lvydss24sm2vagk6qpklpg4pwplq"))

(define rust-process-wrap-10.0.0
  (crate-source "process-wrap" "10.0.0"
                "04idqjfyfib4vms05zriza2rqagi06vlsn651fsiwx74s0vl4gqf"))

(define rust-process-wrap-9.1.0
  (crate-source "process-wrap" "9.1.0"
                "0mfzgksv68wn6ixiv05dsr24pvpbwa16cg0r9m1mi48iv7x2x11f"))

(define rust-prost-0.12.6
  (crate-source "prost" "0.12.6"
                "0a8z87ir8yqjgl1kxbdj30a7pzsjs9ka85szll6i6xlb31f47cfy"))

(define rust-prost-0.14.3
  (crate-source "prost" "0.14.3"
                "0s057z9nzggzy7x4bbsiar852hg7zb81f4z4phcdb0ig99971snj"))

(define rust-prost-0.14.4
  (crate-source "prost" "0.14.4"
                "1qas5v5rap45f43v3ja0jngxrrafrkcwl0iw5a3ld1pz2rscd2jj"))

(define rust-prost-derive-0.12.6
  (crate-source "prost-derive" "0.12.6"
                "1waaq9d2f114bvvpw957s7vsx268licnfawr20b51ydb43dxrgc1"))

(define rust-prost-derive-0.14.3
  (crate-source "prost-derive" "0.14.3"
                "02zvva6kb0pfvlyc4nac6gd37ncjrs8jq5scxcq4nbqkc8wh5ii7"))

(define rust-prost-derive-0.14.4
  (crate-source "prost-derive" "0.14.4"
                "1pqa77d7da5pf6ba3kjj7510m5cynz6902ax01ckvr0pfrgv4w5m"))

(define rust-prost-types-0.14.3
  (crate-source "prost-types" "0.14.3"
                "1mrxrciryfgi6a0vmrgyj3g27r9hdhlgwkq71cgv3icbvg5w94c9"))

(define rust-protobuf-3.7.2
  (crate-source "protobuf" "3.7.2"
                "1x4riz4znnjsqpdxnhxj0aq8rfivmbv4hfqmd3gbbn77v96isnnn"))

(define rust-protobuf-codegen-3.7.2
  (crate-source "protobuf-codegen" "3.7.2"
                "1kjaakqk0595akxdhv68w23zw136hw0h0kxkyg9bn500bj17cfax"))

(define rust-protobuf-parse-3.7.2
  (crate-source "protobuf-parse" "3.7.2"
                "0wy9pnfrsk2iz2ghhvzdpp0riklrm6p8dvdfxr4d7wb04hgsmbml"))

(define rust-protobuf-support-3.7.2
  (crate-source "protobuf-support" "3.7.2"
                "1mnpn2q96bxm2vidh86m5p2x5z0z8rgfyixk1wlgjiqa3vrw4diy"))

(define rust-psl-2.1.276
  (crate-source "psl" "2.1.276"
                "18bml4j3dsasgyials5fiaxmf9zpbx2dcb56l4zl5z5pnabfia8b"))

(define rust-psl-types-2.0.11
  (crate-source "psl-types" "2.0.11"
                "1b3cz1q07iy744a39smykra2j83nv8vmni6la37wnx3ax17jkjrk"))

(define rust-publicsuffix-2.3.0
  (crate-source "publicsuffix" "2.3.0"
                "1pzsm61x49zgdcb14b5fnmjj36k129gc37lpfrgk6q5bdi2flhkg"))

(define rust-pulldown-cmark-0.13.6
  (crate-source "pulldown-cmark" "0.13.6"
                "0yxvd4k7xpdvjhmzxdpbaixphdy509s5yzzsyk9ks0azhd3bxcix"))

(define rust-pulp-0.22.3
  (crate-source "pulp" "0.22.3"
                "0sj9294yb8yr6z7vdlx467cfs4vvcwnygj0p8wpfqhlnk1ds8sh4"))

(define rust-pulp-wasm-simd-flag-0.1.1
  (crate-source "pulp-wasm-simd-flag" "0.1.1"
                "0h67yf9psibw4768lihrcidsdfqiqnhrrrblbaa64fcwggh713qx"))

(define rust-pxfm-0.1.30
  (crate-source "pxfm" "0.1.30"
                "1slrnbxd0nc96sny6x50ss1sm9ci0gig0fp1w8mw0pkgm5prapfm"))

(define rust-pyo3-0.28.3
  (crate-source "pyo3" "0.28.3"
                "04hwqcrfx9w3f67pnhjcg28y0iq1srpwv0drgwbd23mmlcw8xzci"
                #:snippet '(delete-file-recursively "branding")))

(define rust-pyo3-0.29.0
  (crate-source "pyo3" "0.29.0"
                "0707cvmc6h6hbhsj8wr8d5gl5nqy5jb8fxd4l0kgqjqxn984c9yd"
                #:snippet '(delete-file-recursively "branding")))

(define rust-pyo3-build-config-0.28.3
  (crate-source "pyo3-build-config" "0.28.3"
                "07k16mnxn220x4aw0axzcss4mn4gckhknf7qlyyck67bzpfyfs73"))

(define rust-pyo3-build-config-0.29.0
  (crate-source "pyo3-build-config" "0.29.0"
                "0y4h23a97v60ajicbcam98axbb9pjb8ql12w54pk84yhy39agqn5"))

(define rust-pyo3-ffi-0.28.3
  (crate-source "pyo3-ffi" "0.28.3"
                "07k5bxh8h2ax3v6gmb43x09wsgm003lar7pnyz57q7qbz05f2abz"))

(define rust-pyo3-ffi-0.29.0
  (crate-source "pyo3-ffi" "0.29.0"
                "0nw40nfdlnz66vd1fjh5hmvmzsi9rzwyypgads38vg0vv9kw91fa"))

(define rust-pyo3-macros-0.28.3
  (crate-source "pyo3-macros" "0.28.3"
                "04wqy9knmxkf2m12dfwbj4817p959chxhzgwsabmki27zw754vnz"))

(define rust-pyo3-macros-0.29.0
  (crate-source "pyo3-macros" "0.29.0"
                "0w8pj0nk3ay40j9imz80h4c3lydx71x362fxjhqslp86zmi3gics"))

(define rust-pyo3-macros-backend-0.28.3
  (crate-source "pyo3-macros-backend" "0.28.3"
                "1jrsh65i0vwinp5k6blbvypv8idgg0h853rkqa0qywrmv0cc5kf4"))

(define rust-pyo3-macros-backend-0.29.0
  (crate-source "pyo3-macros-backend" "0.29.0"
                "0qmkacg1d4i23nvmdficacr7f59mm3y9rwsvvir32y4rfdas38sc"))

(define rust-qrcode-0.15.0
  (crate-source "qrcode" "0.15.0"
                "0kg17s3xr9sq7ckqacs2r93655h2dpcwyjpj5izjj12hymjs7qdc"))

(define rust-quick-error-2.0.1
  (crate-source "quick-error" "2.0.1"
                "18z6r2rcjvvf8cn92xjhm2qc3jpd1ljvcbf12zv0k9p565gmb4x9"))

(define rust-quick-xml-0.26.0
  (crate-source "quick-xml" "0.26.0"
                "1kckgj8qscpi23y62zrfmni73k6h78nvhs3z9myiwq9q7g3b2l3z"))

(define rust-quick-xml-0.41.0
  (crate-source "quick-xml" "0.41.0"
                "1h9y8zry34r3mxfd5vqfj50vvvzvri4kzbx5d657jkqjalg4aq76"))

(define rust-quick-xml-0.42.0
  (crate-source "quick-xml" "0.42.0"
                "16syc42bb82hijgqg936mnwiz74x2m3zyipvschj77crvxzigca1"))

(define rust-quinn-0.11.12
  (crate-source "quinn" "0.11.12"
                "04cxgnriz43bzhicvvjjj0sjv8l7rbdrrx9ywfkmbhl5j4zf4la0"))

(define rust-quinn-0.11.9
  (crate-source "quinn" "0.11.9"
                "086gzj666dr3slmlynkvxlndy28hahgl361d6bf93hk3i6ahmqmr"))

(define rust-quinn-proto-0.11.18
  (crate-source "quinn-proto" "0.11.18"
                "1z6931x1gn4mkhrbbbww3syb4c8awc229bqz5x7lyqvnw6ynsx59"))

(define rust-quinn-proto-0.11.19
  (crate-source "quinn-proto" "0.11.19"
                "1gpg5d36v8wrm1hjrrz8jfcyflcnv8lva2sxl4wh8kzyap50qx8f"))

(define rust-quinn-udp-0.5.14
  (crate-source "quinn-udp" "0.5.14"
                "1gacawr17a2zkyri0r3m0lc9spzmxbq1by3ilyb8v2mdvjhcdpmd"))

(define rust-quinn-udp-0.5.15
  (crate-source "quinn-udp" "0.5.15"
                "15063ji7443y4z8i4pdxlid2vn0kkxjc51d6c6dfiaysavwk789m"))

(define rust-quote-1.0.45
  (crate-source "quote" "1.0.45"
                "095rb5rg7pbnwdp6v8w5jw93wndwyijgci1b5lw8j1h5cscn3wj1"))

(define rust-quote-1.0.47
  (crate-source "quote" "1.0.47"
                "00ch0yyzvv6s671ik0kcsbw8nigdaj2g3fr61kcahwx48aqlvgqz"))

(define rust-r-efi-5.3.0
  (crate-source "r-efi" "5.3.0"
                "03sbfm3g7myvzyylff6qaxk4z6fy76yv860yy66jiswc2m6b7kb9"))

(define rust-r-efi-6.0.0
  (crate-source "r-efi" "6.0.0"
                "1gyrl2k5fyzj9k7kchg2n296z5881lg7070msabid09asp3wkp7q"))

(define rust-radix-trie-0.3.0
  (crate-source "radix_trie" "0.3.0"
                "16i8lgwvnhay37hbrf1mg64hba1s4dghnx7gfcmgqdydgl132i1v"))

(define rust-rand-0.10.1
  (crate-source "rand" "0.10.1"
                "01r22vdpw6z69jzy6khnyr0ljq9im337h4j0mkyz26lnqyyfis6j"))

(define rust-rand-0.10.4
  (crate-source "rand" "0.10.4"
                "04cv998yj3apwm1hcizych49yl6bhbzc613g8s8aavkyqrvs4vwg"))

(define rust-rand-0.8.8
  (crate-source "rand" "0.8.8"
                "0k3d9psya5icpiylff1w1wjbnc3q4pb1953n1iw7gbr61ggcfn70"))

(define rust-rand-0.9.5
  (crate-source "rand" "0.9.5"
                "0hbvllk8g28mqjld6hqmckk69w296qpzg95whm3didsyg46ivvxr"))

(define rust-rand-chacha-0.3.1
  (crate-source "rand_chacha" "0.3.1"
                "123x2adin558xbhvqb8w4f6syjsdkmqff8cxwhmjacpsl1ihmhg6"))

(define rust-rand-chacha-0.9.0
  (crate-source "rand_chacha" "0.9.0"
                "1jr5ygix7r60pz0s1cv3ms1f6pd1i9pcdmnxzzhjc3zn3mgjn0nk"))

(define rust-rand-core-0.10.1
  (crate-source "rand_core" "0.10.1"
                "0s9wiacxrr100icl7i41308gcj85nlcclrc5jx1jd6p10dhigf33"))

(define rust-rand-core-0.6.4
  (crate-source "rand_core" "0.6.4"
                "0b4j2v4cb5krak1pv6kakv4sz6xcwbrmy2zckc32hsigbrwy82zc"))

(define rust-rand-core-0.9.5
  (crate-source "rand_core" "0.9.5"
                "0g6qc5r3f0hdmz9b11nripyp9qqrzb0xqk9piip8w8qlvqkcibvn"))

(define rust-rand-distr-0.5.1
  (crate-source "rand_distr" "0.5.1"
                "0qvlzxq4a2rvrf3wq0xq1bfw8iy9zqm6jlmbywqzld6g1paib1ka"))

(define rust-rand-pcg-0.10.2
  (crate-source "rand_pcg" "0.10.2"
                "0sp817pvwb3d2nxb1ww1y0f8x3kc4w198j2iqvs742hwgq9z986a"))

(define rust-rangemap-1.8.0
  (crate-source "rangemap" "1.8.0"
                "0gdaws5kkg3md7z4w7ln4sf3jkz6n3f3xl5pfr6fngvla1dx24d6"))

(define rust-raw-cpuid-11.6.0
  (crate-source "raw-cpuid" "11.6.0"
                "11j1lmrjqqnc43bxkrz0xai1g9piw3z9aap53qsj8cnpb7fd1329"))

(define rust-rayon-1.12.0
  (crate-source "rayon" "1.12.0"
                "0vcj63xgnk72c30vdrak7dhl53snnaqv9x2faf1d94hzg1kb2fgv"))

(define rust-rayon-cond-0.4.0
  (crate-source "rayon-cond" "0.4.0"
                "13s38wvsmmb2ak6ljdcqnw3cg5biaa5lmlc3h5pa1rx3az7x0r19"))

(define rust-rayon-core-1.13.0
  (crate-source "rayon-core" "1.13.0"
                "14dbr0sq83a6lf1rfjq5xdpk5r6zgzvmzs5j6110vlv2007qpq92"))

(define rust-rcgen-0.14.10
  (crate-source "rcgen" "0.14.10"
                "1n4aig4zp79qidnxhsfm9rhq4jv9f5zgwa3airc19q8dgmdf0x47"))

(define rust-reborrow-0.5.5
  (crate-source "reborrow" "0.5.5"
                "0c14ccj3fdf47a1ya21bkxqv7s2hxrcfhaw98aqd6jqg029i2983"))

(define rust-redb-3.1.1
  (crate-source "redb" "3.1.1"
                "04c6k2fngjr4y66rpsbl53hr1fy3cimk0fmd753am0n734ikd6gg"))

(define rust-redb-3.1.3
  (crate-source "redb" "3.1.3"
                "0jhga6ghcbyazlq1gi28pypl6mcnnfrisq0frk9iacv9q70kk8jb"))

(define rust-redox-syscall-0.5.18
  (crate-source "redox_syscall" "0.5.18"
                "0b9n38zsxylql36vybw18if68yc9jczxmbyzdwyhb9sifmag4azd"))

(define rust-redox-users-0.5.2
  (crate-source "redox_users" "0.5.2"
                "1b17q7gf7w8b1vvl53bxna24xl983yn7bd00gfbii74bcg30irm4"))

(define rust-ref-cast-1.0.27
  (crate-source "ref-cast" "1.0.27"
                "1hv5sf0j7b65gz2g57c3wp0fzr5r3807dywf6fap455lwjs0yi3y"))

(define rust-ref-cast-impl-1.0.27
  (crate-source "ref-cast-impl" "1.0.27"
                "0fnzgkvddgl9xs3884x5ypi9rd0dgc1p5vd1k4b74lw49ybdiv4j"))

(define rust-referencing-0.62.0
  (crate-source "referencing" "0.62.0"
                "17h2s0q1w41ajjcf0nb3ar0kpk5c6qy4yx0cwzmms1pi1z2fwn2n"))

(define rust-regex-1.12.3
  (crate-source "regex" "1.12.3"
                "0xp2q0x7ybmpa5zlgaz00p8zswcirj9h8nry3rxxsdwi9fhm81z1"))

(define rust-regex-1.13.2
  (crate-source "regex" "1.13.2"
                "0mq8jm4w2by1xsxwh8s04xqqyamzj4bn0khvm99yf4lccc7ay1wq"))

(define rust-regex-automata-0.4.14
  (crate-source "regex-automata" "0.4.14"
                "13xf7hhn4qmgfh784llcp2kzrvljd13lb2b1ca0mwnf15w9d87bf"))

(define rust-regex-automata-0.4.19
  (crate-source "regex-automata" "0.4.19"
                "0n0i8kyv1lbpvb1i6a5x7mrybaml5q8p680s19m50mzlgpq0xmj1"))

(define rust-regex-lite-0.1.9
  (crate-source "regex-lite" "0.1.9"
                "0wzr31ysmiy9sw48i36raqbm1iyk2xnq0lp4zbs6fzi47p3k9f6a"))

(define rust-regex-syntax-0.8.10
  (crate-source "regex-syntax" "0.8.10"
                "02jx311ka0daxxc7v45ikzhcl3iydjbbb0mdrpc1xgg8v7c7v2fw"))

(define rust-regex-syntax-0.8.12
  (crate-source "regex-syntax" "0.8.12"
                "1xplhpgv7827jixdkhh17y899s8irsh5hwmrrb1y9898d9p080nr"))

(define rust-regress-0.12.0
  (crate-source "regress" "0.12.0"
                "1hfp145aahp4mb6wpq2kfbf017skz4q1yb6hp9fw3hf316rgivij"))

(define rust-reloadable-core-0.1.0
  (crate-source "reloadable-core" "0.1.0"
                "1q6680xwxypna9wi4g29cgxp7898ivvck0ypf80bd249870hmhhx"))

(define rust-reloadable-state-0.1.0
  (crate-source "reloadable-state" "0.1.0"
                "1s2csxr9nsw4x00a0rpqnwwrslrraal08qw9i6wzhl2vsiwfylrq"))

(define rust-reqwest-0.13.2
  (crate-source "reqwest" "0.13.2"
                "00d8xyrbcp0519rr9rhl685ymb6hi3lv0i2bca5lic9s53il6gxb"))

(define rust-reqwest-0.13.5
  (crate-source "reqwest" "0.13.5"
                "0ac0n0g7xaffc6q3dhn9rixr4h1f0h7533l1smrxv1n1bjkwz88n"))

(define rust-reqwest-middleware-0.5.1
  (crate-source "reqwest-middleware" "0.5.1"
                "0vq5jq5w0sbh043ibycvfkm67ixi76g9gmq4rk835d9nll2dm78r"))

(define rust-reqwest-middleware-0.5.2
  (crate-source "reqwest-middleware" "0.5.2"
                "0n1v7kyyb94apv39cvbqiznjzlxffgflsbdd9lklzynghh9kzg07"))

(define rust-reqwest-websocket-0.6.0
  (crate-source "reqwest-websocket" "0.6.0"
                "00mf6aly89grxch4fiqci35yxqqsif4sc163x728asxnqd4vc1bp"))

(define rust-rgb-0.8.53
  (crate-source "rgb" "0.8.53"
                "1i0c55whln68zs6f5qqrkbg1mzai0p3qk1mwkwzdgr9i3dw4pcs7"))

(define rust-ring-0.17.14
  (crate-source "ring" "0.17.14"
                "1dw32gv19ccq4hsx3ribhpdzri1vnrlcfqb2vj41xn4l49n9ws54"))

(define rust-rmcp-3.11.0
  (crate-source "rmcp" "3.11.0"
                "0nyq41iapb3c0f1skicrmy7agg7dnc6fl4v5ji6ncs5b64s1a7rr"))

(define rust-rmcp-macros-3.11.0
  (crate-source "rmcp-macros" "3.11.0"
                "1vrab9dq1n1xrx53vp2s48wp06d2jxysyfqkkchvbwjadzry761m"))

(define rust-roff-1.1.1
  (crate-source "roff" "1.1.1"
                "12c1pibjxdjai80hpalxgqkzn30316x49iry4rdscrcn3mz42g1j"))

(define rust-rubato-5.1.0
  (crate-source "rubato" "5.1.0"
                "0jpgllpvhvadr0j01m3id967mwkw0la82ybzaljx0ck6w0la4kbb"))

(define rust-rustc-demangle-0.1.27
  (crate-source "rustc-demangle" "0.1.27"
                "17f0jl6lgsy8kwxdzxp3s2wmipvlpna03kkc4vkqr1gwv5lqh2xm"))

(define rust-rustc-hash-2.1.1
  (crate-source "rustc-hash" "2.1.1"
                "03gz5lvd9ghcwsal022cgkq67dmimcgdjghfb5yb5d352ga06xrm"))

(define rust-rustc-hash-2.1.3
  (crate-source "rustc-hash" "2.1.3"
                "0bbla578m87qmf3yr55q49l97gxn7z0ha1dwqlnvwwc58ad7y7kb"))

(define rust-rustc-version-0.4.1
  (crate-source "rustc_version" "0.4.1"
                "14lvdsmr5si5qbqzrajgb6vfn69k0sfygrvfvr2mps26xwi3mjyg"))

(define rust-rusticata-macros-4.1.0
  (crate-source "rusticata-macros" "4.1.0"
                "0ch67lljmgl5pfrlb90bl5kkp2x6yby1qaxnpnd0p5g9xjkc9w7s"))

(define rust-rustix-0.38.44
  (crate-source "rustix" "0.38.44"
                "0m61v0h15lf5rrnbjhcb9306bgqrhskrqv7i1n0939dsw8dbrdgx"))

(define rust-rustix-1.1.4
  (crate-source "rustix" "1.1.4"
                "14511f9yjqh0ix07xjrjpllah3325774gfwi9zpq72sip5jlbzmn"))

(define rust-rustls-0.23.46
  (crate-source "rustls" "0.23.46"
                "1pwg7i8drr70374amj96952cils9mpwyijd5rx1mqdp9q3c3pqa8"))

(define rust-rustls-0.23.48
  (crate-source "rustls" "0.23.48"
                "1y63jmf7rrgd8g0hba4k08f64hr33rsrqh23cw2bpi5s2f7xxj46"))

(define rust-rustls-cert-file-reader-0.4.2
  (crate-source "rustls-cert-file-reader" "0.4.2"
                "1zvkb006p1kdqp831fxdshgxl9y31xi152xcn2aszzgxa0m7rd4b"))

(define rust-rustls-cert-read-0.3.0
  (crate-source "rustls-cert-read" "0.3.0"
                "1m8riyrawwy4hfl6zqmr15r2izvsxjckza468xf39qsdmv2yhinx"))

(define rust-rustls-cert-reloadable-resolver-0.7.1
  (crate-source "rustls-cert-reloadable-resolver" "0.7.1"
                "1j60ax41mi9q3gnvz8qf2xf0xxv750sd9bjmzjlyl18z7a5al6zy"))

(define rust-rustls-native-certs-0.8.3
  (crate-source "rustls-native-certs" "0.8.3"
                "0qrajg2n90bcr3bcq6j95gjm7a9lirfkkdmjj32419dyyzan0931"))

(define rust-rustls-native-certs-0.8.4
  (crate-source "rustls-native-certs" "0.8.4"
                "0kgazl8zc1sv63qg179bz96ilzh56lzfa5k92ji7d265f4kibdfs"))

(define rust-rustls-pki-types-1.14.0
  (crate-source "rustls-pki-types" "1.14.0"
                "1p9zsgslvwzzkzhm6bqicffqndr4jpx67992b0vl0pi21a5hy15y"))

(define rust-rustls-pki-types-1.15.1
  (crate-source "rustls-pki-types" "1.15.1"
                "15hakk4pcvr5278cazgw9qf2r7gdg09rg5pivbyd3dbyih12aj9g"))

(define rust-rustls-platform-verifier-0.6.2
  (crate-source "rustls-platform-verifier" "0.6.2"
                "110pqkn3px9115pb6h6a23cq738v29gbp559dfvpmbibqzmzx68x"
                #:snippet '(delete-file-recursively "src/tests")))

(define rust-rustls-platform-verifier-0.7.0
  (crate-source "rustls-platform-verifier" "0.7.0"
                "181v4d0vl53vdh2wq56vghal1zyhdgqvy4xa8r45zwz4di9y5l96"))

(define rust-rustls-platform-verifier-android-0.1.1
  (crate-source "rustls-platform-verifier-android" "0.1.1"
                "13vq6sxsgz9547xm2zbdxiw8x7ad1g8n8ax6xvxsjqszk7q6awgq"
                #:snippet '(delete-file-recursively "maven")))

(define rust-rustls-webpki-0.103.16
  (crate-source "rustls-webpki" "0.103.16"
                "10djm2f00xzi5qlbcfqjhhn2smk2h9aw8b4l74qncz4xsfvb2hs4"))

(define rust-rustversion-1.0.22
  (crate-source "rustversion" "1.0.22"
                "0vfl70jhv72scd9rfqgr2n11m5i9l1acnk684m2w83w0zbqdx75k"))

(define rust-rustversion-1.0.23
  (crate-source "rustversion" "1.0.23"
                "07z2a843fs80fawwflj9jwn49k9b0bd0dhhbvy0ar69vaxd72m6g"))

(define rust-rustyline-19.0.0
  (crate-source "rustyline" "19.0.0"
                "17jl5gmvib5hp1ryii4jlh85mi43j7gki4a1sapzxmf2h6yxdqan"))

(define rust-ryu-1.0.23
  (crate-source "ryu" "1.0.23"
                "0zs70sg00l2fb9jwrf6cbkdyscjs53anrvai2hf7npyyfi5blx4p"))

(define rust-ryu-js-1.0.3
  (crate-source "ryu-js" "1.0.3"
                "0577bd88wcfig4hb7g47kydrkicsxspjglb1kb5ydlm9fnw5dl04"))

(define rust-safe-transmute-0.11.3
  (crate-source "safe-transmute" "0.11.3"
                "0zdb839pfgxgfi7bzwqnkalld52byi7cnfmsk849707sz1pq4i1r"))

(define rust-safemlx-0.1.3
  (crate-source "safemlx" "0.1.3"
                "13wrc5a0vklknh31hg5s4933d6r4z9k4dzj2d1ysmzklycv6h4ms"))

(define rust-safemlx-internal-macros-0.1.1
  (crate-source "safemlx-internal-macros" "0.1.1"
                "1ggdv0ski0pxj7lr4g5j76c9j6gypflr2zfvn31mnmlvdb6xasb1"))

(define rust-safemlx-lm-0.4.1
  (crate-source "safemlx-lm" "0.4.1"
                "1nylf4k1halzf53ynd0ym2rbgmdg3v455sg75aahf5wvg2qis0hh"))

(define rust-safemlx-lm-utils-0.1.4
  (crate-source "safemlx-lm-utils" "0.1.4"
                "19cjsgjxwxy0pavlhl1k61pm4h42c3kx8jh7444m6wv6lxxm9xhs"))

(define rust-safemlx-macros-0.1.1
  (crate-source "safemlx-macros" "0.1.1"
                "0mz20nsbs6h0npxmgbg6wk2gq0z2fsvf8xamh02kwy12kpsf9skd"))

(define rust-safemlx-sys-0.1.3
  (crate-source "safemlx-sys" "0.1.3"
                "0v6dixpw1vqhm2qhlpdx9y5kfmd5w91qczvmfzrhyp7f2m6gsh2j"
                #:snippet '(delete-file-recursively "src/mlx-c")))

(define rust-safetensors-0.8.0
  (crate-source "safetensors" "0.8.0"
                "0ipqsw5i8v2pxqn54d4hhc62r2rfxm2i6d3lqg1s29yb56w7kc3r"))

(define rust-same-file-1.0.6
  (crate-source "same-file" "1.0.6"
                "00h5j1w87dmhnvbv9l8bic3y7xxsnjmssvifw2ayvgx9mb1ivz4k"))

(define rust-schannel-0.1.29
  (crate-source "schannel" "0.1.29"
                "0ffrzz5vf2s3gnzvphgb5gg8fqifvryl07qcf7q3x1scj3jbghci"))

(define rust-schemars-0.9.0
  (crate-source "schemars" "0.9.0"
                "0pqncln5hqbzbl2r3yayyr4a82jjf93h2cfxrn0xamvx77wr3lac"))

(define rust-schemars-1.2.3
  (crate-source "schemars" "1.2.3"
                "0vnzz8smh3ixzy297898mwzfx0r5aadz2vxsbafwlxsaywk8hl5b"))

(define rust-schemars-derive-1.2.3
  (crate-source "schemars_derive" "1.2.3"
                "0sgwpzi91y6ibw7ns4wpqzgm9ddnmi7q8ia62am62zgsjhhakhz1"))

(define rust-scoped-tls-1.0.1
  (crate-source "scoped-tls" "1.0.1"
                "15524h04mafihcvfpgxd8f4bgc3k95aclz8grjkg9a0rxcvn9kz1"))

(define rust-scopeguard-1.2.0
  (crate-source "scopeguard" "1.2.0"
                "0jcz9sd47zlsgcnm1hdw0664krxwb5gczlif4qngj2aif8vky54l"))

(define rust-scroll-0.12.0
  (crate-source "scroll" "0.12.0"
                "19mix9vm4k23jkknpgbi0ylmhpf2hnlpzzrfj9wqcj88lj55kf3a"))

(define rust-scroll-derive-0.12.1
  (crate-source "scroll_derive" "0.12.1"
                "0gb89b1yr8a6jwp4rcm00xqry6ajvmfywsm7bf5f42a686yfm0qp"))

(define rust-sec1-0.8.1
  (crate-source "sec1" "0.8.1"
                "0k8fm3c0j2hb9bs5mgnksk9g75ny65w50bhjyzjkq80r5xy46vfm"))

(define rust-security-framework-2.11.1
  (crate-source "security-framework" "2.11.1"
                "00ldclwx78dm61v7wkach9lcx76awlrv0fdgjdwch4dmy12j4yw9"))

(define rust-security-framework-3.7.0
  (crate-source "security-framework" "3.7.0"
                "07fd0j29j8yczb3hd430vwz784lx9knb5xwbvqna1nbkbivvrx5p"))

(define rust-security-framework-sys-2.17.0
  (crate-source "security-framework-sys" "2.17.0"
                "1qr0w0y9iwvmv3hwg653q1igngnc5b74xcf0679cbv23z0fnkqkc"))

(define rust-seize-0.5.1
  (crate-source "seize" "0.5.1"
                "0885zlin3ma34hhqs7q3lchymi4niyl110x7dvvzb8nkvy3gnmav"))

(define rust-semver-1.0.27
  (crate-source "semver" "1.0.27"
                "1qmi3akfrnqc2hfkdgcxhld5bv961wbk8my3ascv5068mc5fnryp"))

(define rust-semver-1.0.28
  (crate-source "semver" "1.0.28"
                "1kaimrpy876bcgi8bfj0qqfxk77zm9iz2zhn1hp9hj685z854y4a"))

(define rust-send-wrapper-0.6.0
  (crate-source "send_wrapper" "0.6.0"
                "0wrxzsh9fzgkkkms621ydnz8mj30ilyq299a8cf65jn1y72hw2yd"))

(define rust-seq-macro-0.3.6
  (crate-source "seq-macro" "0.3.6"
                "1k4sshn0x2i6a9g97sy5jl7ghlqgmmh3n76aj3rrjwxy1x0i3iqv"))

(define rust-serde-1.0.228
  (crate-source "serde" "1.0.228"
                "17mf4hhjxv5m90g42wmlbc61hdhlm6j9hwfkpcnd72rpgzm993ls"))

(define rust-serde-1.0.230
  (crate-source "serde" "1.0.230"
                "1agphjlp1ay4cakcyjnniwpyc3kn3k980d3p1k771rqyc2sahdw4"))

(define rust-serde-bytes-0.11.19
  (crate-source "serde_bytes" "0.11.19"
                "1a1y1v0r9akqyvprxnmpgc0i8wybqqpvgi01mi8qxn3rkrq41m55"))

(define rust-serde-core-1.0.228
  (crate-source "serde_core" "1.0.228"
                "1bb7id2xwx8izq50098s5j2sqrrvk31jbbrjqygyan6ask3qbls1"))

(define rust-serde-core-1.0.230
  (crate-source "serde_core" "1.0.230"
                "0a4xgplrx7pi5c4bhr68cgkfw90n9xg6jscnv78kin5hv7sbil8h"))

(define rust-serde-derive-1.0.228
  (crate-source "serde_derive" "1.0.228"
                "0y8xm7fvmr2kjcd029g9fijpndh8csv5m20g4bd76w8qschg4h6m"))

(define rust-serde-derive-1.0.230
  (crate-source "serde_derive" "1.0.230"
                "0pmqrwi79ni485v1cm8pai5qyvg9kcydapahy2qij7rx9akprbmh"))

(define rust-serde-derive-internals-0.30.0
  (crate-source "serde_derive_internals" "0.30.0"
                "1gd9n45na7n79nr54ghfl79rygkbzw2ybk3wyr6nlp83rry16lpq"))

(define rust-serde-json-1.0.149
  (crate-source "serde_json" "1.0.149"
                "11jdx4vilzrjjd1dpgy67x5lgzr0laplz30dhv75lnf5ffa07z43"))

(define rust-serde-json-1.0.150
  (crate-source "serde_json" "1.0.150"
                "1ffgfhy9kndjnrz8lmy95pr758p2zk8dxv6yi99x0vkkni24w0g8"))

(define rust-serde-json-1.0.157
  (crate-source "serde_json" "1.0.157"
                "1k5rgrb1glikgq6gqn0lb9zgmj6v6gc1wp5px74xyn2bhpbhgg6y"))

(define rust-serde-json-canonicalizer-0.4.1
  (crate-source "serde_json_canonicalizer" "0.4.1"
                "0846d5gjr14im9dp0qvwb7hvx41sx5gkp27yzn1zgsf7z1jbpxw7"))

(define rust-serde-path-to-error-0.1.20
  (crate-source "serde_path_to_error" "0.1.20"
                "0mxls44p2ycmnxh03zpnlxxygq42w61ws7ir7r0ba6rp5s1gza8h"))

(define rust-serde-plain-1.0.2
  (crate-source "serde_plain" "1.0.2"
                "0l4d4nbw00pz6n43icrc605bhgynfmlyq39sn8i10qasnrnzrqcw"))

(define rust-serde-repr-0.1.20
  (crate-source "serde_repr" "0.1.20"
                "1755gss3f6lwvv23pk7fhnjdkjw7609rcgjlr8vjg6791blf6php"))

(define rust-serde-repr-0.1.21
  (crate-source "serde_repr" "0.1.21"
                "01l987ghc17h1y9cf9xbzmcs77575mbrjf4ca2h70g15vqlicfwd"))

(define rust-serde-spanned-1.1.1
  (crate-source "serde_spanned" "1.1.1"
                "09jzk7i6wihn3d8i3wi4j4n98ghi93c3b8m8k64nxq0ijn3vaqk6"))

(define rust-serde-urlencoded-0.7.1
  (crate-source "serde_urlencoded" "0.7.1"
                "1zgklbdaysj3230xivihs30qi5vkhigg323a9m62k8jwf4a1qjfk"))

(define rust-serde-with-3.23.0
  (crate-source "serde_with" "3.23.0"
                "194fhqkss4p0249s7lzrnk56kslbk342l6kd9qdcmn0cijxpflck"))

(define rust-serde-with-3.24.0
  (crate-source "serde_with" "3.24.0"
                "0vr90v2hwls5zr3hksz6anjsl0aq5lgbds5fb7qzh3kq7hcxr6nz"))

(define rust-serde-with-macros-3.23.0
  (crate-source "serde_with_macros" "3.23.0"
                "1p5w5nh1b5k8hmjnizh2n6bkrnqhd49idlkggmssvc1w3ah7lq0x"))

(define rust-serde-yaml-0.9.34+deprecated
  (crate-source "serde_yaml" "0.9.34+deprecated"
                "0isba1fjyg3l6rxk156k600ilzr8fp7crv82rhal0rxz5qd1m2va"))

(define rust-serdect-0.4.3
  (crate-source "serdect" "0.4.3"
                "0ghby2vq4k21xlpy3v8897rym4pvvwil5cxw0qjg3z6jrvnqzkv6"))

(define rust-serial-test-4.0.1
  (crate-source "serial_test" "4.0.1"
                "04dzsc5pfln7gkn8vxs56yd6pbs9yklzj97q157873ddfgcmxpx6"))

(define rust-serial-test-derive-4.0.1
  (crate-source "serial_test_derive" "4.0.1"
                "1blq7k83mzp1vz7gwga9vjjxizs20mq87wyv2s2dskfsczkl88d2"))

(define rust-sha1-0.10.7
  (crate-source "sha1" "0.10.7"
                "1f632d529qzz95yrprr632w1fxqkrv6b6jksjc11vnzl049lay59"))

(define rust-sha1-0.11.0
  (crate-source "sha1" "0.11.0"
                "05025pf8d8zr2qq5xyh5m3wqls1fn7813gz1mfs7551mk724rk5a"))

(define rust-sha1-smol-1.0.1
  (crate-source "sha1_smol" "1.0.1"
                "0pbh2xjfnzgblws3hims0ib5bphv7r5rfdpizyh51vnzvnribymv"))

(define rust-sha2-0.10.9
  (crate-source "sha2" "0.10.9"
                "10xjj843v31ghsksd9sl9y12qfc48157j1xpb8v1ml39jy0psl57"))

(define rust-sha2-0.11.0
  (crate-source "sha2" "0.11.0"
                "1x15x22c5yf54ac0np5bfqnq5x0hdw4wqzpi48zwn94ma0bsfss4"
                #:snippet '(delete-file-recursively "tests")))

(define rust-sha2-0.11.1
  (crate-source "sha2" "0.11.1"
                "06ddr559jvwx17d7847l6i1g4hrlwy39j0yimjwwfskxxfdhdms7"))

(define rust-sharded-slab-0.1.7
  (crate-source "sharded-slab" "0.1.7"
                "1xipjr4nqsgw34k7a2cgj9zaasl2ds6jwn89886kww93d32a637l"))

(define rust-shell-words-1.1.1
  (crate-source "shell-words" "1.1.1"
                "0xzd5p53xl0ndnk63r0by52rhdrh6pd37szfxszkg73zb6ffcvyw"))

(define rust-shellexpand-3.1.2
  (crate-source "shellexpand" "3.1.2"
                "1n3y55yvh2s8cqmqb6bnz4wrlhchjd489fn1dpcc9rhnbsmlz0ij"))

(define rust-shlex-1.3.0
  (crate-source "shlex" "1.3.0"
                "0r1y6bv26c1scpxvhg2cabimrmwgbp4p3wy6syj9n0c4s3q2znhg"))

(define rust-shlex-2.0.1
  (crate-source "shlex" "2.0.1"
                "1fjsll1cd7d2bcpdij9kd6w62rpbc7qqzvydvs021vsmr1cxvypq"))

(define rust-signal-hook-0.3.18
  (crate-source "signal-hook" "0.3.18"
                "1qnnbq4g2vixfmlv28i1whkr0hikrf1bsc4xjy2aasj2yina30fq"))

(define rust-signal-hook-mio-0.2.5
  (crate-source "signal-hook-mio" "0.2.5"
                "1k20rr76ngvmzr6kskkl7dv8iyb84cbydpjbjk3mpcj0lykijnmp"))

(define rust-signal-hook-registry-1.4.8
  (crate-source "signal-hook-registry" "1.4.8"
                "06vc7pmnki6lmxar3z31gkyg9cw7py5x9g7px70gy2hil75nkny4"))

(define rust-signature-3.0.0
  (crate-source "signature" "3.0.0"
                "1x9pfp51h2a0xs4x768q5r0y9yazv5naf216mjw9q17hpbf6gm98"))

(define rust-sigstore-bundle-0.16.0
  (crate-source "sigstore-bundle" "0.16.0"
                "0mrqmik5w5zxdrcj8kbb1xvdw0ysfdka0kqvphkwlqv6v4jr30cq"))

(define rust-sigstore-crypto-0.16.0
  (crate-source "sigstore-crypto" "0.16.0"
                "1ngx6nr62zi9cxz11irfw0zpl0bcym0p2g7pvcvfjk9qzsin8q8w"))

(define rust-sigstore-merkle-0.16.0
  (crate-source "sigstore-merkle" "0.16.0"
                "1q96ay92q1fqq3qma8ghb8mqkfjafa5q90s25a3c3pnqpviir0lh"))

(define rust-sigstore-rekor-0.16.0
  (crate-source "sigstore-rekor" "0.16.0"
                "07qfy8f966zm9c94fgf9bslv0khl6f3a9hpm1c9nrr02xn78gg4s"))

(define rust-sigstore-trust-root-0.16.0
  (crate-source "sigstore-trust-root" "0.16.0"
                "1qjmkiskyx9pk3k0wi8j8mcw70nmwfy0aqlyzsv69dvv147f04b1"))

(define rust-sigstore-tsa-0.16.0
  (crate-source "sigstore-tsa" "0.16.0"
                "12s47z9khl3g24f8mmp29kdqkn8pyyk53d4swajwb15hb9hikqrl"))

(define rust-sigstore-tuf-0.16.0
  (crate-source "sigstore-tuf" "0.16.0"
                "00838v6lsx9cmh2rmmm7zb4n5ya2sqrrvwl53qz8gczway11my0f"))

(define rust-sigstore-types-0.16.0
  (crate-source "sigstore-types" "0.16.0"
                "1sg3n17nhmjzfsqpn5arxdraw304g2phwm5qsfsm9xnagflfkw5l"))

(define rust-sigstore-verify-0.16.0
  (crate-source "sigstore-verify" "0.16.0"
                "1cl8ys4dmrf15d9aavrbza28mag0y9jd9wvakq3xp79yn2nqx9yf"))

(define rust-simd-adler32-0.3.10
  (crate-source "simd-adler32" "0.3.10"
                "1sny4y2qa5mwyxx5x59ln2p02vsdh92004njlslnx98imjc9489s"))

(define rust-simd-adler32-0.3.8
  (crate-source "simd-adler32" "0.3.8"
                "18lx2gdgislabbvlgw5q3j5ssrr77v8kmkrxaanp3liimp2sc873"))

(define rust-simd-cesu8-1.2.0
  (crate-source "simd_cesu8" "1.2.0"
                "0865mv3nmd35f1dccjcfj7dncjmmvvdij3j61z4131mz38jiw0qi"))

(define rust-simdutf8-0.1.5
  (crate-source "simdutf8" "0.1.5"
                "0vmpf7xaa0dnaikib5jlx6y4dxd3hxqz6l830qb079g7wcsgxag3"))

(define rust-similar-2.7.0
  (crate-source "similar" "2.7.0"
                "1aidids7ymfr96s70232s6962v5g9l4zwhkvcjp4c5hlb6b5vfxv"))

(define rust-simple-dns-0.12.0
  (crate-source "simple-dns" "0.12.0"
                "06icn8yii7x65lvrmlgz5k98v5hyp2pd7ysbfw0q3m58m57qhvrb"))

(define rust-simple-dns-0.13.1
  (crate-source "simple-dns" "0.13.1"
                "1xwzqqhxsh31c8w0qsi42jin7yv5v8519j6jk3xkigkbvxw2psla"))

(define rust-siphasher-1.0.3
  (crate-source "siphasher" "1.0.3"
                "0jg6l9xyzca5vy4h6gf8r6p4kk84g98fk95pzig1kq6cr4z8grcf"))

(define rust-slab-0.4.12
  (crate-source "slab" "0.4.12"
                "1xcwik6s6zbd3lf51kkrcicdq2j4c1fw0yjdai2apy9467i0sy8c"))

(define rust-small-btree-0.1.0
  (crate-source "small_btree" "0.1.0"
                "0yh57axkwm6gw502nwmbwr9lhwsrq1lcl228f5j3i9rbz4nhv9hb"))

(define rust-smallvec-1.15.1
  (crate-source "smallvec" "1.15.1"
                "00xxdxxpgyq5vjnpljvkmy99xij5rxgh913ii1v16kzynnivgcb7"))

(define rust-smallvec-1.16.1
  (crate-source "smallvec" "1.16.1"
                "14gqvsqdli51r1bii3hfqv5vx1b9r0gic4br0x9fsixmy5b70ims"))

(define rust-smawk-0.3.3
  (crate-source "smawk" "0.3.3"
                "006id1vx7vv7vdnmj0ss5dla34ggymlavv9b5wb4vfws947zpqp8"))

(define rust-smithy-transport-reqwest-0.1.0
  (crate-source "smithy-transport-reqwest" "0.1.0"
                "1qd7in1mbdd98srm2dfj3cghw05gv64224ksyy2c629sw1dwhvan"))

(define rust-snap-1.1.2
  (crate-source "snap" "1.1.2"
                "11m8163q5mgvhmpbnc7qpcvziy1mrsm4vr4gfbwhar1x2pk0b68r"))

(define rust-socket2-0.6.3
  (crate-source "socket2" "0.6.3"
                "0gkjjcyn69hqhhlh5kl8byk5m0d7hyrp2aqwzbs3d33q208nwxis"))

(define rust-socket2-0.6.5
  (crate-source "socket2" "0.6.5"
                "1m7diygswpvlpvrxd6ap169nxgax014jr8220nqlr3bzyb3y5lf3"))

(define rust-sorted-index-buffer-0.2.1
  (crate-source "sorted-index-buffer" "0.2.1"
                "01pdnnrgvgd1mqdlw7ap660n4ppjp00h8iam7a935ij3irccq1pa"))

(define rust-spez-0.1.2
  (crate-source "spez" "0.1.2"
                "1s4619r9p3z6avb1hxhbg548kgj6sa6xxgbbp3p8h9ya9l7rczn8"))

(define rust-spin-0.10.0
  (crate-source "spin" "0.10.0"
                "14g5sdsjf4wk2ys5dq8ivkq4rz57gphab2gcdzar5hnrk35lrznm"))

(define rust-spin-0.10.1
  (crate-source "spin" "0.10.1"
                "1lvxq2sdaissp7dzij94fsbrkxl9mmh2bcw0hr1vr38kncf22fh2"))

(define rust-spin-0.9.9
  (crate-source "spin" "0.9.9"
                "03psal0vh1xdxp7agphw09p7kf50v3bj1zshijq1s5bkdd7jcqrp"))

(define rust-spki-0.7.3
  (crate-source "spki" "0.7.3"
                "17fj8k5fmx4w9mp27l970clrh5qa7r5sjdvbsln987xhb34dc7nr"))

(define rust-spki-0.8.0
  (crate-source "spki" "0.8.0"
                "0vrgaa58kjkr13ydccqqpdxm3vxi53vk4xr0hjafwy4cfflgr7hx"))

(define rust-spm-precompiled-0.1.4
  (crate-source "spm_precompiled" "0.1.4"
                "09pkdk2abr8xf4pb9kq3rk80dgziq6vzfk7aywv3diik82f6jlaq"))

(define rust-sqlx-0.9.1
  (crate-source "sqlx" "0.9.1"
                "1p8ki2xzpm1j5nr5v0a5kvaxp2nv5rxshh85pafvjpzyppgxvcgd"))

(define rust-sqlx-core-0.9.1
  (crate-source "sqlx-core" "0.9.1"
                "0wk0x9c4i53l9ymk69il0ixn2yp3i9gj18nycwjhdzssrj3rg3y0"))

(define rust-sqlx-macros-0.9.1
  (crate-source "sqlx-macros" "0.9.1"
                "0ivwlkmyw12gmq0kl9qwwzmmlbsp0wfy5vl4wqg07mkz3s5caqmz"))

(define rust-sqlx-macros-core-0.9.1
  (crate-source "sqlx-macros-core" "0.9.1"
                "1j4jlyza9ja0zf9b83gplx0zajy5q2sr439yiam89b09sv4pbzy1"))

(define rust-sqlx-mysql-0.9.1
  (crate-source "sqlx-mysql" "0.9.1"
                "0qd7sryjbj1y2pffkncf2r0zrll7mwynyhzvknjs647bjqxvkvhr"))

(define rust-sqlx-postgres-0.9.1
  (crate-source "sqlx-postgres" "0.9.1"
                "0r13xqfim1gzp0nrzv2l8qh79lnxxqrypj7gxr0fc7safqpy1sdh"))

(define rust-sqlx-sqlite-0.9.1
  (crate-source "sqlx-sqlite" "0.9.1"
                "0bk74vgcbym8zjcpnafp34883vlwyyw2sikd0js1vjyx6j5bgdl8"))

(define rust-sse-stream-0.2.6
  (crate-source "sse-stream" "0.2.6"
                "1d6gbn1pydbd3j3bk87vkgfwf0hidr0l0vjkfk2dpldby2pwfnn2"))

(define rust-stable-deref-trait-1.2.1
  (crate-source "stable_deref_trait" "1.2.1"
                "15h5h73ppqyhdhx6ywxfj88azmrpml9gl6zp3pwy2malqa6vxqkc"))

(define rust-static-assertions-1.1.0
  (crate-source "static_assertions" "1.1.0"
                "0gsl6xmw10gvn3zs1rv99laj5ig7ylffnh71f9l34js4nr4r7sx2"))

(define rust-statrs-0.18.0
  (crate-source "statrs" "0.18.0"
                "0pikgp74gg9a3jp2hhh5z6wdfjn96gdkahw7n1kff4k5ik1ffgra"))

(define rust-std-prelude-0.2.12
  (crate-source "std_prelude" "0.2.12"
                "1ghcwnhnqn3rphyhlknmxpj5clzqva46z1vh25k5bpzzan2ff1w2"))

(define rust-str-stack-0.1.0
  (crate-source "str_stack" "0.1.0"
                "1sxl8xd8kiaffsryqpfwcb02lnd3djfin7gf38ag5980908vd4ch"))

(define rust-streaming-iterator-0.1.9
  (crate-source "streaming-iterator" "0.1.9"
                "0845zdv8qb7zwqzglpqc0830i43xh3fb6vqms155wz85qfvk28ib"))

(define rust-stringprep-0.1.5
  (crate-source "stringprep" "0.1.5"
                "1cb3jis4h2b767csk272zw92lc6jzfzvh8d6m1cd86yqjb9z6kbv"))

(define rust-strsim-0.11.1
  (crate-source "strsim" "0.11.1"
                "0kzvqlw8hxqb7y598w1s0hxlnmi84sg5vsipp3yg5na5d1rvba3x"))

(define rust-strum-0.27.2
  (crate-source "strum" "0.27.2"
                "1ksb9jssw4bg9kmv9nlgp2jqa4vnsa3y4q9zkppvl952q7vdc8xg"))

(define rust-strum-0.28.0
  (crate-source "strum" "0.28.0"
                "1ggr0if083c1mz9w33hkdjsp0iqk2fz9n49bvb73knwihydxwa4n"))

(define rust-strum-macros-0.27.2
  (crate-source "strum_macros" "0.27.2"
                "19xwikxma0yi70fxkcy1yxcv0ica8gf3jnh5gj936jza8lwcx5bn"))

(define rust-strum-macros-0.28.0
  (crate-source "strum_macros" "0.28.0"
                "0r7n6v5b3x85m52isyc8wq78irmr22g0hmj1xn3pbq8f4yhfx1db"))

(define rust-subtle-2.6.1
  (crate-source "subtle" "2.6.1"
                "14ijxaymghbl1p0wql9cib5zlwiina7kall6w7g89csprkgbvhhk"))

(define rust-symbolic-common-12.17.3
  (crate-source "symbolic-common" "12.17.3"
                "1mb8krigcn1zdyw93ncaq3w36pbx93387fjin5sfxixm3rn0ijjj"))

(define rust-symbolic-demangle-12.17.3
  (crate-source "symbolic-demangle" "12.17.3"
                "032wzw4a3d0jbf7wq9nrs1lyx8wj4hhp9q625jpkm0k2iai13ads"))

(define rust-symlink-0.1.0
  (crate-source "symlink" "0.1.0"
                "02h1i0b81mxb4vns4xrvrfibpcvs7jqqav8p3yilwik8cv73r5x7"))

(define rust-symphonia-0.6.1
  (crate-source "symphonia" "0.6.1"
                "0914y0kjfzdrp2xlasqayfaysmd1gjxrxvmmrbhd95mnjrmfzvd7"))

(define rust-symphonia-bundle-mp3-0.6.1
  (crate-source "symphonia-bundle-mp3" "0.6.1"
                "1paa9fvhl17j1crqqax707lqsxbv1i11pc5kvxvzdgqnhzy5zslq"))

(define rust-symphonia-codec-aac-0.6.1
  (crate-source "symphonia-codec-aac" "0.6.1"
                "0p7llp2dffjw7cklz09fdm2r537lc873fcw3r72a6d1dalwqxgzm"))

(define rust-symphonia-codec-adpcm-0.6.1
  (crate-source "symphonia-codec-adpcm" "0.6.1"
                "0k578828bb4c1fwbizbpa066b02klxixv0n0x7yn54y5n3n34na4"))

(define rust-symphonia-codec-alac-0.6.1
  (crate-source "symphonia-codec-alac" "0.6.1"
                "1n42lhrg8q5j2wacmiq3dgrhw4621jf9b5y4s0r2kxiwdzwph2lj"))

(define rust-symphonia-codec-pcm-0.6.1
  (crate-source "symphonia-codec-pcm" "0.6.1"
                "1skf9dn9q3l4qrfa4p3qnz0301az35qladyx5xa47gmchrbafjz0"))

(define rust-symphonia-codec-vorbis-0.6.1
  (crate-source "symphonia-codec-vorbis" "0.6.1"
                "11p9qhd37fnb3y4gvnyriagn5yagh2184lrwd363fqbrrx7hpnbk"))

(define rust-symphonia-common-0.6.1
  (crate-source "symphonia-common" "0.6.1"
                "1i6p2amsvia21c99np8ysiqpplph9jf2akk193fqr6zc3363zk1a"))

(define rust-symphonia-core-0.6.1
  (crate-source "symphonia-core" "0.6.1"
                "1q7n6yj9c46ca99fz0cn63jhbv4kw3bq9mn3s184g7ar9n315i01"))

(define rust-symphonia-format-isomp4-0.6.1
  (crate-source "symphonia-format-isomp4" "0.6.1"
                "1hsdzj4wds0bhzl785404wc3yz16wi8vq7dz5bh383c7w5q1ls0f"))

(define rust-symphonia-format-mkv-0.6.1
  (crate-source "symphonia-format-mkv" "0.6.1"
                "03inarm343v7f8f7b3l6khdv1aqhbvcwpx5kjic6cr48ap0ca5fh"))

(define rust-symphonia-format-riff-0.6.1
  (crate-source "symphonia-format-riff" "0.6.1"
                "1gnsnz4xyfbj5w6536vk0jni8y8w0yv09jfpdigim31s10lhkxqz"))

(define rust-symphonia-metadata-0.6.1
  (crate-source "symphonia-metadata" "0.6.1"
                "1il75jg671df0sl613g4sx64x9g5ss7pdh6vgkpvsxsxf2bklwc3"))

(define rust-syn-2.0.117
  (crate-source "syn" "2.0.117"
                "16cv7c0wbn8amxc54n4w15kxlx5ypdmla8s0gxr2l7bv7s0bhrg6"))

(define rust-syn-2.0.119
  (crate-source "syn" "2.0.119"
                "15vjy620l91a3q4n4f4gzhnflmdr6pnm38v2m6cpk86i8av32a47"))

(define rust-syn-3.0.10
  (crate-source "syn" "3.0.10"
                "0ygaz8ccgap0vb0faifk1xv1p2sayg490r038fab1c57lfzcrsaa"))

(define rust-sync-wrapper-1.0.2
  (crate-source "sync_wrapper" "1.0.2"
                "0qvjyasd6w18mjg5xlaq5jgy84jsjfsvmnn12c13gypxbv75dwhb"))

(define rust-synstructure-0.13.2
  (crate-source "synstructure" "0.13.2"
                "1lh9lx3r3jb18f8sbj29am5hm9jymvbwh6jb1izsnnxgvgrp12kj"))

(define rust-synstructure-0.14.0
  (crate-source "synstructure" "0.14.0"
                "00kzyz38xqvs7x1dn6rp64y0ckly4m7ywf3qk3qkgqfzs3nh85wh"))

(define rust-syntect-5.3.0
  (crate-source "syntect" "5.3.0"
                "09f9j0hlsz5zmc0fkjdp64sjnyzcvp86pvxfk51p19cmbp04asv5"))

(define rust-sys-info-0.9.1
  (crate-source "sys-info" "0.9.1"
                "0b759814ng0cj5a1iiqqjgrzfg9vqlpkbp6z3l76mycbp850sfhb"))

(define rust-sysctl-0.6.0
  (crate-source "sysctl" "0.6.0"
                "1z0x1lim5929fs60wjxnvd31z59d120p1v16d0mwcdxjxcnql681"))

(define rust-sysinfo-0.38.4
  (crate-source "sysinfo" "0.38.4"
                "0bx5wjp16cyckr9c0fxzrfcx54g4aa15f1k47kmqsl7yicpnmawj"))

(define rust-sysinfo-0.39.6
  (crate-source "sysinfo" "0.39.6"
                "1rk12gjbharifw5m80ag4fyi4by2y7m5vlp69wfbf5c98kwis1yj"))

(define rust-system-configuration-0.7.0
  (crate-source "system-configuration" "0.7.0"
                "12rwilylzc625qnxl30h5kf8wj5ka61zjrwpmb034cd0mc6ksgx1"))

(define rust-system-configuration-0.8.0
  (crate-source "system-configuration" "0.8.0"
                "1yi80d63xr58482cyv9sm1x4cr8hfa2sj3va18q1gr59ggmkc4sh"))

(define rust-system-configuration-sys-0.6.0
  (crate-source "system-configuration-sys" "0.6.0"
                "1i5sqrmgy58l4704hibjbl36hclddglh73fb3wx95jnmrq81n7cf"))

(define rust-tag-ptr-0.1.0
  (crate-source "tag_ptr" "0.1.0"
                "01as186ihn8vflny0lx4yzz700x6lgsv17j66cw85dvp8jrp7sf0"))

(define rust-tap-1.0.1
  (crate-source "tap" "1.0.1"
                "0sc3gl4nldqpvyhqi3bbd0l9k7fngrcl4zs47n314nqqk4bpx4sm"))

(define rust-tar-0.4.46
  (crate-source "tar" "0.4.46"
                "0h68bc0y1nma3h2ypj28vxc84msjydlrj8rviqwphg00lvcj2qiz"))

(define rust-target-lexicon-0.13.5
  (crate-source "target-lexicon" "0.13.5"
                "1jm6lmf9hsn7ri2d6v9gg6fy24lylhskh6pbxh71f82wdxd97dmd"))

(define rust-tempfile-3.27.0
  (crate-source "tempfile" "3.27.0"
                "1gblhnyfjsbg9wjg194n89wrzah7jy3yzgnyzhp56f3v9jd7wj9j"))

(define rust-terminal-colorsaurus-1.0.3
  (crate-source "terminal-colorsaurus" "1.0.3"
                "141yf3ijccd014266ff0xw9abyfvjn53qmwc550a0za6ci9vniks"))

(define rust-terminal-trx-0.2.6
  (crate-source "terminal-trx" "0.2.6"
                "1v9qdw86q65db0v5l7pdaklccifbgb4aw7s88msyaxx1m3cjfgrv"))

(define rust-termtree-0.5.1
  (crate-source "termtree" "0.5.1"
                "10s610ax6nb70yi7xfmwcb6d3wi9sj5isd0m63gy2pizr2zgwl4g"))

(define rust-test-case-3.4.1
  (crate-source "test-case" "3.4.1"
                "1gpxgk5qn4qdn3kdvxl2q5937r29sa4r182rglyifdr0imh80vmf"))

(define rust-test-case-core-3.4.1
  (crate-source "test-case-core" "3.4.1"
                "1nvj1vca85b87i76idas5qpj2a141xbbbjydp0kij00rb3vf3f19"))

(define rust-test-case-macros-3.4.1
  (crate-source "test-case-macros" "3.4.1"
                "14qnfxvf2pfk1xfd30myrz9l0aa0vx3cba4hfa5mkwadl5jn2bc0"))

(define rust-textwrap-0.16.2
  (crate-source "textwrap" "0.16.2"
                "0mrhd8q0dnh5hwbwhiv89c6i41yzmhw4clwa592rrp24b9hlfdf1"))

(define rust-thin-vec-0.2.21
  (crate-source "thin-vec" "0.2.21"
                "0gm6kc1z58h5gaw2ad5pbvkpbm6gprkf4dwx757lmjrqhyxbk96n"))

(define rust-thiserror-1.0.69
  (crate-source "thiserror" "1.0.69"
                "0lizjay08agcr5hs9yfzzj6axs53a2rgx070a1dsi3jpkcrzbamn"))

(define rust-thiserror-2.0.18
  (crate-source "thiserror" "2.0.18"
                "1i7vcmw9900bvsmay7mww04ahahab7wmr8s925xc083rpjybb222"))

(define rust-thiserror-2.0.21
  (crate-source "thiserror" "2.0.21"
                "17hq1lh5dyr3bkc7zzjrbrp4qgkvhc48kgq1n5fdxkindaw2rr89"))

(define rust-thiserror-impl-1.0.69
  (crate-source "thiserror-impl" "1.0.69"
                "1h84fmn2nai41cxbhk6pqf46bxqq1b344v8yz089w1chzi76rvjg"))

(define rust-thiserror-impl-2.0.18
  (crate-source "thiserror-impl" "2.0.18"
                "1mf1vrbbimj1g6dvhdgzjmn6q09yflz2b92zs1j9n3k7cxzyxi7b"))

(define rust-thiserror-impl-2.0.21
  (crate-source "thiserror-impl" "2.0.21"
                "0945n8agp7kg6n6b35yyjb4g5xv2q22vrw15h6jj1nw76a99flgy"))

(define rust-thousands-0.2.0
  (crate-source "thousands" "0.2.0"
                "0848gnkn7ah51lrx15z9zmn701ipn6gc4xbk4kfdlfahkypkpxiv"))

(define rust-thread-local-1.1.10
  (crate-source "thread_local" "1.1.10"
                "0w20g2pfdcp8pz3gds0bzksv6mxk802szca8qlr3701jdm69rn8s"))

(define rust-thread-local-1.1.9
  (crate-source "thread_local" "1.1.9"
                "1191jvl8d63agnq06pcnarivf63qzgpws5xa33hgc92gjjj4c0pn"))

(define rust-tiff-0.11.3
  (crate-source "tiff" "0.11.3"
                "0lmw68ic77sixk17r4rl2vsv00rqhja3yj2h9p5bcd9x6krylgxn"))

(define rust-tiff-0.9.1
  (crate-source "tiff" "0.9.1"
                "0ghyxlz566dzc3scvgmzys11dhq2ri77kb8sznjakijlxby104xs"))

(define rust-tiktoken-rs-0.12.1
  (crate-source "tiktoken-rs" "0.12.1"
                "1yjcb26cz9683h2cyrfvrc4jkzfzxxdz7p9nfc1i7zhcchjggvra"))

(define rust-time-0.3.47
  (crate-source "time" "0.3.47"
                "0b7g9ly2iabrlgizliz6v5x23yq5d6bpp0mqz6407z1s526d8fvl"))

(define rust-time-0.3.55
  (crate-source "time" "0.3.55"
                "0d6iyws47z50zlksf5m3cflxvjrcgfhjglhn112gmpahxjappf6d"))

(define rust-time-core-0.1.8
  (crate-source "time-core" "0.1.8"
                "1jidl426mw48i7hjj4hs9vxgd9lwqq4vyalm4q8d7y4iwz7y353n"))

(define rust-time-core-0.1.9
  (crate-source "time-core" "0.1.9"
                "028ix0ax7ixp1h1k5zsqwgw85w6y1q32irslma7ci6ddd5kr074y"))

(define rust-time-macros-0.2.27
  (crate-source "time-macros" "0.2.27"
                "058ja265waq275wxvnfwavbz9r1hd4dgwpfn7a1a9a70l32y8w1f"))

(define rust-time-macros-0.2.32
  (crate-source "time-macros" "0.2.32"
                "11gdd3b81mj8i0h114qfjjzm8j2rz2mhr9byr0ksjbldli196s3y"))

(define rust-tinystr-0.8.2
  (crate-source "tinystr" "0.8.2"
                "0sa8z88axdsf088hgw5p4xcyi6g3w3sgbb6qdp81bph9bk2fkls2"))

(define rust-tinystr-0.8.4
  (crate-source "tinystr" "0.8.4"
                "0hzncw8rgk4syla79qscfml46jm7ll1zdp7kdacc42cj8n8prqmi"))

(define rust-tinyvec-1.11.0
  (crate-source "tinyvec" "1.11.0"
                "1wvycrghzmaysnw34kzwnf0mfx6r75045s24r214wnnjadqfcq9y"))

(define rust-tinyvec-1.13.3
  (crate-source "tinyvec" "1.13.3"
                "1vphg4gnlpykjy5h4v7r8nl38ij4zr9qyh7qd34ddvwjyqaa6g7x"))

(define rust-tinyvec-macros-0.1.1
  (crate-source "tinyvec_macros" "0.1.1"
                "081gag86208sc3y6sdkshgw3vysm5d34p431dzw0bshz66ncng0z"))

(define rust-tls-codec-0.4.2
  (crate-source "tls_codec" "0.4.2"
                "0sxzj0pdinn7fsc8aihqgfylsqi7z9jca0aqy3b8kfz28l9f1qhd"))

(define rust-tls-codec-derive-0.4.2
  (crate-source "tls_codec_derive" "0.4.2"
                "1gglj5cxkpv7i3jazffksrfy5h5242kdvsqawjm2yh1915lpcbid"))

(define rust-tokenizers-0.23.2
  (crate-source "tokenizers" "0.23.2"
                "1z4wjq8bdbm3p3c975yfnb1vn785qg6dc0ddic9wrbqqhzlgdyvs"))

(define rust-tokio-1.53.3
  (crate-source "tokio" "1.53.3"
                "0kny1nnbpy11dllv6ncxy3n804wh0ddn3msq78rxl744f7x3acyf"))

(define rust-tokio-1.54.1
  (crate-source "tokio" "1.54.1"
                "18wn0c3yvy6ld8yis0fw6rqkc4rwnmv5mav4fan6zljqa8jx6bxm"))

(define rust-tokio-cron-scheduler-0.15.1
  (crate-source "tokio-cron-scheduler" "0.15.1"
                "0aj3szq5dy7hkvazpsqcwd9z1r7d21lkbgc9ci1fvn0g40gy8l0z"))

(define rust-tokio-macros-2.7.1
  (crate-source "tokio-macros" "2.7.1"
                "1fj2h3gysqzwqchyhcyyvslwdj7qjgyzlc20d6sajwqf949sya33"))

(define rust-tokio-macros-2.7.2
  (crate-source "tokio-macros" "2.7.2"
                "03kvy2r5gr4zccm4vdx8vvv3q69kbjc1b006rs11aibz74m3lxvq"))

(define rust-tokio-native-tls-0.3.1
  (crate-source "tokio-native-tls" "0.3.1"
                "1wkfg6zn85zckmv4im7mv20ca6b1vmlib5xwz9p7g19wjfmpdbmv"
                #:snippet '(for-each delete-file-recursively '("examples" "tests"))))

(define rust-tokio-openssl-0.6.5
  (crate-source "tokio-openssl" "0.6.5"
                "1pga4xm5fcms6k1rqg4hsl8mmna7qiizhdlsgxbbffx4r94nipsr"))

(define rust-tokio-retry-0.3.1
  (crate-source "tokio-retry" "0.3.1"
                "0h463h66srhgmnz29s9j8n67a3abjmf97y723a1rdlz9cb3l9xj0"))

(define rust-tokio-retry-0.3.2
  (crate-source "tokio-retry" "0.3.2"
                "0w24bmclz98911q83wy43cbarxcmrpwg0fy57r4lrgsy4yars4ja"))

(define rust-tokio-rustls-0.26.4
  (crate-source "tokio-rustls" "0.26.4"
                "0qggwknz9w4bbsv1z158hlnpkm97j3w8v31586jipn99byaala8p"))

(define rust-tokio-rustls-0.26.6
  (crate-source "tokio-rustls" "0.26.6"
                "1nq5s413p6hkwrgjrpag1gi2mnjajpbszqhmhbpnkmfdq9w2dk69"))

(define rust-tokio-rustls-acme-0.10.0
  (crate-source "tokio-rustls-acme" "0.10.0"
                "197958g2kg3dk12nxk9xqlanlykfql0chh8k4pf7lsgzfsz3wc0l"))

(define rust-tokio-stream-0.1.18
  (crate-source "tokio-stream" "0.1.18"
                "0w3cj33605ab58wqd382gnla5pnd9hnr00xgg333np5bka04knij"))

(define rust-tokio-stream-0.1.19
  (crate-source "tokio-stream" "0.1.19"
                "02s2ag7j40z8kx3yjy2g28l1wangawp3f1wlnwk7r99b105nzl53"))

(define rust-tokio-tungstenite-0.28.0
  (crate-source "tokio-tungstenite" "0.28.0"
                "0mzqgc94csy5ai6kx5yxj548shppq2kwdbyrsdsilhycvmn40nnj"))

(define rust-tokio-tungstenite-0.29.0
  (crate-source "tokio-tungstenite" "0.29.0"
                "0p4i0a9fwhn92y4ybc0z75pc8hn2hjjgnlymminqb1c5h9ga0wlg"))

(define rust-tokio-util-0.7.18
  (crate-source "tokio-util" "0.7.18"
                "1600rd47pylwn7cap1k7s5nvdaa9j7w8kqigzp1qy7mh0p4cxscs"))

(define rust-tokio-util-0.7.20
  (crate-source "tokio-util" "0.7.20"
                "0jwagxx9vr940rlxjh0y7zimd2cbxqbjym5nz73byvm93d2wyr74"))

(define rust-tokio-websockets-0.13.3
  (crate-source "tokio-websockets" "0.13.3"
                "19bakkhl5vf6l4dh99br3gzh3h0r5hynyb76p2nwd9s4jdiznbnm"))

(define rust-tokio-with-wasm-0.8.8
  (crate-source "tokio_with_wasm" "0.8.8"
                "19kak9sjipgjv3mn8qb3vhkgvnqmvcigb0wlzqri2i4mpnxhzr1l"))

(define rust-tokio-with-wasm-proc-0.8.8
  (crate-source "tokio_with_wasm_proc" "0.8.8"
                "14p9im1f9bzwrsbiil43szbk899kx30zwfk5rpjamml8qyi4a4fh"))

(define rust-toml-0.9.12+spec-1.1.0
  (crate-source "toml" "0.9.12+spec-1.1.0"
                "0qwqbrymqn88mg2yqyq3rj52z6p20448z0jxdbpjsbpwg5g894ng"))

(define rust-toml-1.1.6+spec-1.1.0
  (crate-source "toml" "1.1.6+spec-1.1.0"
                "0sj0g89pyrkm9g5zaaqsdlclr98xf1chvi8jv9qsn4897xa041lj"))

(define rust-toml-datetime-0.7.5+spec-1.1.0
  (crate-source "toml_datetime" "0.7.5+spec-1.1.0"
                "0iqkgvgsxmszpai53dbip7sf2igic39s4dby29dbqf1h9bnwzqcj"))

(define rust-toml-datetime-1.1.1+spec-1.1.0
  (crate-source "toml_datetime" "1.1.1+spec-1.1.0"
                "1mws2mkkf46l7inn77azhm0vdwxngv9vsbhbl0ah33p2c9gzcr9i"))

(define rust-toml-edit-0.25.15+spec-1.1.0
  (crate-source "toml_edit" "0.25.15+spec-1.1.0"
                "0556lgzcvgfy16b8sxskr391s6cbfwnb0r4h5i4k6qw5lnaflh0k"))

(define rust-toml-parser-1.1.3+spec-1.1.0
  (crate-source "toml_parser" "1.1.3+spec-1.1.0"
                "0mjdvihdkmjd4ykh574xgii71hpxw7ns7h4n4bisqpxrz4faqf0x"))

(define rust-toml-writer-1.1.2+spec-1.1.0
  (crate-source "toml_writer" "1.1.2+spec-1.1.0"
                "1lk6pqf9mac3v1x6282n6a66qx5b18c8f4a23bsd0nk658x3amkx"))

(define rust-tonic-0.14.5
  (crate-source "tonic" "0.14.5"
                "1v4k7aa28m7722gz9qak2jiy7lis1ycm4fdmq63iip4m0qdcdizy"))

(define rust-tonic-prost-0.14.5
  (crate-source "tonic-prost" "0.14.5"
                "02fkg2bv87q0yds2wz3w0s7i1x6qcgbrl00dy6ipajdapfh7clx5"))

(define rust-tower-0.5.3
  (crate-source "tower" "0.5.3"
                "1m5i3a2z1sgs8nnz1hgfq2nr4clpdmizlp1d9qsg358ma5iyzrgb"))

(define rust-tower-http-0.6.11
  (crate-source "tower-http" "0.6.11"
                "0h08wjgs3hwnq11iwwzlmnabn1h4cl0fzd48svaccvqffkiggz2c"))

(define rust-tower-http-0.6.8
  (crate-source "tower-http" "0.6.8"
                "1y514jwzbyrmrkbaajpwmss4rg0mak82k16d6588w9ncaffmbrnl"))

(define rust-tower-http-0.7.1
  (crate-source "tower-http" "0.7.1"
                "172v4iw852pzl0v0k0nlklavlsnaw3zmbmx1w2xirmpxlik5m808"))

(define rust-tower-layer-0.3.3
  (crate-source "tower-layer" "0.3.3"
                "03kq92fdzxin51w8iqix06dcfgydyvx7yr6izjq0p626v9n2l70j"))

(define rust-tower-service-0.3.3
  (crate-source "tower-service" "0.3.3"
                "1hzfkvkci33ra94xjx64vv3pp0sq346w06fpkcdwjcid7zhvdycd"))

(define rust-tracing-0.1.44
  (crate-source "tracing" "0.1.44"
                "006ilqkg1lmfdh3xhg3z762izfwmxcvz0w7m4qx2qajbz9i1drv3"))

(define rust-tracing-appender-0.2.4
  (crate-source "tracing-appender" "0.2.4"
                "1bxf7xvsr89glbq174cx0b9pinaacbhlmc85y1ssniv2rq5lhvbq"))

(define rust-tracing-appender-0.2.5
  (crate-source "tracing-appender" "0.2.5"
                "0g4a6q5s3wafid5lqw1ljzvh1nhk3a4zmb627fxv96dr7qcqc1h5"))

(define rust-tracing-attributes-0.1.31
  (crate-source "tracing-attributes" "0.1.31"
                "1np8d77shfvz0n7camx2bsf1qw0zg331lra0hxb4cdwnxjjwz43l"))

(define rust-tracing-core-0.1.36
  (crate-source "tracing-core" "0.1.36"
                "16mpbz6p8vd6j7sf925k9k8wzvm9vdfsjbynbmaxxyq6v7wwm5yv"))

(define rust-tracing-futures-0.2.5
  (crate-source "tracing-futures" "0.2.5"
                "1wimg0iwa2ldq7xv98lvivvf3q9ykfminig8r1bs0ig22np9bl4p"))

(define rust-tracing-log-0.2.0
  (crate-source "tracing-log" "0.2.0"
                "1hs77z026k730ij1a9dhahzrl0s073gfa2hm5p0fbl0b80gmz1gf"))

(define rust-tracing-opentelemetry-0.34.0
  (crate-source "tracing-opentelemetry" "0.34.0"
                "1zp8wg0yhj6nhv2vc0a182sf6iq8clmgyxxn70vg80mrl414i40a"))

(define rust-tracing-serde-0.2.0
  (crate-source "tracing-serde" "0.2.0"
                "1wbgzi364vzfswfkvy48a3p0z5xmv98sx342r57sil70ggmiljvh"))

(define rust-tracing-subscriber-0.3.23
  (crate-source "tracing-subscriber" "0.3.23"
                "06fkr0qhggvrs861d7f74pn3i3a10h5jsp4n70jj9ys5b675fzyb"))

(define rust-tree-sitter-0.27.2
  (crate-source "tree-sitter" "0.27.2"
                "1f4g8jvkn4ggab9nknp9nl8jjpdyabsdhzhb7fgl6wwsygcbxcip"))

(define rust-tree-sitter-go-0.25.0
  (crate-source "tree-sitter-go" "0.25.0"
                "1shnigi37lrq88b93i1vnha62byy1nykrq62sbac0p435x6hlmn8"))

(define rust-tree-sitter-java-0.23.5
  (crate-source "tree-sitter-java" "0.23.5"
                "1mlh3skj2nasrwdz0v865r4hxnk7v8037z8nwqab4yf6r36wp9ha"))

(define rust-tree-sitter-javascript-0.25.0
  (crate-source "tree-sitter-javascript" "0.25.0"
                "1xckcrssvg8479aym090rgyjdakhqkshbrh6vw5sj9q6phm4y838"))

(define rust-tree-sitter-kotlin-ng-1.1.0
  (crate-source "tree-sitter-kotlin-ng" "1.1.0"
                "0l243fswf9jjnqcyirjy56qr86d38x4w7lpl4krgpb1qm6yyn078"))

(define rust-tree-sitter-language-0.1.9
  (crate-source "tree-sitter-language" "0.1.9"
                "0jlx3zzinpgz8lym4f74a8y8r5r2jk8np10niakrlmwcwqmmkbyh"))

(define rust-tree-sitter-python-0.25.0
  (crate-source "tree-sitter-python" "0.25.0"
                "072anxf7f3wn2jzpa1c8fnnskhwjjkd4qvzlc2zl1rsjjv9mzy3b"))

(define rust-tree-sitter-ruby-0.23.1
  (crate-source "tree-sitter-ruby" "0.23.1"
                "15cz4h1sfgf838r2pmf7vg9ahh0kwgkvvnjgbdbrrfzn9vm8815y"))

(define rust-tree-sitter-rust-0.24.2
  (crate-source "tree-sitter-rust" "0.24.2"
                "0i8f28d2gpckdx094pvfzb6by38j65sjriiab313whh7prymg7j3"))

(define rust-tree-sitter-swift-0.7.4
  (crate-source "tree-sitter-swift" "0.7.4"
                "1zaxvp4nfq942i37k11qgyjcdqkk18a7vc8d7qqrg8xgcijw1216"))

(define rust-tree-sitter-typescript-0.23.2
  (crate-source "tree-sitter-typescript" "0.23.2"
                "1zsyaxx3v1sd8gx2zkscwv6z1sq2nvccqpvd8k67ayllipnpcpvc"))

(define rust-try-lock-0.2.5
  (crate-source "try-lock" "0.2.5"
                "0jqijrrvm1pyq34zn1jmy2vihd4jcrjlvsh4alkjahhssjnsn8g4"))

(define rust-tungstenite-0.28.0
  (crate-source "tungstenite" "0.28.0"
                "0hll4l62lk77zqzgps04689skpk555lcpmi3hhyyn2as9v4dqa46"))

(define rust-tungstenite-0.29.0
  (crate-source "tungstenite" "0.29.0"
                "1f7673dhqbfxc0f2ccyiyqhv882nkialnzm5qb3vkbwky8m1a0bc"))

(define rust-twox-hash-2.1.0
  (crate-source "twox-hash" "2.1.0"
                "022rwrv24rl6g32nqv1mywf6vdnkn7vq34fg793vll1hgccpzcg7"))

(define rust-twox-hash-2.1.2
  (crate-source "twox-hash" "2.1.2"
                "1721278f1yc5zvkpdb8gsb1x6nlfjdmwm5fk9ff3fismcxmi78wy"))

(define rust-typed-path-0.12.3
  (crate-source "typed-path" "0.12.3"
                "03k051dafrnyg3lbm4c85zg0mpfhbn6l9aq4ryq8yyy8h2dzha4f"))

(define rust-typed-path-0.13.0
  (crate-source "typed-path" "0.13.0"
                "07jy8i3k23d02g9g30xyr5f0mbxijjb38brdcqlg1l4c7n19is4w"))

(define rust-typenum-1.20.1
  (crate-source "typenum" "1.20.1"
                "086s9ly0906kw5yw41249fba97w5zfxf03pyfwdkffvcprqfixdn"))

(define rust-typewit-1.14.2
  (crate-source "typewit" "1.14.2"
                "0wag2gf66s4qlb3x2x4v4hmhsjsph6wpq4jxsr1bif7xq1yaxhgq"))

(define rust-typewit-1.15.2
  (crate-source "typewit" "1.15.2"
                "1xmmbcykcn6xrsrp8dd3bfdy6j70c4ccmf89cb0cp18p36ra0k11"))

(define rust-umya-spreadsheet-3.1.1
  (crate-source "umya-spreadsheet" "3.1.1"
                "1l44qlbyyckyrcj2fhgrsliq5dnk7iwnn3lldhp6xb1f1ls20ah3"))

(define rust-unicase-2.9.0
  (crate-source "unicase" "2.9.0"
                "0hh1wrfd7807mfph2q67jsxqgw8hm82xg2fb8ln8cvblkwxbri6v"))

(define rust-unicode-bidi-0.3.18
  (crate-source "unicode-bidi" "0.3.18"
                "1xcxwbsqa24b8vfchhzyyzgj0l6bn51ib5v8j6krha0m77dva72w"))

(define rust-unicode-categories-0.1.1
  (crate-source "unicode_categories" "0.1.1"
                "0kp1d7fryxxm7hqywbk88yb9d1avsam9sg76xh36k5qx2arj9v1r"))

(define rust-unicode-general-category-1.1.0
  (crate-source "unicode-general-category" "1.1.0"
                "0zv7q4fdnlawjxd75bpxfll33sf3db09xd13sv85pblkq7fkp68b"))

(define rust-unicode-ident-1.0.24
  (crate-source "unicode-ident" "1.0.24"
                "0xfs8y1g7syl2iykji8zk5hgfi5jw819f5zsrbaxmlzwsly33r76"
                #:snippet '(delete-file-recursively "tests")))

(define rust-unicode-linebreak-0.1.5
  (crate-source "unicode-linebreak" "0.1.5"
                "07spj2hh3daajg335m4wdav6nfkl0f6c0q72lc37blr97hych29v"))

(define rust-unicode-normalization-0.1.26
  (crate-source "unicode-normalization" "0.1.26"
                "0pd8b0kx8kf0zkfzhr1xn3q5kfwwgsn07q8ykaxb722j7nq3zkbm"))

(define rust-unicode-normalization-alignments-0.1.12
  (crate-source "unicode-normalization-alignments" "0.1.12"
                "1pk2f3arh3qvdsmrsiri0gr5y5vqpk2gv1yjin0njvh4zbj17xj3"))

(define rust-unicode-properties-0.1.4
  (crate-source "unicode-properties" "0.1.4"
                "07fpm3sqq7lm9gmgpxa93z31q933h3c3ypfwy4cdh6l42g3miw3x"))

(define rust-unicode-segmentation-1.13.3
  (crate-source "unicode-segmentation" "1.13.3"
                "1a47zaq83p386r3baq4m018xd5q4q0grdg56i1x042dzn71x7xf6"))

(define rust-unicode-width-0.2.2
  (crate-source "unicode-width" "0.2.2"
                "0m7jjzlcccw716dy9423xxh0clys8pfpllc5smvfxrzdf66h9b5l"))

(define rust-unicode-xid-0.2.6
  (crate-source "unicode-xid" "0.2.6"
                "0lzqaky89fq0bcrh6jj6bhlz37scfd8c7dsj5dq7y32if56c1hgb"))

(define rust-uniffi-0.32.2
  (crate-source "uniffi" "0.32.2"
                "0ym70jcbidy2ykzbywmq1r0n5r4wraglmzwy0sd98b3a75gpyh3n"))

(define rust-uniffi-bindgen-0.32.2
  (crate-source "uniffi_bindgen" "0.32.2"
                "1gdcknifng20s5vz8izlwjl3si4gcbl2026myscxx8zdy3ccxwrx"))

(define rust-uniffi-core-0.32.2
  (crate-source "uniffi_core" "0.32.2"
                "0sjahxm9rminii881zwzfwr4hag07xv6cnc64a34iapaxzl0llzp"))

(define rust-uniffi-internal-macros-0.32.2
  (crate-source "uniffi_internal_macros" "0.32.2"
                "1fi3891b2a4n9g8nxnm99fl1a3c12i84jw0d8ncmsdv4f40ssjqg"))

(define rust-uniffi-macros-0.32.2
  (crate-source "uniffi_macros" "0.32.2"
                "0q3w67jga5vzjlylv33njfh1cdywdqlnwgw6dv73jdqmv9c5m1av"))

(define rust-uniffi-meta-0.32.2
  (crate-source "uniffi_meta" "0.32.2"
                "0nclbvb4m3yvqzjy4w1i60xr424p7hl518pmasc5bfcw99k8h35g"))

(define rust-uniffi-pipeline-0.32.2
  (crate-source "uniffi_pipeline" "0.32.2"
                "02vbl23hq5l2s46ih8hf8wvz69m6xvd2vj96285wlgaa9c25q3yh"))

(define rust-uniffi-udl-0.32.2
  (crate-source "uniffi_udl" "0.32.2"
                "1b2j67pacrmpjz487b9bbl1p86a3cgzxjhfmmjsrrcyng33xkpsm"))

(define rust-unit-prefix-0.5.2
  (crate-source "unit-prefix" "0.5.2"
                "18xr6yhdvlxrv51y6js9npa3qhkzc5b1z4skr5kfzn7kkd449rc1"))

(define rust-universal-hash-0.5.1
  (crate-source "universal-hash" "0.5.1"
                "1sh79x677zkncasa95wz05b36134822w6qxmi1ck05fwi33f47gw"))

(define rust-unsafe-libyaml-0.2.11
  (crate-source "unsafe-libyaml" "0.2.11"
                "0qdq69ffl3v5pzx9kzxbghzn0fzn266i1xn70y88maybz9csqfk7"))

(define rust-untrusted-0.7.1
  (crate-source "untrusted" "0.7.1"
                "0jkbqaj9d3v5a91pp3wp9mffvng1nhycx6sh4qkdd9qyr62ccmm1"))

(define rust-untrusted-0.9.0
  (crate-source "untrusted" "0.9.0"
                "1ha7ib98vkc538x0z60gfn0fc5whqdd85mb87dvisdcaifi6vjwf"
                #:snippet '(delete-file-recursively "mk")))

(define rust-url-2.5.8
  (crate-source "url" "2.5.8"
                "1v8f7nx3hpr1qh76if0a04sj08k86amsq4h8cvpw6wvk76jahrzz"))

(define rust-url-2.5.9
  (crate-source "url" "2.5.9"
                "06ivkcv3ljdrp34vlr8n2byyzk7m43q4r3g8ggqhwb5lgd0d437h"))

(define rust-urlencoding-2.1.3
  (crate-source "urlencoding" "2.1.3"
                "1nj99jp37k47n0hvaz5fvz7z6jd0sb4ppvfy3nphr1zbnyixpy6s"))

(define rust-utf-8-0.7.6
  (crate-source "utf-8" "0.7.6"
                "1a9ns3fvgird0snjkd3wbdhwd3zdpc2h5gpyybrfr6ra5pkqxk09"))

(define rust-utf16-iter-1.0.5
  (crate-source "utf16_iter" "1.0.5"
                "0ik2krdr73hfgsdzw0218fn35fa09dg2hvbi1xp3bmdfrp9js8y8"))

(define rust-utf8-iter-1.0.4
  (crate-source "utf8_iter" "1.0.4"
                "1gmna9flnj8dbyd8ba17zigrp9c4c3zclngf5lnb5yvz1ri41hdn"))

(define rust-utf8parse-0.2.2
  (crate-source "utf8parse" "0.2.2"
                "088807qwjq46azicqwbhlmzwrbkz7l4hpw43sdkdyyk524vdxaq6"))

(define rust-uuid-1.22.0
  (crate-source "uuid" "1.22.0"
                "0dvsfn44sddhyhlhk7m3i559wyb125h86799fm5abky0067kr3d6"))

(define rust-uuid-1.29.3
  (crate-source "uuid" "1.29.3"
                "0r1v5bh3xrdqgrywfmg9yqplyjm018a5gs0345qvvx52zxfv251w"))

(define rust-uuid-simd-0.8.0
  (crate-source "uuid-simd" "0.8.0"
                "1n0b40m988h52xj03dkcp4plrzvz56r7xha1d681jrjg5ci85c13"))

(define rust-v-escape-base-1.0.0
  (crate-source "v_escape-base" "1.0.0"
                "0dfylrsgvbdn3bbvmd9mvwx53b8vwbmlhwjp2z4ar8d2s3mx25xy"))

(define rust-v-htmlescape-1.0.0
  (crate-source "v_htmlescape" "1.0.0"
                "0yjgdhwz7pxicnl4b94f61csxwd61d84ck62bkgf8b13ysnhw8bh"))

(define rust-valuable-0.1.1
  (crate-source "valuable" "0.1.1"
                "0r9srp55v7g27s5bg7a2m095fzckrcdca5maih6dy9bay6fflwxs"))

(define rust-vcpkg-0.2.15
  (crate-source "vcpkg" "0.2.15"
                "09i4nf5y8lig6xgj3f7fyrvzd3nlaw4znrihw8psidvv5yk4xkdc"
                #:snippet '(delete-file-recursively "test-data")))

(define rust-version-check-0.9.5
  (crate-source "version_check" "0.9.5"
                "0nhhi4i5x89gm911azqbn7avs9mdacw2i3vcz3cnmz3mv4rqz4hb"))

(define rust-visibility-0.1.1
  (crate-source "visibility" "0.1.1"
                "14dx30i16lsy09k30cl0lvjaw243lp4x3y722gldghd8nhsx2x6n"))

(define rust-vsimd-0.8.0
  (crate-source "vsimd" "0.8.0"
                "0r4wn54jxb12r0x023r5yxcrqk785akmbddqkcafz9fm03584c2w"))

(define rust-walkdir-2.5.0
  (crate-source "walkdir" "2.5.0"
                "0jsy7a710qv8gld5957ybrnc07gavppp963gs32xk4ag8130jy99"
                #:snippet '(for-each delete-file-recursively '("compare" "src/tests"))))

(define rust-want-0.3.1
  (crate-source "want" "0.3.1"
                "03hbfrnvqqdchb5kgxyavb9jabwza0dmh2vw5kg0dq8rxl57d9xz"))

(define rust-wasi-0.11.1+wasi-snapshot-preview1
  (crate-source "wasi" "0.11.1+wasi-snapshot-preview1"
                "0jx49r7nbkbhyfrfyhz0bm4817yrnxgd3jiwwwfv0zl439jyrwyc"))

(define rust-wasi-0.14.7+wasi-0.2.4
  (crate-source "wasi" "0.14.7+wasi-0.2.4"
                "133fq3mq7h65mzrsphcm7bbbx1gsz7srrbwh01624zin43g7hd48"))

(define rust-wasip2-1.0.2+wasi-0.2.9
  (crate-source "wasip2" "1.0.2+wasi-0.2.9"
                "1xdw7v08jpfjdg94sp4lbdgzwa587m5ifpz6fpdnkh02kwizj5wm"))

(define rust-wasip2-1.0.3+wasi-0.2.9
  (crate-source "wasip2" "1.0.3+wasi-0.2.9"
                "1mi3w855dz99xzjqc4aa8c9q5b6z1y5c963pkk4cvmr6vdr4c1i0"))

(define rust-wasip2-1.0.4+wasi-0.2.12
  (crate-source "wasip2" "1.0.4+wasi-0.2.12"
                "11wl7lqwq4pbmlmzr6n7bwz0hzy1z6sxc4554bkmrr86w4vznzmn"))

(define rust-wasip3-0.4.0+wasi-0.3.0-rc-2026-01-06
  (crate-source "wasip3" "0.4.0+wasi-0.3.0-rc-2026-01-06"
                "19dc8p0y2mfrvgk3qw3c3240nfbylv22mvyxz84dqpgai2zzha2l"))

(define rust-wasite-1.0.2
  (crate-source "wasite" "1.0.2"
                "0hhsyylwsnbyz6dsr7i0gadzgk34nw4ljhnmafkji03b98mr1zk6"))

(define rust-wasm-bindgen-0.2.121
  (crate-source "wasm-bindgen" "0.2.121"
                "14375vc40l67lk9rxp59my4r6s64h2an3vjfh9j0hnqngk8f3b29"))

(define rust-wasm-bindgen-0.2.128
  (crate-source "wasm-bindgen" "0.2.128"
                "1gsi4ggm03dqr3j9bcc1sbxzmkw6ykm3cqx4g8xmw31v7niqgjxf"))

(define rust-wasm-bindgen-futures-0.4.71
  (crate-source "wasm-bindgen-futures" "0.4.71"
                "1f3k8r13nqshrlxwq0naxpbh250b4l6p526wlw2m78pv7w6jsjcn"))

(define rust-wasm-bindgen-futures-0.4.78
  (crate-source "wasm-bindgen-futures" "0.4.78"
                "0a6r1q1v2qvi3ypmy0nva3il422iyml1f61i897wbxfdsb9wbx3f"))

(define rust-wasm-bindgen-macro-0.2.121
  (crate-source "wasm-bindgen-macro" "0.2.121"
                "0y45ghbkvs5rmxvdyhqrx8nzyy45rdx6619c01iaarykmzsfcs4f"))

(define rust-wasm-bindgen-macro-0.2.128
  (crate-source "wasm-bindgen-macro" "0.2.128"
                "1vdrjrb7yqh8p0r0yr93rlaq9iq05hy1wl9kbsjv7a61wc8xb456"))

(define rust-wasm-bindgen-macro-support-0.2.121
  (crate-source "wasm-bindgen-macro-support" "0.2.121"
                "1wjr69qa8rwmk4v7243dr100k393qi0avznk6p5sgck4bk1rwnnr"))

(define rust-wasm-bindgen-macro-support-0.2.128
  (crate-source "wasm-bindgen-macro-support" "0.2.128"
                "12p4jm9dr88h1j5sglycizvvxvr05pgmz7aa2v9g47h7y23lh7j1"))

(define rust-wasm-bindgen-shared-0.2.121
  (crate-source "wasm-bindgen-shared" "0.2.121"
                "0h9la4176j5bvgbr64cqkmirif8z59vrcax9i4qx1w79045i1q64"))

(define rust-wasm-bindgen-shared-0.2.128
  (crate-source "wasm-bindgen-shared" "0.2.128"
                "0ghh8hqx038h9c9zj1rlmzlv2k2shh917q756dn054hcipbir541"))

(define rust-wasm-bindgen-test-0.3.78
  (crate-source "wasm-bindgen-test" "0.3.78"
                "1nrmxfpl1kgadg007r92byvpvi0khnixjfgb4hhw28gmpvq3x1j5"))

(define rust-wasm-bindgen-test-macro-0.3.78
  (crate-source "wasm-bindgen-test-macro" "0.3.78"
                "04izd90byzpzdjay6rzkqzy6hb98nx8dbadc7dh6nssiifmxr2cc"))

(define rust-wasm-bindgen-test-shared-0.2.128
  (crate-source "wasm-bindgen-test-shared" "0.2.128"
                "1bq20cw9v3q08s72krvi004ff3xch6bfcjln6kpjirgb5jclyyzk"))

(define rust-wasm-encoder-0.244.0
  (crate-source "wasm-encoder" "0.244.0"
                "06c35kv4h42vk3k51xjz1x6hn3mqwfswycmr6ziky033zvr6a04r"))

(define rust-wasm-metadata-0.244.0
  (crate-source "wasm-metadata" "0.244.0"
                "02f9dhlnryd2l7zf03whlxai5sv26x4spfibjdvc3g9gd8z3a3mv"))

(define rust-wasm-streams-0.5.0
  (crate-source "wasm-streams" "0.5.0"
                "1fqbcx33w8ys5i5dv3p28a82g4yiclmhn80fcfp137kwa7vc87lx"))

(define rust-wasmparser-0.244.0
  (crate-source "wasmparser" "0.244.0"
                "1zi821hrlsxfhn39nqpmgzc0wk7ax3dv6vrs5cw6kb0v5v3hgf27"))

(define rust-web-sys-0.3.105
  (crate-source "web-sys" "0.3.105"
                "1y57whpj5ncrl0cljmfsj5m31jqm66ylad68317yq03g0d5drgcz"))

(define rust-web-sys-0.3.98
  (crate-source "web-sys" "0.3.98"
                "1aijiwx7wsfzj37p1gnqn6wv4j2ppf4rqwhrzb8blf6gigzjsmsb"))

(define rust-web-time-1.1.0
  (crate-source "web-time" "1.1.0"
                "1fx05yqx83dhx628wb70fyy10yjfq1jpl20qfqhdkymi13rq0ras"))

(define rust-webbrowser-1.2.7
  (crate-source "webbrowser" "1.2.7"
                "0nxrg5r513rrnagh5s8bh5izvp7ilcbyps1pc5yn9wlq8v6irsbk"))

(define rust-webpki-root-certs-1.0.10
  (crate-source "webpki-root-certs" "1.0.10"
                "1jzy361hdpb4p7mbpmfnj2lvsj2kqxa5aqfry1xzbfnq7zkq1v2q"))

(define rust-webpki-roots-1.0.10
  (crate-source "webpki-roots" "1.0.10"
                "1na80y0p8a3dk62brj7fx1kscjhf52vlxrxzbbbcg3x3r0h8w70w"))

(define rust-weedle2-5.0.0
  (crate-source "weedle2" "5.0.0"
                "03mf9r8py0za38jh35ww3lgvd0lxky2hhy26z7d8g6h9xhj2r3cr"))

(define rust-weezl-0.1.12
  (crate-source "weezl" "0.1.12"
                "122a1dhha6cib5az4ihcqlh60ns2bi6rskdv875p94lbvj6wk2m2"))

(define rust-weezl-0.2.1
  (crate-source "weezl" "0.2.1"
                "1lpkc3iy9hkdx416sinhlvq861kmr2avvvyrasq6anw2xzjhijnl"))

(define rust-which-4.4.2
  (crate-source "which" "4.4.2"
                "1ixzmx3svsv5hbdvd8vdhd3qwvf6ns8jdpif1wmwsy10k90j9fl7"))

(define rust-which-7.0.3
  (crate-source "which" "7.0.3"
                "0qj7lx7v98hcs0rfw4xqw1ssn47v6h7hhak0ai4bbrfk7z747mi4"))

(define rust-which-8.0.6
  (crate-source "which" "8.0.6"
                "0kq3r101j662briq4hrlrd9jv090ppsr3k0smcf7lr0np2rg5qms"))

(define rust-whoami-2.1.1
  (crate-source "whoami" "2.1.1"
                "0pglq0a1qnjzqblpwb9ljd1z8cr4qnxd66yvrz97iyglklpv39fn"))

(define rust-whoami-2.1.3
  (crate-source "whoami" "2.1.3"
                "0b68vl8w5j02mblis170p6b1knsiqzmb40fb2by6zmsmcyn4nv32"))

(define rust-widestring-1.2.1
  (crate-source "widestring" "1.2.1"
                "0wg4qdbs70xqnlbm8wb0bs4idm2mxk3b6kaqwllsncmb2cqrq1kj"))

(define rust-winapi-0.3.9
  (crate-source "winapi" "0.3.9"
                "06gl025x418lchw1wxj64ycr7gha83m44cjr5sarhynd9xkrm0sw"))

(define rust-winapi-i686-pc-windows-gnu-0.4.0
  (crate-source "winapi-i686-pc-windows-gnu" "0.4.0"
                "1dmpa6mvcvzz16zg6d5vrfy4bxgg541wxrcip7cnshi06v38ffxc"
                #:snippet '(delete-file-recursively "lib")))

(define rust-winapi-util-0.1.11
  (crate-source "winapi-util" "0.1.11"
                "08hdl7mkll7pz8whg869h58c1r9y7in0w0pk8fm24qc77k0b39y2"))

(define rust-winapi-x86-64-pc-windows-gnu-0.4.0
  (crate-source "winapi-x86_64-pc-windows-gnu" "0.4.0"
                "0gqq64czqb64kskjryj8isp62m2sgvx25yyj3kpc2myh85w24bki"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windowfunctions-0.1.1
  (crate-source "windowfunctions" "0.1.1"
                "0fjzvg128b4yznb2qs0c8hwdrkdqjw5j2w0bxv9cbdrkjdrqsqlh"))

(define rust-windows-0.56.0
  (crate-source "windows" "0.56.0"
                "0cp10nzrqgrlk91dpwxjcpzyy6imr5vxr5f898pss7nz3gq9vrhx"))

(define rust-windows-0.62.2
  (crate-source "windows" "0.62.2"
                "10457l9ihrbw8j79z2v4plyjxkf6xvb5npd0lqwmkh702gpaszsj"))

(define rust-windows-aarch64-gnullvm-0.42.2
  (crate-source "windows_aarch64_gnullvm" "0.42.2"
                "1y4q0qmvl0lvp7syxvfykafvmwal5hrjb4fmv04bqs0bawc52yjr"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-aarch64-gnullvm-0.52.6
  (crate-source "windows_aarch64_gnullvm" "0.52.6"
                "1lrcq38cr2arvmz19v32qaggvj8bh1640mdm9c2fr877h0hn591j"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-aarch64-gnullvm-0.53.1
  (crate-source "windows_aarch64_gnullvm" "0.53.1"
                "0lqvdm510mka9w26vmga7hbkmrw9glzc90l4gya5qbxlm1pl3n59"))

(define rust-windows-aarch64-msvc-0.42.2
  (crate-source "windows_aarch64_msvc" "0.42.2"
                "0hsdikjl5sa1fva5qskpwlxzpc5q9l909fpl1w6yy1hglrj8i3p0"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-aarch64-msvc-0.52.6
  (crate-source "windows_aarch64_msvc" "0.52.6"
                "0sfl0nysnz32yyfh773hpi49b1q700ah6y7sacmjbqjjn5xjmv09"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-aarch64-msvc-0.53.1
  (crate-source "windows_aarch64_msvc" "0.53.1"
                "01jh2adlwx043rji888b22whx4bm8alrk3khjpik5xn20kl85mxr"))

(define rust-windows-collections-0.3.2
  (crate-source "windows-collections" "0.3.2"
                "0436rjbkqn3j9m2v2lcmwwk0l3n2r57yvqb7fcy4m8d8y5ddkci3"))

(define rust-windows-core-0.56.0
  (crate-source "windows-core" "0.56.0"
                "19pj57bm0rzhlk0ghrccd3i5zvh0ghm52f8cmdc8d3yhs8pfb626"))

(define rust-windows-core-0.62.2
  (crate-source "windows-core" "0.62.2"
                "1swxpv1a8qvn3bkxv8cn663238h2jccq35ff3nsj61jdsca3ms5q"))

(define rust-windows-future-0.3.2
  (crate-source "windows-future" "0.3.2"
                "1jq5qs2dwzf6rl60f8gr49z2mifxsrdh4y4yfdws467ya41gkmp1"))

(define rust-windows-i686-gnu-0.42.2
  (crate-source "windows_i686_gnu" "0.42.2"
                "0kx866dfrby88lqs9v1vgmrkk1z6af9lhaghh5maj7d4imyr47f6"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-i686-gnu-0.52.6
  (crate-source "windows_i686_gnu" "0.52.6"
                "02zspglbykh1jh9pi7gn8g1f97jh1rrccni9ivmrfbl0mgamm6wf"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-i686-gnu-0.53.1
  (crate-source "windows_i686_gnu" "0.53.1"
                "18wkcm82ldyg4figcsidzwbg1pqd49jpm98crfz0j7nqd6h6s3ln"))

(define rust-windows-i686-gnullvm-0.52.6
  (crate-source "windows_i686_gnullvm" "0.52.6"
                "0rpdx1537mw6slcpqa0rm3qixmsb79nbhqy5fsm3q2q9ik9m5vhf"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-i686-gnullvm-0.53.1
  (crate-source "windows_i686_gnullvm" "0.53.1"
                "030qaxqc4salz6l4immfb6sykc6gmhyir9wzn2w8mxj8038mjwzs"))

(define rust-windows-i686-msvc-0.42.2
  (crate-source "windows_i686_msvc" "0.42.2"
                "0q0h9m2aq1pygc199pa5jgc952qhcnf0zn688454i7v4xjv41n24"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-i686-msvc-0.52.6
  (crate-source "windows_i686_msvc" "0.52.6"
                "0rkcqmp4zzmfvrrrx01260q3xkpzi6fzi2x2pgdcdry50ny4h294"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-i686-msvc-0.53.1
  (crate-source "windows_i686_msvc" "0.53.1"
                "1hi6scw3mn2pbdl30ji5i4y8vvspb9b66l98kkz350pig58wfyhy"))

(define rust-windows-implement-0.56.0
  (crate-source "windows-implement" "0.56.0"
                "16rgkvlx4syqmajfdwmkcvn6nvh126wjj8sg3jvsk5fdivskbz7n"))

(define rust-windows-implement-0.60.2
  (crate-source "windows-implement" "0.60.2"
                "1psxhmklzcf3wjs4b8qb42qb6znvc142cb5pa74rsyxm1822wgh5"))

(define rust-windows-interface-0.56.0
  (crate-source "windows-interface" "0.56.0"
                "1k2prfxna0mw47f8gi8qhw9jfpw66bh2cqzs67sgipjfpx30b688"))

(define rust-windows-interface-0.59.3
  (crate-source "windows-interface" "0.59.3"
                "0n73cwrn4247d0axrk7gjp08p34x1723483jxjxjdfkh4m56qc9z"))

(define rust-windows-link-0.2.1
  (crate-source "windows-link" "0.2.1"
                "1rag186yfr3xx7piv5rg8b6im2dwcf8zldiflvb22xbzwli5507h"))

(define rust-windows-numerics-0.3.1
  (crate-source "windows-numerics" "0.3.1"
                "09hgbg8pf89r4090yyhh9q29ppi7yyxkgmga9ascshy19a240bkf"))

(define rust-windows-registry-0.6.1
  (crate-source "windows-registry" "0.6.1"
                "082p7l615qk8a4g8g15yipc5lghga6cgfhm74wm7zknwzgvjnx82"))

(define rust-windows-result-0.1.2
  (crate-source "windows-result" "0.1.2"
                "1y274q1v0vy21lhkgslpxpq1m08hvr1mcs2l88h1b1gcx0136f2y"))

(define rust-windows-result-0.4.1
  (crate-source "windows-result" "0.4.1"
                "1d9yhmrmmfqh56zlj751s5wfm9a2aa7az9rd7nn5027nxa4zm0bp"))

(define rust-windows-strings-0.5.1
  (crate-source "windows-strings" "0.5.1"
                "14bhng9jqv4fyl7lqjz3az7vzh8pw0w4am49fsqgcz67d67x0dvq"))

(define rust-windows-sys-0.45.0
  (crate-source "windows-sys" "0.45.0"
                "1l36bcqm4g89pknfp8r9rl1w4bn017q6a8qlx8viv0xjxzjkna3m"))

(define rust-windows-sys-0.52.0
  (crate-source "windows-sys" "0.52.0"
                "0gd3v4ji88490zgb6b5mq5zgbvwv7zx1ibn8v3x83rwcdbryaar8"))

(define rust-windows-sys-0.60.2
  (crate-source "windows-sys" "0.60.2"
                "1jrbc615ihqnhjhxplr2kw7rasrskv9wj3lr80hgfd42sbj01xgj"))

(define rust-windows-sys-0.61.2
  (crate-source "windows-sys" "0.61.2"
                "1z7k3y9b6b5h52kid57lvmvm05362zv1v8w0gc7xyv5xphlp44xf"))

(define rust-windows-targets-0.42.2
  (crate-source "windows-targets" "0.42.2"
                "0wfhnib2fisxlx8c507dbmh97kgij4r6kcxdi0f9nk6l1k080lcf"))

(define rust-windows-targets-0.52.6
  (crate-source "windows-targets" "0.52.6"
                "0wwrx625nwlfp7k93r2rra568gad1mwd888h1jwnl0vfg5r4ywlv"))

(define rust-windows-targets-0.53.5
  (crate-source "windows-targets" "0.53.5"
                "1wv9j2gv3l6wj3gkw5j1kr6ymb5q6dfc42yvydjhv3mqa7szjia9"))

(define rust-windows-threading-0.2.1
  (crate-source "windows-threading" "0.2.1"
                "0dsvsy33vxs0153z4n39sqkzx382cjjkrd46rb3z3zfak5dvsj9r"))

(define rust-windows-x86-64-gnu-0.42.2
  (crate-source "windows_x86_64_gnu" "0.42.2"
                "0dnbf2xnp3xrvy8v9mgs3var4zq9v9yh9kv79035rdgyp2w15scd"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-x86-64-gnu-0.52.6
  (crate-source "windows_x86_64_gnu" "0.52.6"
                "0y0sifqcb56a56mvn7xjgs8g43p33mfqkd8wj1yhrgxzma05qyhl"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-x86-64-gnu-0.53.1
  (crate-source "windows_x86_64_gnu" "0.53.1"
                "16d4yiysmfdlsrghndr97y57gh3kljkwhfdbcs05m1jasz6l4f4w"))

(define rust-windows-x86-64-gnullvm-0.42.2
  (crate-source "windows_x86_64_gnullvm" "0.42.2"
                "18wl9r8qbsl475j39zvawlidp1bsbinliwfymr43fibdld31pm16"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-x86-64-gnullvm-0.52.6
  (crate-source "windows_x86_64_gnullvm" "0.52.6"
                "03gda7zjx1qh8k9nnlgb7m3w3s1xkysg55hkd1wjch8pqhyv5m94"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-x86-64-gnullvm-0.53.1
  (crate-source "windows_x86_64_gnullvm" "0.53.1"
                "1qbspgv4g3q0vygkg8rnql5c6z3caqv38japiynyivh75ng1gyhg"))

(define rust-windows-x86-64-msvc-0.42.2
  (crate-source "windows_x86_64_msvc" "0.42.2"
                "1w5r0q0yzx827d10dpjza2ww0j8iajqhmb54s735hhaj66imvv4s"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-x86-64-msvc-0.52.6
  (crate-source "windows_x86_64_msvc" "0.52.6"
                "1v7rb5cibyzx8vak29pdrk8nx9hycsjs4w0jgms08qk49jl6v7sq"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-x86-64-msvc-0.53.1
  (crate-source "windows_x86_64_msvc" "0.53.1"
                "0l6npq76vlq4ksn4bwsncpr8508mk0gmznm6wnhjg95d19gzzfyn"))

(define rust-winnow-0.7.15
  (crate-source "winnow" "0.7.15"
                "0i9rkl2rqpbnnxlgs20gmkj3nd0b2k8q55mjmpc2ybb84xwxjyfz"))

(define rust-winnow-1.0.4
  (crate-source "winnow" "1.0.4"
                "10fzxipa7lx16172p3aca9j60hzbqgjki2f95kqksd5qywcp7f93"))

(define rust-winsafe-0.0.19
  (crate-source "winsafe" "0.0.19"
                "0169xy9mjma8dys4m8v4x0xhw2gkbhv2v1wsbvcjl9bhnxxd2dfi"))

(define rust-wiremock-0.6.5
  (crate-source "wiremock" "0.6.5"
                "0cahz2c4lwaw8f7g5d805wlqh824fjhaw8g588akr6sxn3gixnq8"))

(define rust-wit-bindgen-0.51.0
  (crate-source "wit-bindgen" "0.51.0"
                "19fazgch8sq5cvjv3ynhhfh5d5x08jq2pkw8jfb05vbcyqcr496p"
                #:snippet '(for-each delete-file (find-files "." "\\.(a|o|wasm)$"))))

(define rust-wit-bindgen-0.57.1
  (crate-source "wit-bindgen" "0.57.1"
                "0vjk2jb593ri9k1aq4iqs2si9mrw5q46wxnn78im7hm7hx799gqy"
                #:snippet '(for-each delete-file
                                     (find-files "." "\\.(a|o|wasm)$"))))

(define rust-wit-bindgen-core-0.51.0
  (crate-source "wit-bindgen-core" "0.51.0"
                "1p2jszqsqbx8k7y8nwvxg65wqzxjm048ba5phaq8r9iy9ildwqga"))

(define rust-wit-bindgen-rust-0.51.0
  (crate-source "wit-bindgen-rust" "0.51.0"
                "08bzn5fsvkb9x9wyvyx98qglknj2075xk1n7c5jxv15jykh6didp"))

(define rust-wit-bindgen-rust-macro-0.51.0
  (crate-source "wit-bindgen-rust-macro" "0.51.0"
                "0ymizapzv2id89igxsz2n587y2hlfypf6n8kyp68x976fzyrn3qc"))

(define rust-wit-component-0.244.0
  (crate-source "wit-component" "0.244.0"
                "1clwxgsgdns3zj2fqnrjcp8y5gazwfa1k0sy5cbk0fsmx4hflrlx"
                #:snippet '(delete-file "libdl.so")))

(define rust-wit-parser-0.244.0
  (crate-source "wit-parser" "0.244.0"
                "0dm7avvdxryxd5b02l0g5h6933z1cw5z0d4wynvq2cywq55srj7c"
                #:snippet '(delete-file-recursively "tests")))

(define rust-wmi-0.18.4
  (crate-source "wmi" "0.18.4"
                "0r4b402x318i4najklxrhbq5rg9apyb68n39cvjh0xd5axfbi0bw"))

(define rust-write16-1.0.0
  (crate-source "write16" "1.0.0"
                "0dnryvrrbrnl7vvf5vb1zkmwldhjkf2n5znliviam7bm4900z2fi"))

(define rust-writeable-0.6.2
  (crate-source "writeable" "0.6.2"
                "1fg08y97n6vk7l0rnjggw3xyrii6dcqg54wqaxldrlk98zdy1pcy"))

(define rust-writeable-0.6.4
  (crate-source "writeable" "0.6.4"
                "1p3r4s4wbf3dksfpj3xyrn7id5p0f7r74mj6qx6ngjfd6cm2vn1s"))

(define rust-ws-stream-wasm-0.7.5
  (crate-source "ws_stream_wasm" "0.7.5"
                "1g3a1kkkz06kv72kbrslwxpq8f2v25hf6gj02qzyh8mdmha305vc"))

(define rust-x11rb-0.13.2
  (crate-source "x11rb" "0.13.2"
                "053lvnaw9ycbl791mgwly2hw27q6vqgzrb1y5kz1as52wmdsm4wr"))

(define rust-x11rb-protocol-0.13.2
  (crate-source "x11rb-protocol" "0.13.2"
                "1g81cznbyn522b0fbis0i44wh3adad2vhsz5pzf99waf3sbc4vza"))

(define rust-x509-cert-0.2.5
  (crate-source "x509-cert" "0.2.5"
                "155f42vm6m7phn8w7s2wmk9vli3ws45dqpk5z3jilw0a04syj08k"))

(define rust-x509-parser-0.18.1
  (crate-source "x509-parser" "0.18.1"
                "00jj31m702vxas7xs0vjn2863y7k4kp266w5q1ms0z85rrqhyfyl"))

(define rust-xet-client-1.6.0
  (crate-source "xet-client" "1.6.0"
                "1jlsv2pwbzwzjfgpz97wp5m6ab7q5l0hwh60032y78haqy6dmf63"))

(define rust-xet-core-structures-1.6.0
  (crate-source "xet-core-structures" "1.6.0"
                "169gkrqbqm1cmdcay2wa8j8g24lxw0aj3qmx9a3crp436wi3ql3k"))

(define rust-xet-data-1.6.0
  (crate-source "xet-data" "1.6.0"
                "1sw4j7a3hpzzywgmyybslp263z94rj9az1hbsg58f8gcbpn55468"))

(define rust-xet-runtime-1.6.0
  (crate-source "xet-runtime" "1.6.0"
                "0sqhbh0x4aamc02iff7v65vd0ysyhfp1nhplfv2v92nkxvan0p5g"))

(define rust-xmlparser-0.13.6
  (crate-source "xmlparser" "0.13.6"
                "1r796g21c70p983ax0j6rmhzmalg4rhx61mvd4farxdhfyvy1zk6"))

(define rust-xterm-color-1.0.2
  (crate-source "xterm-color" "1.0.2"
                "0wx6xfk4v7a6y9dwv9y520q31pnsp36kzxidkdyy99wppbcaj23h"))

(define rust-yasna-0.6.0
  (crate-source "yasna" "0.6.0"
                "10l2y33yga5f05lhppmwg67fl72dsvj46s57wb44v6rbhmg7dxmm"))

(define rust-yoke-0.8.1
  (crate-source "yoke" "0.8.1"
                "0m29dm0bf5iakxgma0bj6dbmc3b8qi9b1vaw9sa76kdqmz3fbmkj"))

(define rust-yoke-0.8.3
  (crate-source "yoke" "0.8.3"
                "1xgyj6c2lxj2bp891ynmhws87c6z7yyv2li1v0ss9di40hxf57vh"))

(define rust-yoke-derive-0.8.1
  (crate-source "yoke-derive" "0.8.1"
                "0pbyja133jnng4mrhimzdq4a0y26421g734ybgz8wsgbfhl0andn"))

(define rust-yoke-derive-0.8.2
  (crate-source "yoke-derive" "0.8.2"
                "13l5y5sz4lqm7rmyakjbh6vwgikxiql51xfff9hq2j485hk4r16y"))

(define rust-zerocopy-0.8.47
  (crate-source "zerocopy" "0.8.47"
                "11zdl3708210fsiax93qbvw8kiadg9lnzriw26xg44g35c32mfzg"))

(define rust-zerocopy-0.8.57
  (crate-source "zerocopy" "0.8.57"
                "0wr85plmrkz0nh5grbqap23l9ghqq4mq1ip4x759q23dyflh4lfk"))

(define rust-zerocopy-derive-0.8.47
  (crate-source "zerocopy-derive" "0.8.47"
                "12dbrk2w8mszdq9v01ls930bi446iyk4llggxrx8whalkckcg2qf"))

(define rust-zerocopy-derive-0.8.57
  (crate-source "zerocopy-derive" "0.8.57"
                "1g5js10p1q1d7wn6b74wjvrjznv34x5cfxpj7jj8s9a4mgsh2v0l"))

(define rust-zerofrom-0.1.6
  (crate-source "zerofrom" "0.1.6"
                "19dyky67zkjichsb7ykhv0aqws3q0jfvzww76l66c19y6gh45k2h"))

(define rust-zerofrom-0.1.8
  (crate-source "zerofrom" "0.1.8"
                "0wjjdj7gdmd0iq91gzkxl7dlv0nhkk80l4bmdpzh3a1yh48mmh0f"))

(define rust-zerofrom-derive-0.1.6
  (crate-source "zerofrom-derive" "0.1.6"
                "00l5niw7c1b0lf1vhvajpjmcnbdp2vn96jg4nmkhq2db0rp5s7np"))

(define rust-zerofrom-derive-0.1.7
  (crate-source "zerofrom-derive" "0.1.7"
                "18c4wsnznhdxx6m80piil1lbyszdiwsshgjrybqcm4b6qic22lqi"))

(define rust-zeroize-1.8.2
  (crate-source "zeroize" "1.8.2"
                "1l48zxgcv34d7kjskr610zqsm6j2b4fcr2vfh9jm9j1jgvk58wdr"))

(define rust-zeroize-1.9.0
  (crate-source "zeroize" "1.9.0"
                "0kpnij2v1ig6g2mhc0bnci0lrdfdhiq40afbc0fahajqc9jiag71"))

(define rust-zeroize-derive-1.5.0
  (crate-source "zeroize_derive" "1.5.0"
                "0a7kq8srk81pn23xqn7c9jw1jpnfy41ffn802x1zrqqgpdf6al1w"))

(define rust-zerotrie-0.2.3
  (crate-source "zerotrie" "0.2.3"
                "0lbqznlqazmrwwzslw0ci7p3pqxykrbfhq29npj0gmb2amxc2n9a"))

(define rust-zerotrie-0.2.5
  (crate-source "zerotrie" "0.2.5"
                "0gss16krjzk22m57dz5hkdjg99ibj6pa41qr68na7w1jpp1nk8jf"))

(define rust-zerovec-0.11.5
  (crate-source "zerovec" "0.11.5"
                "00m0p47k2g9mkv505hky5xh3r6ps7v8qc0dy4pspg542jj972a3c"))

(define rust-zerovec-0.11.8
  (crate-source "zerovec" "0.11.8"
                "1n3xlvyba8riys9s8awy4xp533phqycr78nbsmvdkh86g3hn815v"))

(define rust-zerovec-derive-0.11.2
  (crate-source "zerovec-derive" "0.11.2"
                "1wsig4h5j7a1scd5hrlnragnazjny9qjc44hancb6p6a76ay7p7a"))

(define rust-zerovec-derive-0.11.6
  (crate-source "zerovec-derive" "0.11.6"
                "1ni5j8v99x3fcf3l8kp64b7aq4vf8y22jshfq74xs9mxkp1nzprl"))

(define rust-zip-8.6.0
  (crate-source "zip" "8.6.0"
                "16w0aiqiymyy6kjri0aykkmh45pbk6a6ck69hxhal0hm72ssc11d"))

(define rust-zip-9.8.1
  (crate-source "zip" "9.8.1"
                "1l61cghshgmz0gfwzvs0sc0qyy1p1nkxj3nyxhbgbqs7slj4clx9"))

(define rust-zlib-rs-0.6.8
  (crate-source "zlib-rs" "0.6.8"
                "04j158293bx73kv5pj1i89ai411q7fxc9zwk3wkpqgb9gj7fas5j"))

(define rust-zmij-1.0.21
  (crate-source "zmij" "1.0.21"
                "1amb5i6gz7yjb0dnmz5y669674pqmwbj44p4yfxfv2ncgvk8x15q"))

(define rust-zmij-1.0.23
  (crate-source "zmij" "1.0.23"
                "06zwri21nnrl34rwinmvbciap8yk1mrl8qfg9pff7lgspc56sri9"))

(define rust-zopfli-0.8.3
  (crate-source "zopfli" "0.8.3"
                "0jaj5dyh3mks0805h4ldrsh5pwq4i2jc9dc9zwjm91k3gmwxhp7h"))

(define rust-zstd-0.14.4
  (crate-source "zstd" "0.14.4"
                "1cxhbv4d1zflprpnhygl11ia28phdgnpm86h981c1gr7iymj0l5d"))

(define rust-zstd-safe-8.3.0
  (crate-source "zstd-safe" "8.3.0"
                "038llicyixsf3s1hdhpvyijfbvg38r7w1kp90k0zrhkn4p6ak7js"))

(define rust-zstd-sys-2.1.3+zstd.1.5.7
  (crate-source "zstd-sys" "2.1.3+zstd.1.5.7"
                "0b85q1bjkibbnf2v05mh58kd0ys0w6vqvb4pv7cqyhjp09ns0agp"
                #:snippet '(delete-file-recursively "zstd")))

(define rust-zune-core-0.5.3
  (crate-source "zune-core" "0.5.3"
                "12v5zdwcmjwzlfz61ajchzdaab75cxasqnmwf2hq929n8vypfqym"))

(define rust-zune-inflate-0.2.54
  (crate-source "zune-inflate" "0.2.54"
                "00kg24jh3zqa3i6rg6yksnb71bch9yi1casqydl00s7nw8pk7avk"))

(define rust-zune-jpeg-0.5.15
  (crate-source "zune-jpeg" "0.5.15"
                "15kjpn6pywxlwb8w5irfd68x31wi3mb4y1da8bqh7havh5drvg17"))

(define ssss-separator 'end-of-crates)

;;;
;;; Cargo inputs.
;;;

(define-cargo-inputs
 lookup-cargo-inputs
 (goose-cli =>
        (list rust-adler2-2.0.1
              rust-aead-0.5.2
              rust-aes-0.8.4
              rust-aes-0.9.3
              rust-aes-gcm-0.10.3
              rust-agent-client-protocol-2.2.0
              rust-agent-client-protocol-derive-2.2.0
              rust-agent-client-protocol-http-2.2.0
              rust-agent-client-protocol-schema-1.9.1
              rust-ahash-0.8.12
              rust-aho-corasick-1.1.5
              rust-aligned-vec-0.6.4
              rust-alloc-no-stdlib-2.0.4
              rust-alloc-stdlib-0.2.4
              rust-allocator-api2-0.2.21
              rust-android-system-properties-0.1.6
              rust-ansi-colours-1.2.3
              rust-anstream-1.0.0
              rust-anstyle-1.0.14
              rust-anstyle-parse-1.0.0
              rust-anstyle-query-1.1.5
              rust-anstyle-wincon-3.0.11
              rust-anyhow-1.0.104
              rust-approx-0.5.1
              rust-arbitrary-1.5.0
              rust-arboard-3.7.0
              rust-arc-swap-1.9.2
              rust-arrayvec-0.7.8
              rust-askama-0.16.1
              rust-askama-derive-0.16.1
              rust-askama-macros-0.16.1
              rust-askama-parser-0.16.1
              rust-asn1-rs-0.7.2
              rust-asn1-rs-derive-0.6.0
              rust-asn1-rs-impl-0.2.0
              rust-assert-json-diff-2.0.2
              rust-async-channel-2.5.0
              rust-async-compression-0.4.47
              rust-async-io-2.6.0
              rust-async-io-stream-0.3.3
              rust-async-lock-3.4.2
              rust-async-process-2.5.0
              rust-async-signal-0.2.14
              rust-async-stream-0.3.6
              rust-async-stream-impl-0.3.6
              rust-async-task-4.7.1
              rust-async-trait-0.1.92
              rust-async-tungstenite-0.32.1
              rust-atoi-2.0.0
              rust-atomic-waker-1.1.2
              rust-audio-codec-algorithms-0.8.1
              rust-audioadapter-5.0.0
              rust-audioadapter-buffers-5.2.0
              rust-audioadapter-sample-5.2.0
              rust-autocfg-1.5.1
              rust-aws-config-1.12.0
              rust-aws-credential-types-1.3.0
              rust-aws-lc-rs-1.19.0
              rust-aws-lc-sys-0.47.0
              rust-aws-runtime-1.9.2
              rust-aws-sdk-bedrockruntime-1.143.0
              rust-aws-sdk-sagemakerruntime-1.113.0
              rust-aws-sdk-sso-1.109.0
              rust-aws-sdk-ssooidc-1.111.0
              rust-aws-sdk-sts-1.114.0
              rust-aws-sigv4-1.5.1
              rust-aws-smithy-async-1.3.0
              rust-aws-smithy-eventstream-0.61.2
              rust-aws-smithy-http-0.64.0
              rust-aws-smithy-json-0.63.0
              rust-aws-smithy-observability-0.3.0
              rust-aws-smithy-query-0.62.0
              rust-aws-smithy-runtime-1.14.0
              rust-aws-smithy-runtime-api-1.19.0
              rust-aws-smithy-runtime-api-macros-1.1.0
              rust-aws-smithy-schema-0.2.0
              rust-aws-smithy-types-1.9.4
              rust-aws-smithy-xml-0.62.0
              rust-aws-types-1.6.0
              rust-axum-0.8.9
              rust-axum-core-0.5.6
              rust-axum-macros-0.5.1
              rust-axum-server-0.9.2
              rust-backon-1.6.0
              rust-base16ct-1.0.0
              rust-base64-0.13.1
              rust-base64-0.22.1
              rust-base64-0.23.1
              rust-base64-simd-0.8.0
              rust-base64ct-1.8.3
              rust-basic-toml-0.1.10
              rust-bat-0.26.1
              rust-bincode-1.3.3
              rust-bindgen-0.72.1
              rust-bit-field-0.10.3
              rust-bit-set-0.8.0
              rust-bit-vec-0.8.0
              rust-bit-vec-0.9.1
              rust-bitflags-1.3.2
              rust-bitflags-2.13.2
              rust-blake3-1.8.7
              rust-block-buffer-0.10.4
              rust-block-buffer-0.12.1
              rust-block-padding-0.4.2
              rust-block2-0.6.2
              rust-blocking-1.7.0
              rust-boa-ast-0.22.0
              rust-boa-engine-0.22.0
              rust-boa-gc-0.22.0
              rust-boa-interner-0.22.0
              rust-boa-macros-0.22.0
              rust-boa-parser-0.22.0
              rust-boa-string-0.22.0
              rust-bon-3.10.1
              rust-bon-macros-3.10.1
              rust-borrow-or-share-0.2.4
              rust-brotli-8.0.4
              rust-brotli-decompressor-5.0.3
              rust-bs58-0.5.1
              rust-bstr-1.13.1
              rust-bumpalo-3.20.3
              rust-bytecount-0.6.9
              rust-bytemuck-1.25.2
              rust-bytemuck-derive-1.12.1
              rust-byteorder-1.5.0
              rust-byteorder-lite-0.1.0
              rust-bytes-1.12.2
              rust-bytes-utils-0.1.4
              rust-bytesize-1.3.3
              rust-bzip2-0.6.1
              rust-camino-1.2.6
              rust-candle-core-0.11.1
              rust-candle-kernels-0.11.1
              rust-candle-metal-kernels-0.11.1
              rust-candle-nn-0.11.1
              rust-candle-transformers-0.11.1
              rust-cargo-metadata-0.23.1
              rust-cargo-platform-0.3.3
              rust-cast-0.3.0
              rust-castaway-0.2.4
              rust-cbc-0.2.1
              rust-cc-1.4.6
              rust-cesu8-1.1.0
              rust-cexpr-0.6.0
              rust-cfb-0.14.0
              rust-cfg-aliases-0.2.2
              rust-cfg-if-1.0.4
              rust-chacha20-0.10.2
              rust-chrono-0.4.45
              rust-chrono-tz-0.10.4
              rust-cipher-0.4.4
              rust-cipher-0.5.2
              rust-clang-sys-1.9.1
              rust-clap-4.6.9
              rust-clap-builder-4.6.7
              rust-clap-complete-4.6.12
              rust-clap-complete-nushell-4.6.3
              rust-clap-derive-4.6.9
              rust-clap-lex-1.1.1
              rust-clap-mangen-0.3.4
              rust-cliclack-0.5.7
              rust-clipboard-win-5.4.3
              rust-clircle-0.6.1
              rust-cmake-0.1.58
              rust-cmov-0.5.4
              rust-cms-0.2.3
              rust-cobs-0.3.0
              rust-color-quant-1.1.0
              rust-colorchoice-1.0.5
              rust-colored-3.1.1
              rust-combine-4.6.8
              rust-comfy-table-8.0.1
              rust-compact-str-0.9.1
              rust-compression-codecs-0.4.42
              rust-compression-core-0.4.33
              rust-concurrent-queue-2.5.0
              rust-console-0.16.6
              rust-const-oid-0.10.2
              rust-const-oid-0.9.6
              rust-const-panic-0.2.17
              rust-const-str-1.1.0
              rust-constant-time-eq-0.4.2
              rust-constant-time-eq-0.6.1
              rust-content-inspector-0.2.4
              rust-convert-case-0.10.0
              rust-cookie-0.18.3
              rust-cookie-store-0.22.1
              rust-cordyceps-0.3.5
              rust-core-detect-1.0.0
              rust-core-foundation-0.10.1
              rust-core-foundation-0.9.4
              rust-core-foundation-sys-0.8.7
              rust-countio-0.3.0
              rust-cow-utils-0.1.3
              rust-cpubits-0.1.1
              rust-cpufeatures-0.2.17
              rust-cpufeatures-0.3.1
              rust-crc-3.4.0
              rust-crc-catalog-2.5.0
              rust-crc32fast-1.5.2
              rust-croner-3.0.1
              rust-crossbeam-channel-0.5.17
              rust-crossbeam-deque-0.8.8
              rust-crossbeam-epoch-0.9.21
              rust-crossbeam-queue-0.3.14
              rust-crossbeam-utils-0.8.23
              rust-crossterm-0.29.0
              rust-crossterm-winapi-0.9.1
              rust-crunchy-0.2.4
              rust-crypto-common-0.1.7
              rust-crypto-common-0.2.2
              rust-ctor-1.0.14
              rust-ctr-0.9.2
              rust-ctutils-0.4.6
              rust-cudaforge-0.1.6.e7c1967
              rust-cudarc-0.19.10
              rust-curve25519-dalek-5.1.0
              rust-curve25519-dalek-derive-0.1.1
              rust-daachorse-3.0.3
              rust-darling-0.20.11
              rust-darling-0.23.0
              rust-darling-0.24.1
              rust-darling-core-0.20.11
              rust-darling-core-0.23.0
              rust-darling-core-0.24.1
              rust-darling-macro-0.20.11
              rust-darling-macro-0.23.0
              rust-darling-macro-0.24.1
              rust-dary-heap-0.3.9
              rust-dashmap-6.2.1
              rust-data-encoding-2.11.1
              rust-data-encoding-macro-0.1.21
              rust-data-encoding-macro-internal-0.1.19
              rust-dbus-0.9.12
              rust-dbus-secret-service-4.1.0
              rust-deadpool-0.12.3
              rust-deadpool-runtime-0.1.4
              rust-defmt-1.1.1
              rust-defmt-macros-1.1.1
              rust-defmt-parser-1.0.0
              rust-der-0.7.10
              rust-der-0.8.2
              rust-der-derive-0.7.3
              rust-der-parser-10.0.0
              rust-deranged-0.5.8
              rust-derive-arbitrary-1.5.0
              rust-derive-builder-0.20.2
              rust-derive-builder-core-0.20.2
              rust-derive-builder-macro-0.20.2
              rust-derive-more-2.1.1
              rust-derive-more-impl-2.1.1
              rust-derive-new-0.7.0
              rust-diatomic-waker-0.2.3
              rust-digest-0.10.7
              rust-digest-0.11.3
              rust-dirs-6.0.0
              rust-dirs-7.0.0
              rust-dirs-sys-0.5.0
              rust-dispatch2-0.3.1
              rust-displaydoc-0.2.7
              rust-dlopen2-0.8.2
              rust-document-features-0.2.12
              rust-docx-rs-0.4.22
              rust-dotenvy-0.15.7
              rust-downcast-0.11.0
              rust-dtor-1.0.7
              rust-dunce-1.0.5
              rust-dyn-clone-1.0.20
              rust-dyn-stack-0.13.2
              rust-dyn-stack-macros-0.1.3
              rust-dynify-0.1.2
              rust-dynify-macros-0.1.2
              rust-ecb-0.2.1
              rust-ed25519-3.0.0
              rust-ed25519-dalek-3.0.0
              rust-either-1.18.0
              rust-email-address-0.2.9
              rust-embedded-io-0.4.0
              rust-embedded-io-0.6.1
              rust-encode-unicode-1.0.0
              rust-encoding-rs-0.8.44
              rust-endian-type-0.2.0
              rust-enum-as-inner-0.6.1
              rust-enum-assoc-1.4.1
              rust-enumflags2-0.7.12
              rust-enumflags2-derive-0.7.12
              rust-env-home-0.1.0
              rust-env-lock-1.0.2
              rust-equator-0.4.2
              rust-equator-macro-0.4.2
              rust-equivalent-1.0.2
              rust-errno-0.3.14
              rust-error-code-3.4.0
              rust-esaxx-rs-0.1.10
              rust-etcetera-0.11.0
              rust-event-listener-5.4.2
              rust-event-listener-strategy-0.5.4
              rust-exr-1.74.2
              rust-extended-0.1.0
              rust-fancy-regex-0.17.0
              rust-fancy-regex-0.18.0
              rust-fancy-regex-0.19.2
              rust-fancy-regex-0.20.2
              rust-fast-float2-0.2.4
              rust-fastrand-2.5.0
              rust-fax-0.2.7
              rust-fdeflate-0.3.7
              rust-fiat-crypto-0.3.0
              rust-filedescriptor-0.8.3
              rust-filetime-0.2.29
              rust-find-cuda-helper-0.2.0
              rust-find-msvc-tools-0.1.12
              rust-fixedbitset-0.5.7
              rust-flagset-0.4.7
              rust-flate2-1.1.11
              rust-float8-0.7.0
              rust-fluent-uri-0.4.1
              rust-flume-0.12.0
              rust-fnv-1.0.7
              rust-foldhash-0.2.0
              rust-foreign-types-0.3.2
              rust-foreign-types-shared-0.1.1
              rust-form-urlencoded-1.2.3
              rust-fraction-0.17.0
              rust-fragile-2.1.0
              rust-fs-err-3.3.2
              rust-fs-extra-1.3.0
              rust-fs2-0.4.3
              rust-futures-0.3.34
              rust-futures-buffered-0.2.13
              rust-futures-channel-0.3.34
              rust-futures-concurrency-7.7.1
              rust-futures-core-0.3.34
              rust-futures-executor-0.3.34
              rust-futures-intrusive-0.5.0
              rust-futures-io-0.3.34
              rust-futures-lite-2.6.1
              rust-futures-macro-0.3.34
              rust-futures-sink-0.3.34
              rust-futures-task-0.3.34
              rust-futures-util-0.3.34
              rust-gearhash-0.1.4
              rust-gemm-0.19.0
              rust-gemm-c32-0.19.0
              rust-gemm-c64-0.19.0
              rust-gemm-common-0.19.0
              rust-gemm-f16-0.19.0
              rust-gemm-f32-0.19.0
              rust-gemm-f64-0.19.0
              rust-generator-0.8.9
              rust-generic-array-0.14.7
              rust-gethostname-1.1.0
              rust-getrandom-0.2.17
              rust-getrandom-0.3.4
              rust-getrandom-0.4.3
              rust-ghash-0.5.1
              rust-gif-0.13.3
              rust-gif-0.14.2
              rust-git-version-0.3.9
              rust-git-version-macro-0.3.9
              rust-glob-0.3.4
              rust-globset-0.4.20
              rust-gloo-timers-0.3.0
              rust-gloo-timers-0.4.1
              rust-goblin-0.8.2
              rust-h2-0.4.19
              rust-half-2.7.1
              rust-hashbrown-0.12.3
              rust-hashbrown-0.14.5
              rust-hashbrown-0.16.1
              rust-hashbrown-0.17.1
              rust-hashlink-0.11.1
              rust-heapify-0.2.0
              rust-heck-0.5.0
              rust-hermit-abi-0.5.3
              rust-hex-0.4.3
              rust-hf-hub-1.0.0
              rust-hf-xet-1.6.0
              rust-hkdf-0.13.0
              rust-hmac-0.13.0
              rust-home-0.5.12
              rust-html5gum-0.8.4
              rust-http-0.2.12
              rust-http-1.5.0
              rust-http-body-0.4.6
              rust-http-body-1.1.0
              rust-http-body-util-0.1.5
              rust-httparse-1.10.1
              rust-httpdate-1.0.3
              rust-humantime-2.4.0
              rust-hybrid-array-0.4.15
              rust-hyper-1.11.1
              rust-hyper-rustls-0.27.9
              rust-hyper-tls-0.6.0
              rust-hyper-util-0.1.20
              rust-iana-time-zone-0.1.65
              rust-iana-time-zone-haiku-0.1.2
              rust-icu-collections-2.3.0
              rust-icu-locale-core-2.3.0
              rust-icu-normalizer-2.3.0
              rust-icu-normalizer-data-2.3.0
              rust-icu-properties-2.3.0
              rust-icu-properties-data-2.3.0
              rust-icu-provider-2.3.1
              rust-ident-case-1.0.1
              rust-identity-hash-0.1.0
              rust-idna-1.1.0
              rust-idna-adapter-1.2.1
              rust-ignore-0.4.34
              rust-image-0.24.9
              rust-image-0.25.10
              rust-imagesize-0.14.0
              rust-include-dir-0.7.4
              rust-include-dir-macros-0.7.4
              rust-indexmap-1.9.3
              rust-indexmap-2.14.2
              rust-indicatif-0.18.6
              rust-indoc-2.0.8
              rust-inout-0.1.4
              rust-inout-0.2.2
              rust-insta-1.49.0
              rust-intrusive-collections-0.10.3
              rust-ipconfig-0.3.4
              rust-ipnet-2.12.2
              rust-iroh-1.5.0
              rust-iroh-base-1.5.0
              rust-iroh-dns-1.5.0
              rust-iroh-metrics-1.0.2
              rust-iroh-metrics-derive-1.0.1
              rust-iroh-relay-1.5.0
              rust-is-docker-0.2.0
              rust-is-terminal-polyfill-1.70.2
              rust-is-wsl-0.4.0
              rust-itertools-0.13.0
              rust-itertools-0.14.0
              rust-itertools-0.15.0
              rust-itoa-1.0.18
              rust-jetscii-0.5.3
              rust-jiff-0.2.37
              rust-jiff-core-0.1.1
              rust-jiff-static-0.2.37
              rust-jiff-tzdb-0.1.8
              rust-jiff-tzdb-platform-0.1.3
              rust-jni-0.21.1
              rust-jni-0.22.4
              rust-jni-macros-0.22.4
              rust-jni-sys-0.3.1
              rust-jni-sys-0.4.1
              rust-jni-sys-macros-0.4.1
              rust-jobserver-0.1.35
              rust-jpeg-decoder-0.3.2
              rust-js-sys-0.3.105
              rust-jsonschema-0.62.0
              rust-jsonschema-regex-0.62.0
              rust-jsonschema-value-0.62.0
              rust-keyring-3.6.3
              rust-konst-0.4.3
              rust-konst-proc-macros-0.4.1
              rust-lazy-static-1.5.0
              rust-lebe-0.5.3
              rust-libbz2-rs-sys-0.2.5
              rust-libc-0.2.191
              rust-libdbus-sys-0.2.7
              rust-libloading-0.8.9
              rust-libloading-0.9.0
              rust-libm-0.2.16
              rust-libredox-0.1.24
              rust-libsqlite3-sys-0.40.0
              rust-link-section-0.19.4
              rust-linktime-proc-macro-0.2.3
              rust-linux-raw-sys-0.12.1
              rust-litemap-0.8.3
              rust-litrs-1.0.0
              rust-llama-cpp-2-0.1.146
              rust-llama-cpp-sys-2-0.1.146
              rust-lock-api-0.4.14
              rust-log-0.4.34
              rust-loom-0.7.2
              rust-lopdf-0.47.0
              rust-lru-0.18.5
              rust-lru-0.19.2
              rust-lru-slab-0.1.3
              rust-lz4-flex-0.13.1
              rust-mac-addr-0.3.0
              rust-mach-sys-0.5.4
              rust-macro-rules-attribute-0.2.3
              rust-macro-rules-attribute-proc-macro-0.2.3
              rust-matchers-0.2.0
              rust-matchit-0.8.4
              rust-md-5-0.11.0
              rust-memchr-2.8.3
              rust-memmap2-0.9.11
              rust-memo-map-0.3.4
              rust-micromap-0.3.0
              rust-mime-0.3.17
              rust-mime-guess-2.0.5
              rust-minicov-0.3.8
              rust-minijinja-2.24.0
              rust-minijinja-contrib-2.24.0
              rust-minimal-lexical-0.2.1
              rust-miniz-oxide-0.8.9
              rust-miniz-oxide-0.9.1
              rust-mio-1.2.3
              rust-mockall-0.15.0
              rust-mockall-derive-0.15.0
              rust-monostate-0.1.18
              rust-monostate-impl-0.1.18
              rust-more-asserts-0.3.1
              rust-moxcms-0.8.1
              rust-multiversion-no-op-1.0.0
              rust-n0-dns-resolver-0.1.0
              rust-n0-error-1.0.1
              rust-n0-error-macros-1.0.1
              rust-n0-future-0.3.2
              rust-n0-watcher-1.0.0
              rust-nanoid-0.5.0
              rust-native-tls-0.2.18
              rust-ndk-context-0.1.1
              rust-netdev-0.47.0
              rust-netlink-packet-core-0.9.0
              rust-netlink-packet-route-0.33.0
              rust-netlink-proto-0.13.0
              rust-netlink-sys-0.9.0
              rust-netwatch-0.20.2
              rust-nibble-vec-0.1.0
              rust-nix-0.31.3
              rust-nom-7.1.3
              rust-nom-8.0.0
              rust-noq-1.5.0
              rust-noq-proto-1.5.0
              rust-noq-udp-1.5.0
              rust-ntapi-0.4.3
              rust-nu-ansi-term-0.50.3
              rust-num-0.4.3
              rust-num-bigint-0.4.8
              rust-num-bigint-0.5.1
              rust-num-cmp-0.1.0
              rust-num-complex-0.4.6
              rust-num-conv-0.2.2
              rust-num-cpus-1.17.0
              rust-num-derive-0.4.2
              rust-num-enum-0.7.6
              rust-num-enum-derive-0.7.6
              rust-num-integer-0.1.47
              rust-num-iter-0.1.46
              rust-num-rational-0.4.2
              rust-num-threads-0.1.7
              rust-num-traits-0.2.19
              rust-oauth2-5.0.0
              rust-objc2-0.6.4
              rust-objc2-app-kit-0.3.2
              rust-objc2-core-foundation-0.3.2
              rust-objc2-core-graphics-0.3.2
              rust-objc2-encode-4.1.0
              rust-objc2-foundation-0.3.2
              rust-objc2-io-kit-0.3.2
              rust-objc2-io-surface-0.3.2
              rust-objc2-metal-0.3.2
              rust-objc2-security-0.3.2
              rust-objc2-system-configuration-0.3.2
              rust-oid-registry-0.8.1
              rust-once-cell-1.21.4
              rust-once-cell-polyfill-1.70.2
              rust-oneshot-0.1.13
              rust-oneshot-0.2.1
              rust-onig-6.5.3
              rust-onig-sys-69.9.3
              rust-oorandom-11.1.5
              rust-opaque-debug-0.3.1
              rust-open-5.4.5
              rust-openssl-0.10.82
              rust-openssl-macros-0.1.1
              rust-openssl-probe-0.2.1
              rust-openssl-src-300.6.1+3.6.3
              rust-openssl-sys-0.9.118
              rust-opentelemetry-0.33.1
              rust-opentelemetry-appender-tracing-0.33.1
              rust-opentelemetry-http-0.33.1
              rust-opentelemetry-otlp-0.33.1
              rust-opentelemetry-proto-0.33.1
              rust-opentelemetry-sdk-0.33.1
              rust-opentelemetry-stdout-0.33.1
              rust-option-ext-0.2.0
              rust-os-str-bytes-6.6.1
              rust-outref-0.5.2
              rust-papaya-0.2.5
              rust-parking-2.2.1
              rust-parking-lot-0.12.5
              rust-parking-lot-core-0.9.12
              rust-paste-1.0.15
              rust-pastey-0.2.3
              rust-path-abs-0.5.1
              rust-pathdiff-0.2.3
              rust-pem-4.0.0
              rust-pem-rfc7468-0.7.0
              rust-pem-rfc7468-1.0.0
              rust-percent-encoding-2.3.2
              rust-pharos-0.5.3
              rust-phf-0.12.1
              rust-phf-0.14.0
              rust-phf-generator-0.14.0
              rust-phf-macros-0.14.0
              rust-phf-shared-0.12.1
              rust-phf-shared-0.14.0
              rust-pin-project-1.1.13
              rust-pin-project-internal-1.1.13
              rust-pin-project-lite-0.2.19
              rust-pin-utils-0.1.0
              rust-piper-0.2.5
              rust-pkcs8-0.11.0
              rust-pkg-config-0.3.34
              rust-plain-0.2.3
              rust-plist-1.10.1
              rust-png-0.17.16
              rust-png-0.18.1
              rust-polling-3.11.0
              rust-polyval-0.6.2
              rust-portable-atomic-1.15.0
              rust-portable-atomic-util-0.2.8
              rust-postcard-1.1.3
              rust-postcard-derive-0.2.2
              rust-potential-utf-0.1.6
              rust-powerfmt-0.2.0
              rust-ppv-lite86-0.2.21
              rust-predicates-3.1.4
              rust-predicates-core-1.0.10
              rust-predicates-tree-1.0.13
              rust-prettyplease-0.2.37
              rust-prettyplease-0.3.0
              rust-proc-macro-crate-3.5.0
              rust-proc-macro2-1.0.107
              rust-process-wrap-10.0.0
              rust-process-wrap-9.1.0
              rust-prost-0.14.4
              rust-prost-derive-0.14.4
              rust-psl-2.1.276
              rust-psl-types-2.0.11
              rust-publicsuffix-2.3.0
              rust-pulldown-cmark-0.13.6
              rust-pulp-0.22.3
              rust-pulp-wasm-simd-flag-0.1.1
              rust-pxfm-0.1.30
              rust-qrcode-0.15.0
              rust-quick-error-2.0.1
              rust-quick-xml-0.41.0
              rust-quick-xml-0.42.0
              rust-quinn-0.11.12
              rust-quinn-proto-0.11.18
              rust-quinn-udp-0.5.15
              rust-quote-1.0.47
              rust-r-efi-5.3.0
              rust-r-efi-6.0.0
              rust-radix-trie-0.3.0
              rust-rand-0.10.4
              rust-rand-0.8.8
              rust-rand-0.9.5
              rust-rand-chacha-0.3.1
              rust-rand-chacha-0.9.0
              rust-rand-core-0.10.1
              rust-rand-core-0.6.4
              rust-rand-core-0.9.5
              rust-rand-distr-0.5.1
              rust-rand-pcg-0.10.2
              rust-rangemap-1.8.0
              rust-raw-cpuid-11.6.0
              rust-rayon-1.12.0
              rust-rayon-cond-0.4.0
              rust-rayon-core-1.13.0
              rust-rcgen-0.14.10
              rust-reborrow-0.5.5
              rust-redb-3.1.3
              rust-redox-syscall-0.5.18
              rust-redox-users-0.5.2
              rust-ref-cast-1.0.27
              rust-ref-cast-impl-1.0.27
              rust-referencing-0.62.0
              rust-regex-1.13.2
              rust-regex-automata-0.4.19
              rust-regex-lite-0.1.9
              rust-regex-syntax-0.8.12
              rust-regress-0.12.0
              rust-reloadable-core-0.1.0
              rust-reloadable-state-0.1.0
              rust-reqwest-0.13.5
              rust-reqwest-middleware-0.5.2
              rust-reqwest-websocket-0.6.0
              rust-rgb-0.8.53
              rust-ring-0.17.14
              rust-rmcp-3.11.0
              rust-rmcp-macros-3.11.0
              rust-roff-1.1.1
              rust-rubato-5.1.0
              rust-rustc-hash-2.1.3
              rust-rustc-version-0.4.1
              rust-rusticata-macros-4.1.0
              rust-rustix-1.1.4
              rust-rustls-0.23.48
              rust-rustls-cert-file-reader-0.4.2
              rust-rustls-cert-read-0.3.0
              rust-rustls-cert-reloadable-resolver-0.7.1
              rust-rustls-native-certs-0.8.4
              rust-rustls-pki-types-1.15.1
              rust-rustls-platform-verifier-0.7.0
              rust-rustls-platform-verifier-android-0.1.1
              rust-rustls-webpki-0.103.16
              rust-rustversion-1.0.23
              rust-rustyline-19.0.0
              rust-ryu-1.0.23
              rust-ryu-js-1.0.3
              rust-safe-transmute-0.11.3
              rust-safemlx-0.1.3
              rust-safemlx-internal-macros-0.1.1
              rust-safemlx-lm-0.4.1
              rust-safemlx-lm-utils-0.1.4
              rust-safemlx-macros-0.1.1
              rust-safemlx-sys-0.1.3
              rust-safetensors-0.8.0
              rust-same-file-1.0.6
              rust-schannel-0.1.29
              rust-schemars-0.9.0
              rust-schemars-1.2.3
              rust-schemars-derive-1.2.3
              rust-scoped-tls-1.0.1
              rust-scopeguard-1.2.0
              rust-scroll-0.12.0
              rust-scroll-derive-0.12.1
              rust-sec1-0.8.1
              rust-security-framework-2.11.1
              rust-security-framework-3.7.0
              rust-security-framework-sys-2.17.0
              rust-seize-0.5.1
              rust-semver-1.0.28
              rust-send-wrapper-0.6.0
              rust-seq-macro-0.3.6
              rust-serde-1.0.230
              rust-serde-bytes-0.11.19
              rust-serde-core-1.0.230
              rust-serde-derive-1.0.230
              rust-serde-derive-internals-0.30.0
              rust-serde-json-1.0.157
              rust-serde-json-canonicalizer-0.4.1
              rust-serde-path-to-error-0.1.20
              rust-serde-plain-1.0.2
              rust-serde-repr-0.1.21
              rust-serde-spanned-1.1.1
              rust-serde-urlencoded-0.7.1
              rust-serde-with-3.23.0
              rust-serde-with-macros-3.23.0
              rust-serde-yaml-0.9.34+deprecated
              rust-serdect-0.4.3
              rust-serial-test-4.0.1
              rust-serial-test-derive-4.0.1
              rust-sha1-0.10.7
              rust-sha1-0.11.0
              rust-sha1-smol-1.0.1
              rust-sha2-0.10.9
              rust-sha2-0.11.1
              rust-sharded-slab-0.1.7
              rust-shell-words-1.1.1
              rust-shellexpand-3.1.2
              rust-shlex-1.3.0
              rust-shlex-2.0.1
              rust-signal-hook-0.3.18
              rust-signal-hook-mio-0.2.5
              rust-signal-hook-registry-1.4.8
              rust-signature-3.0.0
              rust-sigstore-bundle-0.16.0
              rust-sigstore-crypto-0.16.0
              rust-sigstore-merkle-0.16.0
              rust-sigstore-rekor-0.16.0
              rust-sigstore-trust-root-0.16.0
              rust-sigstore-tsa-0.16.0
              rust-sigstore-tuf-0.16.0
              rust-sigstore-types-0.16.0
              rust-sigstore-verify-0.16.0
              rust-simd-adler32-0.3.10
              rust-simd-cesu8-1.2.0
              rust-simdutf8-0.1.5
              rust-similar-2.7.0
              rust-simple-dns-0.12.0
              rust-simple-dns-0.13.1
              rust-siphasher-1.0.3
              rust-slab-0.4.12
              rust-small-btree-0.1.0
              rust-smallvec-1.16.1
              rust-smawk-0.3.3
              rust-smithy-transport-reqwest-0.1.0
              rust-snap-1.1.2
              rust-socket2-0.6.5
              rust-sorted-index-buffer-0.2.1
              rust-spez-0.1.2
              rust-spin-0.10.1
              rust-spin-0.9.9
              rust-spki-0.7.3
              rust-spki-0.8.0
              rust-spm-precompiled-0.1.4
              rust-sqlx-0.9.1
              rust-sqlx-core-0.9.1
              rust-sqlx-macros-0.9.1
              rust-sqlx-macros-core-0.9.1
              rust-sqlx-mysql-0.9.1
              rust-sqlx-postgres-0.9.1
              rust-sqlx-sqlite-0.9.1
              rust-sse-stream-0.2.6
              rust-stable-deref-trait-1.2.1
              rust-static-assertions-1.1.0
              rust-statrs-0.18.0
              rust-std-prelude-0.2.12
              rust-streaming-iterator-0.1.9
              rust-stringprep-0.1.5
              rust-strsim-0.11.1
              rust-strum-0.27.2
              rust-strum-0.28.0
              rust-strum-macros-0.27.2
              rust-strum-macros-0.28.0
              rust-subtle-2.6.1
              rust-symlink-0.1.0
              rust-symphonia-0.6.1
              rust-symphonia-bundle-mp3-0.6.1
              rust-symphonia-codec-aac-0.6.1
              rust-symphonia-codec-adpcm-0.6.1
              rust-symphonia-codec-alac-0.6.1
              rust-symphonia-codec-pcm-0.6.1
              rust-symphonia-codec-vorbis-0.6.1
              rust-symphonia-common-0.6.1
              rust-symphonia-core-0.6.1
              rust-symphonia-format-isomp4-0.6.1
              rust-symphonia-format-mkv-0.6.1
              rust-symphonia-format-riff-0.6.1
              rust-symphonia-metadata-0.6.1
              rust-syn-2.0.119
              rust-syn-3.0.10
              rust-sync-wrapper-1.0.2
              rust-synstructure-0.13.2
              rust-synstructure-0.14.0
              rust-syntect-5.3.0
              rust-sys-info-0.9.1
              rust-sysctl-0.6.0
              rust-sysinfo-0.38.4
              rust-system-configuration-0.7.0
              rust-system-configuration-0.8.0
              rust-system-configuration-sys-0.6.0
              rust-tag-ptr-0.1.0
              rust-tap-1.0.1
              rust-tar-0.4.46
              rust-tempfile-3.27.0
              rust-terminal-colorsaurus-1.0.3
              rust-terminal-trx-0.2.6
              rust-termtree-0.5.1
              rust-test-case-3.4.1
              rust-test-case-core-3.4.1
              rust-test-case-macros-3.4.1
              rust-textwrap-0.16.2
              rust-thin-vec-0.2.21
              rust-thiserror-1.0.69
              rust-thiserror-2.0.21
              rust-thiserror-impl-1.0.69
              rust-thiserror-impl-2.0.21
              rust-thousands-0.2.0
              rust-thread-local-1.1.10
              rust-tiff-0.11.3
              rust-tiff-0.9.1
              rust-tiktoken-rs-0.12.1
              rust-time-0.3.55
              rust-time-core-0.1.9
              rust-time-macros-0.2.32
              rust-tinystr-0.8.4
              rust-tinyvec-1.13.3
              rust-tls-codec-0.4.2
              rust-tls-codec-derive-0.4.2
              rust-tokenizers-0.23.2
              rust-tokio-1.54.1
              rust-tokio-cron-scheduler-0.15.1
              rust-tokio-macros-2.7.2
              rust-tokio-native-tls-0.3.1
              rust-tokio-openssl-0.6.5
              rust-tokio-retry-0.3.2
              rust-tokio-rustls-0.26.6
              rust-tokio-rustls-acme-0.10.0
              rust-tokio-stream-0.1.19
              rust-tokio-tungstenite-0.28.0
              rust-tokio-tungstenite-0.29.0
              rust-tokio-util-0.7.20
              rust-tokio-websockets-0.13.3
              rust-tokio-with-wasm-0.8.8
              rust-tokio-with-wasm-proc-0.8.8
              rust-toml-0.9.12+spec-1.1.0
              rust-toml-1.1.6+spec-1.1.0
              rust-toml-datetime-0.7.5+spec-1.1.0
              rust-toml-datetime-1.1.1+spec-1.1.0
              rust-toml-edit-0.25.15+spec-1.1.0
              rust-toml-parser-1.1.3+spec-1.1.0
              rust-toml-writer-1.1.2+spec-1.1.0
              rust-tower-0.5.3
              rust-tower-http-0.6.11
              rust-tower-http-0.7.1
              rust-tower-layer-0.3.3
              rust-tower-service-0.3.3
              rust-tracing-0.1.44
              rust-tracing-appender-0.2.5
              rust-tracing-attributes-0.1.31
              rust-tracing-core-0.1.36
              rust-tracing-futures-0.2.5
              rust-tracing-log-0.2.0
              rust-tracing-opentelemetry-0.34.0
              rust-tracing-serde-0.2.0
              rust-tracing-subscriber-0.3.23
              rust-tree-sitter-0.27.2
              rust-tree-sitter-go-0.25.0
              rust-tree-sitter-java-0.23.5
              rust-tree-sitter-javascript-0.25.0
              rust-tree-sitter-kotlin-ng-1.1.0
              rust-tree-sitter-language-0.1.9
              rust-tree-sitter-python-0.25.0
              rust-tree-sitter-ruby-0.23.1
              rust-tree-sitter-rust-0.24.2
              rust-tree-sitter-swift-0.7.4
              rust-tree-sitter-typescript-0.23.2
              rust-try-lock-0.2.5
              rust-tungstenite-0.28.0
              rust-tungstenite-0.29.0
              rust-twox-hash-2.1.0
              rust-typed-path-0.12.3
              rust-typed-path-0.13.0
              rust-typenum-1.20.1
              rust-typewit-1.15.2
              rust-umya-spreadsheet-3.1.1
              rust-unicase-2.9.0
              rust-unicode-bidi-0.3.18
              rust-unicode-categories-0.1.1
              rust-unicode-general-category-1.1.0
              rust-unicode-ident-1.0.24
              rust-unicode-linebreak-0.1.5
              rust-unicode-normalization-0.1.26
              rust-unicode-normalization-alignments-0.1.12
              rust-unicode-properties-0.1.4
              rust-unicode-segmentation-1.13.3
              rust-unicode-width-0.2.2
              rust-unicode-xid-0.2.6
              rust-uniffi-0.32.2
              rust-uniffi-bindgen-0.32.2
              rust-uniffi-core-0.32.2
              rust-uniffi-internal-macros-0.32.2
              rust-uniffi-macros-0.32.2
              rust-uniffi-meta-0.32.2
              rust-uniffi-pipeline-0.32.2
              rust-uniffi-udl-0.32.2
              rust-unit-prefix-0.5.2
              rust-universal-hash-0.5.1
              rust-unsafe-libyaml-0.2.11
              rust-untrusted-0.7.1
              rust-untrusted-0.9.0
              rust-url-2.5.9
              rust-urlencoding-2.1.3
              rust-utf-8-0.7.6
              rust-utf16-iter-1.0.5
              rust-utf8-iter-1.0.4
              rust-utf8parse-0.2.2
              rust-uuid-1.29.3
              rust-uuid-simd-0.8.0
              rust-v-escape-base-1.0.0
              rust-v-htmlescape-1.0.0
              rust-valuable-0.1.1
              rust-vcpkg-0.2.15
              rust-version-check-0.9.5
              rust-visibility-0.1.1
              rust-vsimd-0.8.0
              rust-walkdir-2.5.0
              rust-want-0.3.1
              rust-wasi-0.11.1+wasi-snapshot-preview1
              rust-wasi-0.14.7+wasi-0.2.4
              rust-wasip2-1.0.4+wasi-0.2.12
              rust-wasite-1.0.2
              rust-wasm-bindgen-0.2.128
              rust-wasm-bindgen-futures-0.4.78
              rust-wasm-bindgen-macro-0.2.128
              rust-wasm-bindgen-macro-support-0.2.128
              rust-wasm-bindgen-shared-0.2.128
              rust-wasm-bindgen-test-0.3.78
              rust-wasm-bindgen-test-macro-0.3.78
              rust-wasm-bindgen-test-shared-0.2.128
              rust-wasm-streams-0.5.0
              rust-web-sys-0.3.105
              rust-web-time-1.1.0
              rust-webbrowser-1.2.7
              rust-webpki-root-certs-1.0.10
              rust-webpki-roots-1.0.10
              rust-weedle2-5.0.0
              rust-weezl-0.1.12
              rust-weezl-0.2.1
              rust-which-7.0.3
              rust-which-8.0.6
              rust-whoami-2.1.3
              rust-widestring-1.2.1
              rust-winapi-0.3.9
              rust-winapi-i686-pc-windows-gnu-0.4.0
              rust-winapi-util-0.1.11
              rust-winapi-x86-64-pc-windows-gnu-0.4.0
              rust-windowfunctions-0.1.1
              rust-windows-0.56.0
              rust-windows-0.62.2
              rust-windows-aarch64-gnullvm-0.42.2
              rust-windows-aarch64-gnullvm-0.52.6
              rust-windows-aarch64-gnullvm-0.53.1
              rust-windows-aarch64-msvc-0.42.2
              rust-windows-aarch64-msvc-0.52.6
              rust-windows-aarch64-msvc-0.53.1
              rust-windows-collections-0.3.2
              rust-windows-core-0.56.0
              rust-windows-core-0.62.2
              rust-windows-future-0.3.2
              rust-windows-i686-gnu-0.42.2
              rust-windows-i686-gnu-0.52.6
              rust-windows-i686-gnu-0.53.1
              rust-windows-i686-gnullvm-0.52.6
              rust-windows-i686-gnullvm-0.53.1
              rust-windows-i686-msvc-0.42.2
              rust-windows-i686-msvc-0.52.6
              rust-windows-i686-msvc-0.53.1
              rust-windows-implement-0.56.0
              rust-windows-implement-0.60.2
              rust-windows-interface-0.56.0
              rust-windows-interface-0.59.3
              rust-windows-link-0.2.1
              rust-windows-numerics-0.3.1
              rust-windows-registry-0.6.1
              rust-windows-result-0.1.2
              rust-windows-result-0.4.1
              rust-windows-strings-0.5.1
              rust-windows-sys-0.45.0
              rust-windows-sys-0.52.0
              rust-windows-sys-0.60.2
              rust-windows-sys-0.61.2
              rust-windows-targets-0.42.2
              rust-windows-targets-0.52.6
              rust-windows-targets-0.53.5
              rust-windows-threading-0.2.1
              rust-windows-x86-64-gnu-0.42.2
              rust-windows-x86-64-gnu-0.52.6
              rust-windows-x86-64-gnu-0.53.1
              rust-windows-x86-64-gnullvm-0.42.2
              rust-windows-x86-64-gnullvm-0.52.6
              rust-windows-x86-64-gnullvm-0.53.1
              rust-windows-x86-64-msvc-0.42.2
              rust-windows-x86-64-msvc-0.52.6
              rust-windows-x86-64-msvc-0.53.1
              rust-winnow-0.7.15
              rust-winnow-1.0.4
              rust-winsafe-0.0.19
              rust-wiremock-0.6.5
              rust-wit-bindgen-0.57.1
              rust-wmi-0.18.4
              rust-write16-1.0.0
              rust-writeable-0.6.4
              rust-ws-stream-wasm-0.7.5
              rust-x11rb-0.13.2
              rust-x11rb-protocol-0.13.2
              rust-x509-cert-0.2.5
              rust-x509-parser-0.18.1
              rust-xet-client-1.6.0
              rust-xet-core-structures-1.6.0
              rust-xet-data-1.6.0
              rust-xet-runtime-1.6.0
              rust-xmlparser-0.13.6
              rust-xterm-color-1.0.2
              rust-yasna-0.6.0
              rust-yoke-0.8.3
              rust-yoke-derive-0.8.2
              rust-zerocopy-0.8.57
              rust-zerocopy-derive-0.8.57
              rust-zerofrom-0.1.8
              rust-zerofrom-derive-0.1.7
              rust-zeroize-1.9.0
              rust-zeroize-derive-1.5.0
              rust-zerotrie-0.2.5
              rust-zerovec-0.11.8
              rust-zerovec-derive-0.11.6
              rust-zip-8.6.0
              rust-zip-9.8.1
              rust-zlib-rs-0.6.8
              rust-zmij-1.0.23
              rust-zopfli-0.8.3
              rust-zstd-0.14.4
              rust-zstd-safe-8.3.0
              rust-zstd-sys-2.1.3+zstd.1.5.7
              rust-zune-core-0.5.3
              rust-zune-inflate-0.2.54
              rust-zune-jpeg-0.5.15))
 (python-hf-xet =>
                (list rust-addr2line-0.25.1
                      rust-adler2-2.0.1
                      rust-ahash-0.8.12
                      rust-aho-corasick-1.1.4
                      rust-aligned-vec-0.6.4
                      rust-android-system-properties-0.1.5
                      rust-anyhow-1.0.103
                      rust-approx-0.5.1
                      rust-arrayref-0.3.9
                      rust-arrayvec-0.7.6
                      rust-async-trait-0.1.89
                      rust-atomic-waker-1.1.2
                      rust-autocfg-1.5.0
                      rust-aws-lc-rs-1.18.1
                      rust-aws-lc-sys-0.45.0
                      rust-axum-0.8.8
                      rust-axum-core-0.5.6
                      rust-backtrace-0.3.76
                      rust-base64-0.21.7
                      rust-base64-0.22.1
                      rust-bitflags-1.3.2
                      rust-bitflags-2.11.0
                      rust-blake3-1.8.3
                      rust-block-buffer-0.12.1
                      rust-bstr-1.12.1
                      rust-bumpalo-3.20.2
                      rust-bytemuck-1.25.0
                      rust-byteorder-1.5.0
                      rust-bytes-1.11.1
                      rust-cc-1.2.57
                      rust-cesu8-1.1.0
                      rust-cfg-if-0.1.10
                      rust-cfg-if-1.0.4
                      rust-cfg-aliases-0.2.1
                      rust-chacha20-0.10.2
                      rust-chrono-0.4.44
                      rust-cmake-0.1.57
                      rust-colored-3.1.1
                      rust-combine-4.6.7
                      rust-console-api-0.9.0
                      rust-console-subscriber-0.5.0
                      rust-const-oid-0.10.2
                      rust-const-str-1.1.0
                      rust-const-panic-0.2.15
                      rust-constant-time-eq-0.4.2
                      rust-core-foundation-0.9.4
                      rust-core-foundation-0.10.1
                      rust-core-foundation-sys-0.8.7
                      rust-countio-0.3.0
                      rust-cpp-demangle-0.5.1
                      rust-cpufeatures-0.2.17
                      rust-cpufeatures-0.3.0
                      rust-crc-fast-1.10.0
                      rust-crc32fast-1.5.0
                      rust-crossbeam-channel-0.5.15
                      rust-crossbeam-utils-0.8.21
                      rust-crypto-common-0.1.7
                      rust-crypto-common-0.2.2
                      rust-ctor-1.0.3
                      rust-debugid-0.8.0
                      rust-deranged-0.5.8
                      rust-digest-0.10.7
                      rust-digest-0.11.3
                      rust-dirs-6.0.0
                      rust-dirs-sys-0.5.0
                      rust-dispatch2-0.3.1
                      rust-displaydoc-0.2.5
                      rust-dunce-1.0.5
                      rust-either-1.15.0
                      rust-equator-0.4.2
                      rust-equator-macro-0.4.2
                      rust-equivalent-1.0.2
                      rust-errno-0.3.14
                      rust-fastrand-2.3.0
                      rust-find-msvc-tools-0.1.9
                      rust-findshlibs-0.10.2
                      rust-flate2-1.1.9
                      rust-fnv-1.0.7
                      rust-foldhash-0.1.5
                      rust-foreign-types-0.3.2
                      rust-foreign-types-shared-0.1.1
                      rust-form-urlencoded-1.2.2
                      rust-fs-extra-1.3.0
                      rust-futures-0.3.32
                      rust-futures-channel-0.3.32
                      rust-futures-core-0.3.32
                      rust-futures-executor-0.3.32
                      rust-futures-io-0.3.32
                      rust-futures-macro-0.3.32
                      rust-futures-sink-0.3.32
                      rust-futures-task-0.3.32
                      rust-futures-util-0.3.32
                      rust-gearhash-0.1.3
                      rust-generic-array-0.14.7
                      rust-getrandom-0.2.17
                      rust-getrandom-0.3.4
                      rust-getrandom-0.4.2
                      rust-gimli-0.32.3
                      rust-git-version-0.3.9
                      rust-git-version-macro-0.3.9
                      rust-h2-0.4.19
                      rust-hashbrown-0.15.5
                      rust-hashbrown-0.16.1
                      rust-hdrhistogram-7.5.4
                      rust-heapify-0.2.0
                      rust-heck-0.5.0
                      rust-hermit-abi-0.5.2
                      rust-home-0.5.12
                      rust-http-1.4.0
                      rust-http-body-1.0.1
                      rust-http-body-util-0.1.3
                      rust-httparse-1.10.1
                      rust-httpdate-1.0.3
                      rust-humantime-2.3.0
                      rust-hybrid-array-0.4.13
                      rust-hyper-1.8.1
                      rust-hyper-rustls-0.27.7
                      rust-hyper-timeout-0.5.2
                      rust-hyper-tls-0.6.0
                      rust-hyper-util-0.1.20
                      rust-iana-time-zone-0.1.65
                      rust-iana-time-zone-haiku-0.1.2
                      rust-icu-collections-2.1.1
                      rust-icu-locale-core-2.1.1
                      rust-icu-normalizer-2.1.1
                      rust-icu-normalizer-data-2.1.1
                      rust-icu-properties-2.1.2
                      rust-icu-properties-data-2.1.2
                      rust-icu-provider-2.1.1
                      rust-id-arena-2.3.0
                      rust-idna-1.1.0
                      rust-idna-adapter-1.2.1
                      rust-indexmap-2.13.0
                      rust-inferno-0.11.21
                      rust-inventory-0.3.22
                      rust-ipnet-2.12.0
                      rust-iri-string-0.7.11
                      rust-is-terminal-0.4.17
                      rust-itertools-0.12.1
                      rust-itertools-0.14.0
                      rust-itoa-1.0.18
                      rust-jni-0.21.1
                      rust-jni-sys-0.3.1
                      rust-jni-sys-0.4.1
                      rust-jni-sys-macros-0.4.1
                      rust-jobserver-0.1.34
                      rust-js-sys-0.3.98
                      rust-konst-0.4.3
                      rust-konst-proc-macros-0.4.1
                      rust-lazy-static-1.5.0
                      rust-leb128fmt-0.1.0
                      rust-libc-0.2.183
                      rust-libredox-0.1.14
                      rust-link-section-0.15.0
                      rust-linktime-proc-macro-0.1.0
                      rust-linux-raw-sys-0.4.15
                      rust-linux-raw-sys-0.12.1
                      rust-litemap-0.8.1
                      rust-lock-api-0.4.14
                      rust-log-0.4.29
                      rust-lru-slab-0.1.2
                      rust-lz4-flex-0.13.0
                      rust-matchers-0.2.0
                      rust-matchit-0.8.4
                      rust-memchr-2.8.0
                      rust-memmap2-0.9.10
                      rust-mime-0.3.17
                      rust-minimal-lexical-0.2.1
                      rust-miniz-oxide-0.8.9
                      rust-mio-1.2.4
                      rust-more-asserts-0.3.1
                      rust-native-tls-0.2.18
                      rust-nix-0.26.4
                      rust-nom-7.1.3
                      rust-ntapi-0.4.3
                      rust-nu-ansi-term-0.50.3
                      rust-num-conv-0.2.0
                      rust-num-format-0.4.4
                      rust-num-traits-0.2.19
                      rust-objc2-0.6.4
                      rust-objc2-core-foundation-0.3.2
                      rust-objc2-encode-4.1.0
                      rust-objc2-foundation-0.3.2
                      rust-objc2-io-kit-0.3.2
                      rust-objc2-open-directory-0.3.2
                      rust-objc2-system-configuration-0.3.2
                      rust-object-0.37.3
                      rust-once-cell-1.21.4
                      rust-oneshot-0.1.13
                      rust-openssl-0.10.81
                      rust-openssl-macros-0.1.1
                      rust-openssl-probe-0.2.1
                      rust-openssl-src-300.5.5+3.5.5
                      rust-openssl-sys-0.9.117
                      rust-option-ext-0.2.0
                      rust-os-str-bytes-6.6.1
                      rust-percent-encoding-2.3.2
                      rust-pin-project-1.1.11
                      rust-pin-project-internal-1.1.11
                      rust-pin-project-lite-0.2.17
                      rust-pin-utils-0.1.0
                      rust-pkg-config-0.3.32
                      rust-portable-atomic-1.13.1
                      rust-potential-utf-0.1.4
                      rust-powerfmt-0.2.0
                      rust-pprof-0.15.0
                      rust-prettyplease-0.2.37
                      rust-proc-macro2-1.0.106
                      rust-prost-0.12.6
                      rust-prost-0.14.3
                      rust-prost-derive-0.12.6
                      rust-prost-derive-0.14.3
                      rust-prost-types-0.14.3
                      rust-protobuf-3.7.2
                      rust-protobuf-codegen-3.7.2
                      rust-protobuf-parse-3.7.2
                      rust-protobuf-support-3.7.2
                      rust-pyo3-0.29.0
                      rust-pyo3-build-config-0.29.0
                      rust-pyo3-ffi-0.29.0
                      rust-pyo3-macros-0.29.0
                      rust-pyo3-macros-backend-0.29.0
                      rust-quick-xml-0.26.0
                      rust-quinn-0.11.9
                      rust-quinn-proto-0.11.19
                      rust-quinn-udp-0.5.14
                      rust-quote-1.0.45
                      rust-r-efi-5.3.0
                      rust-r-efi-6.0.0
                      rust-rand-0.10.1
                      rust-rand-core-0.10.1
                      rust-rand-pcg-0.10.2
                      rust-redb-3.1.1
                      rust-redox-users-0.5.2
                      rust-regex-1.12.3
                      rust-regex-automata-0.4.14
                      rust-regex-syntax-0.8.10
                      rust-reqwest-0.13.2
                      rust-reqwest-middleware-0.5.1
                      rust-rgb-0.8.53
                      rust-ring-0.17.14
                      rust-rustc-demangle-0.1.27
                      rust-rustc-hash-2.1.1
                      rust-rustix-0.38.44
                      rust-rustix-1.1.4
                      rust-rustls-0.23.46
                      rust-rustls-native-certs-0.8.3
                      rust-rustls-pki-types-1.14.0
                      rust-rustls-platform-verifier-0.6.2
                      rust-rustls-platform-verifier-android-0.1.1
                      rust-rustls-webpki-0.103.16
                      rust-rustversion-1.0.22
                      rust-safe-transmute-0.11.3
                      rust-same-file-1.0.6
                      rust-schannel-0.1.29
                      rust-scopeguard-1.2.0
                      rust-security-framework-3.7.0
                      rust-security-framework-sys-2.17.0
                      rust-semver-1.0.27
                      rust-serde-1.0.228
                      rust-serde-core-1.0.228
                      rust-serde-derive-1.0.228
                      rust-serde-json-1.0.149
                      rust-serde-repr-0.1.20
                      rust-serde-with-3.24.0
                      rust-sha2-0.11.0
                      rust-sharded-slab-0.1.7
                      rust-shellexpand-3.1.2
                      rust-shlex-1.3.0
                      rust-signal-hook-0.3.18
                      rust-signal-hook-registry-1.4.8
                      rust-simd-adler32-0.3.8
                      rust-slab-0.4.12
                      rust-smallvec-1.15.1
                      rust-socket2-0.6.3
                      rust-spin-0.10.0
                      rust-stable-deref-trait-1.2.1
                      rust-static-assertions-1.1.0
                      rust-statrs-0.18.0
                      rust-str-stack-0.1.0
                      rust-subtle-2.6.1
                      rust-symbolic-common-12.17.3
                      rust-symbolic-demangle-12.17.3
                      rust-syn-2.0.117
                      rust-sync-wrapper-1.0.2
                      rust-synstructure-0.13.2
                      rust-sysinfo-0.39.6
                      rust-system-configuration-0.7.0
                      rust-system-configuration-sys-0.6.0
                      rust-target-lexicon-0.13.5
                      rust-tempfile-3.27.0
                      rust-thiserror-1.0.69
                      rust-thiserror-2.0.18
                      rust-thiserror-impl-1.0.69
                      rust-thiserror-impl-2.0.18
                      rust-thread-local-1.1.9
                      rust-time-0.3.47
                      rust-time-core-0.1.8
                      rust-time-macros-0.2.27
                      rust-tinystr-0.8.2
                      rust-tinyvec-1.11.0
                      rust-tinyvec-macros-0.1.1
                      rust-tokio-1.53.3
                      rust-tokio-macros-2.7.1
                      rust-tokio-native-tls-0.3.1
                      rust-tokio-retry-0.3.1
                      rust-tokio-rustls-0.26.4
                      rust-tokio-stream-0.1.18
                      rust-tokio-util-0.7.18
                      rust-tokio-with-wasm-0.8.8
                      rust-tokio-with-wasm-proc-0.8.8
                      rust-tonic-0.14.5
                      rust-tonic-prost-0.14.5
                      rust-tower-0.5.3
                      rust-tower-http-0.6.8
                      rust-tower-layer-0.3.3
                      rust-tower-service-0.3.3
                      rust-tracing-0.1.44
                      rust-tracing-appender-0.2.4
                      rust-tracing-attributes-0.1.31
                      rust-tracing-core-0.1.36
                      rust-tracing-log-0.2.0
                      rust-tracing-serde-0.2.0
                      rust-tracing-subscriber-0.3.23
                      rust-try-lock-0.2.5
                      rust-twox-hash-2.1.2
                      rust-typenum-1.20.1
                      rust-typewit-1.14.2
                      rust-unicode-ident-1.0.24
                      rust-unicode-xid-0.2.6
                      rust-untrusted-0.9.0
                      rust-url-2.5.8
                      rust-urlencoding-2.1.3
                      rust-utf8-iter-1.0.4
                      rust-uuid-1.22.0
                      rust-valuable-0.1.1
                      rust-vcpkg-0.2.15
                      rust-version-check-0.9.5
                      rust-walkdir-2.5.0
                      rust-want-0.3.1
                      rust-wasi-0.11.1+wasi-snapshot-preview1
                      rust-wasi-0.14.7+wasi-0.2.4
                      rust-wasip2-1.0.2+wasi-0.2.9
                      rust-wasip3-0.4.0+wasi-0.3.0-rc-2026-01-06
                      rust-wasite-1.0.2
                      rust-wasm-bindgen-0.2.121
                      rust-wasm-bindgen-futures-0.4.71
                      rust-wasm-bindgen-macro-0.2.121
                      rust-wasm-bindgen-macro-support-0.2.121
                      rust-wasm-bindgen-shared-0.2.121
                      rust-wasm-encoder-0.244.0
                      rust-wasm-metadata-0.244.0
                      rust-wasm-streams-0.5.0
                      rust-wasmparser-0.244.0
                      rust-web-sys-0.3.98
                      rust-web-time-1.1.0
                      rust-webpki-root-certs-1.0.10
                      rust-which-4.4.2
                      rust-whoami-2.1.1
                      rust-winapi-0.3.9
                      rust-winapi-i686-pc-windows-gnu-0.4.0
                      rust-winapi-util-0.1.11
                      rust-winapi-x86-64-pc-windows-gnu-0.4.0
                      rust-windows-0.62.2
                      rust-windows-collections-0.3.2
                      rust-windows-core-0.62.2
                      rust-windows-future-0.3.2
                      rust-windows-implement-0.60.2
                      rust-windows-interface-0.59.3
                      rust-windows-link-0.2.1
                      rust-windows-numerics-0.3.1
                      rust-windows-registry-0.6.1
                      rust-windows-result-0.4.1
                      rust-windows-strings-0.5.1
                      rust-windows-sys-0.45.0
                      rust-windows-sys-0.52.0
                      rust-windows-sys-0.61.2
                      rust-windows-targets-0.42.2
                      rust-windows-targets-0.52.6
                      rust-windows-threading-0.2.1
                      rust-windows-aarch64-gnullvm-0.42.2
                      rust-windows-aarch64-gnullvm-0.52.6
                      rust-windows-aarch64-msvc-0.42.2
                      rust-windows-aarch64-msvc-0.52.6
                      rust-windows-i686-gnu-0.42.2
                      rust-windows-i686-gnu-0.52.6
                      rust-windows-i686-gnullvm-0.52.6
                      rust-windows-i686-msvc-0.42.2
                      rust-windows-i686-msvc-0.52.6
                      rust-windows-x86-64-gnu-0.42.2
                      rust-windows-x86-64-gnu-0.52.6
                      rust-windows-x86-64-gnullvm-0.42.2
                      rust-windows-x86-64-gnullvm-0.52.6
                      rust-windows-x86-64-msvc-0.42.2
                      rust-windows-x86-64-msvc-0.52.6
                      rust-wit-bindgen-0.51.0
                      rust-wit-bindgen-core-0.51.0
                      rust-wit-bindgen-rust-0.51.0
                      rust-wit-bindgen-rust-macro-0.51.0
                      rust-wit-component-0.244.0
                      rust-wit-parser-0.244.0
                      rust-writeable-0.6.2
                      rust-yoke-0.8.1
                      rust-yoke-derive-0.8.1
                      rust-zerocopy-0.8.47
                      rust-zerocopy-derive-0.8.47
                      rust-zerofrom-0.1.6
                      rust-zerofrom-derive-0.1.6
                      rust-zeroize-1.8.2
                      rust-zerotrie-0.2.3
                      rust-zerovec-0.11.5
                      rust-zerovec-derive-0.11.2
                      rust-zmij-1.0.21))
 (python-safetensors =>
                     (list rust-allocator-api2-0.2.21
                           rust-anyhow-1.0.102
                           rust-bitflags-2.13.0
                           rust-block2-0.6.2
                           rust-cfg-if-1.0.4
                           rust-dispatch2-0.3.1
                           rust-equivalent-1.0.2
                           rust-errno-0.3.14
                           rust-fastrand-2.4.1
                           rust-foldhash-0.1.5
                           rust-foldhash-0.2.0
                           rust-getrandom-0.4.2
                           rust-hashbrown-0.15.5
                           rust-hashbrown-0.16.1
                           rust-hashbrown-0.17.1
                           rust-heck-0.5.0
                           rust-id-arena-2.3.0
                           rust-indexmap-2.14.0
                           rust-itoa-1.0.18
                           rust-leb128fmt-0.1.0
                           rust-libc-0.2.186
                           rust-linux-raw-sys-0.12.1
                           rust-log-0.4.32
                           rust-memchr-2.8.1
                           rust-memmap2-0.9.10
                           rust-objc2-0.6.4
                           rust-objc2-core-foundation-0.3.2
                           rust-objc2-encode-4.1.0
                           rust-objc2-foundation-0.3.2
                           rust-objc2-metal-0.3.2
                           rust-once-cell-1.21.4
                           rust-portable-atomic-1.13.1
                           rust-prettyplease-0.2.37
                           rust-proc-macro2-1.0.106
                           rust-pyo3-0.28.3
                           rust-pyo3-build-config-0.28.3
                           rust-pyo3-ffi-0.28.3
                           rust-pyo3-macros-0.28.3
                           rust-pyo3-macros-backend-0.28.3
                           rust-quote-1.0.45
                           rust-r-efi-6.0.0
                           rust-rustix-1.1.4
                           rust-semver-1.0.28
                           rust-serde-1.0.228
                           rust-serde-core-1.0.228
                           rust-serde-derive-1.0.228
                           rust-serde-json-1.0.150
                           rust-syn-2.0.117
                           rust-target-lexicon-0.13.5
                           rust-tempfile-3.27.0
                           rust-unicode-ident-1.0.24
                           rust-unicode-xid-0.2.6
                           rust-wasip2-1.0.3+wasi-0.2.9
                           rust-wasip3-0.4.0+wasi-0.3.0-rc-2026-01-06
                           rust-wasm-encoder-0.244.0
                           rust-wasm-metadata-0.244.0
                           rust-wasmparser-0.244.0
                           rust-windows-link-0.2.1
                           rust-windows-sys-0.61.2
                           rust-wit-bindgen-0.51.0
                           rust-wit-bindgen-0.57.1
                           rust-wit-bindgen-core-0.51.0
                           rust-wit-bindgen-rust-0.51.0
                           rust-wit-bindgen-rust-macro-0.51.0
                           rust-wit-component-0.244.0
                           rust-wit-parser-0.244.0
                           rust-zmij-1.0.21)))
