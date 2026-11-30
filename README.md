# inlife/tap

Homebrew formulae by [inlife](https://github.com/inlife).

```bash
brew install inlife/tap/linkopen
```

| Formula | What it is |
| --- | --- |
| `linkopen` | The [LinkOpen](https://linkopen.app) CLI: turns app links such as `obsidian://` and `slack://` into https links that stay clickable, the same links linkopen.app makes. It installs the [`linkopen` npm package](https://www.npmjs.com/package/linkopen), the same as `npx linkopen`. |

## A new linkopen version

After the version is on npm, set `url` and `sha256` in `Formula/linkopen.rb` and commit:

```bash
curl -fsSL https://registry.npmjs.org/linkopen/-/linkopen-X.Y.Z.tgz | shasum -a 256
```

`brew` reads formulae only from its own copy of the tap, not from a file path. To check the commit
before you push it, pull it into that copy from this folder:

```bash
git -C "$(brew --repository inlife/tap)" pull "$PWD" main
brew audit --strict --online inlife/tap/linkopen
brew upgrade inlife/tap/linkopen && brew test inlife/tap/linkopen
git push
```
