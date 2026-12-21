# christerbeke.com

Hugo site for [christerbeke.com](https://christerbeke.com).

## Build

Hugo 0.170 and later need [Dart Sass](https://gohugo.io/functions/css/sass/) on `PATH`.

```sh
git submodule update --init --recursive
hugo
```

GitHub Actions checks that build on pull requests and on `main`. Cloudflare Pages builds the site with Hugo:

- Build command: `./scripts/pages-build.sh`
- Build output directory: `public`
- Environment variable: `HUGO_VERSION=0.172.4`

`scripts/pages-build.sh` installs Dart Sass 2.2.0, initializes the theme submodule, and runs Hugo. `public/` is generated at build time and is not committed.
