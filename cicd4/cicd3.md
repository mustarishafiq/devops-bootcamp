# CI/CD 3 - Secrets, Variables & Pemisahan CI/CD

- Maklumat sensitif seperti token API (`SHIPIT_TOKEN`) disimpan sebagai GitHub Secrets (tidak terpapar dalam log), manakala konfigurasi bukan sensitif (`BOARD_URL`) disimpan sebagai Repository Variables.
- Dengan trigger `pull_request` (`types: [opened, synchronize, reopened, closed]`), job CI (`test`) berjalan ketika PR dibuka/dikemas kini (`merged == false`), manakala job CD (`deploy`) hanya berjalan apabila PR telah digabung (`merged == true`).
