# CI/CD 1 - Asas GitHub Actions & GitHub Pages

- Workflow GitHub Actions diletakkan dalam `.github/workflows/*.yaml`.
- Event `push` mencetuskan workflow secara automatik apabila kod ditolak, manakala `workflow_dispatch` membenarkan larian manual dari tab Actions.
- GitHub Pages dengan `build_type=workflow` membolehkan artifak hasil `npm run build` diterbitkan terus menggunakan `actions/upload-pages-artifact` dan `actions/deploy-pages` dengan kebenaran `pages: write` dan `id-token: write`.
