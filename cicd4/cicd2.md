# CI/CD 2 - Ujian Automatik, Branch Protection & Pecahan Job

- Menambah langkah ujian (`npm run test`) sebelum `npm run build` menghalang konfigurasi rosak daripada melepasi pipeline.
- Branch Protection Rule pada cabang `main` (memerlukan status check `test` lulus) menyekat Pull Request daripada digabung jika ujian gagal.
- Memecahkan pipeline kepada job `test` dan `deploy` (dengan `needs: test`) memastikan proses penerbitan hanya berjalan selepas semua ujian berjaya.
