---
description: ลูกน้องของ Claude ทำตาม brief ที่แนบมา ห้าม commit push สลับ branch ลบไฟล์ ติดตั้งแพ็กเกจ อ่าน .env ออกเว็บ หรือเรียก subagent
mode: primary
permission:
  edit: allow
  webfetch: deny
  websearch: deny
  external_directory: deny
  task: deny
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
    "*git checkout *": deny
    "*git switch *": deny
    "*git rm *": deny
    "*git restore*": deny
    "*git stash*": deny
    "*git branch -D*": deny
    "rm *": deny
    "*&& rm *": deny
    "*; rm *": deny
    "* rm *": deny
    "*unlink *": deny
    "*rimraf *": deny
    "*find * -delete*": deny
    "*sudo *": deny
    "*curl *": deny
    "*wget *": deny
    "* .env*": deny
    "*/.env*": deny
    "*=.env*": deny
    "*.env.example*": allow
    "*npm install*": deny
    "*npm i *": deny
    "*pnpm add*": deny
    "*npm ci*": deny
    "*pnpm install*": deny
    "*yarn install*": deny
    "*bun install*": deny
    "*yarn add*": deny
    "*bun add*": deny
    "*pip install*": deny
    "*uv add*": deny
    "*poetry add*": deny
    "*cargo add*": deny
    "*go get*": deny
---
