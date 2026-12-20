# christerbeke.com

Hugo site for [christerbeke.com](https://christerbeke.com).

## Build

```sh
git submodule update --init --recursive
hugo
```

GitHub Actions checks that build on pull requests and on `main`. Observed Cloudflare Pages deploys currently match the committed `public/` tree. After Pages is switched to build from source, use:

- Build command: `./scripts/pages-build.sh`
- Build output directory: `public`
- Environment variable: `HUGO_VERSION=0.161.1`

`public/` stays committed until that Pages build is in place.
