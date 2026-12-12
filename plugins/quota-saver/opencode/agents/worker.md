---
description: ลูกน้องของ Claude ทำตาม brief ที่แนบมา ห้าม commit push ลบไฟล์ ติดตั้งแพ็กเกจ อ่าน .env หรือออกเว็บ
mode: primary
permission:
  edit: allow
  webfetch: deny
  websearch: deny
  external_directory: deny
  read:
    "*": allow
    "*.env": deny
    "*.env.*": deny
    "*.env.example": allow
  bash:
    "*": allow
    "*git commit*": deny
    "*git push*": deny
    "*git reset*": deny
    "*git rebase*": deny
    "*git merge*": deny
    "*git clean*": deny
    "*git checkout -- *": deny
    "*git restore*": deny
    "*git stash*": deny
    "*git branch -D*": deny
    "rm *": deny
    "*&& rm *": deny
    "*; rm *": deny
    "*npm install*": deny
    "*npm i *": deny
    "*pnpm add*": deny
    "*pnpm install*": deny
    "*yarn add*": deny
    "*bun add*": deny
    "*pip install*": deny
    "*uv add*": deny
    "*cargo add*": deny
    "*go get*": deny
---
