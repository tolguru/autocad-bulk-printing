(vl-load-com)

(defun c:BP ( / nm out)
  (setvar "FILEDIA" 0)
  (setvar "CMDDIA" 0)
  (setvar "BACKGROUNDPLOT" 0)          ; ★ 없으면 조용히 실패
  (setq nm  (vl-filename-base (getvar "DWGNAME"))
        out (strcat "D:/PDF/" nm ".pdf"))
  (princ (strcat "\n>>> OUT: " out))
  (command "_.-PLOT" "_Y" ""
    "DWG To PDF.pc3"
    "ISO full bleed A3 (420.00 x 297.00 MM)"   ; ← ?로 확인한 실제 이름
    "_M" "_L" "_N" "_E" "_F" "_C"
    "_Y" "monochrome.ctb" "_Y" "_N"
    out
    "_N"                                ; 페이지설정 저장 안 함 (읽기전용 필수)
    "_Y")
  (princ (strcat "\n>>> DONE: " out))
  (princ))