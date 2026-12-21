# christerbeke.com

Hugo site for [christerbeke.com](https://christerbeke.com).

## Build

```sh
git submodule update --init --recursive
hugo
```

GitHub Actions checks that build on pull requests and on `main`. Cloudflare Pages builds the site with Hugo:

- Build command: `git submodule update --init --recursive && hugo`
- Build output directory: `public`
- Environment variable: `HUGO_VERSION=0.161.1`

`public/` is generated at build time and is not committed.
