# Fontys beamer theme

A beamer theme implementing the Fontys style ([huisstijl](https://fontys.nl/Fontys-Huisstijl-Positionering-en-profilering-1.htm)).

An example of this theme can be found [here](/example.pdf)

## Installation

The default paths for latex beamer templates are the following:

> [!NOTE]
> The default path may not exist yet, in that case you need to create it.

Linux:
```sh
$HOME/texmf/tex/latex/
```

MacOS
```sh
$HOME/Library/texmf/tex/latex/
```

Windows (TeX Live):
```bat
%USERPROFILE%\texmf\tex\latex\
```

Windows (MiKTeX): MiKTeX has no default path, so create one and register it:

1. Create the folder `%USERPROFILE%\texmf\tex\latex\`
2. In MiKTeX Console, go to *Settings* → *Directories* and add `%USERPROFILE%\texmf` as a root directory
3. Under *Tasks*, choose *Refresh file name database* (repeat this after installing or moving files)

Install the theme:

- Git (recommended, makes updating easy):
  ```sh
  git clone https://github.com/FontysVenlo/beamer-fontys.git <default path>/beamer-fontys
  ```
- Manually:
  1. Download [`beamer-fontys.zip`](https://github.com/FontysVenlo/beamer-fontys/releases/latest/download/beamer-fontys.zip) from the [latest release](https://github.com/FontysVenlo/beamer-fontys/releases/latest)
  2. Unzip it in the default path; it contains a `beamer-fontys` folder with the theme

Check that LaTeX finds the theme; this should print the path of the installed file:
```sh
kpsewhich beamerthemeFontys.sty
```

### Updating

If you installed with Git, run `git pull` in the `beamer-fontys` folder.
If you installed manually, download the zip of the [latest release](https://github.com/FontysVenlo/beamer-fontys/releases/latest) again and replace the `beamer-fontys` folder.

Every build log shows which version of the theme was used, for example:
```
Package: beamerthemeFontys 2026/12/03 v1.0.0 Fontys beamer theme
```

The changes in each version are listed on the [releases page](https://github.com/FontysVenlo/beamer-fontys/releases).

## Usage

Start by specifying that you want to use Beamer (aspectratio is optional)

```latex
\documentclass[aspectratio=169]{beamer}
```

Now we can specify that we want to use the Fontys theme

```latex
\usetheme[lang=en]{Fontys}
```

We can also specify if we want to use dark mode. By default the light mode (`mode=light`) is used, if you would like to enable dark mode, modify theme declaration

```latex
\usetheme[lang=en, mode=dark]{Fontys}
```

### Options

| Option | Values | Default | Effect |
| --- | --- | --- | --- |
| `lang` | `en`, `nl` | `en` | Dutch (`nl`) or international (`en`) logo |
| `mode` | `light`, `dark` | `light` | Light or dark slides |
| `sectionframes` | `true`, `false` | `false` | Start every `\section` with a section title slide in the title frame style (not counted in the frame numbers; `\section*` gets none) |

For example `\usetheme[lang=nl, mode=dark, sectionframes]{Fontys}`.

The language option is used to include the correct images for either the Dutch (NL) template or the international (EN) template, for more information see [huisstijl](https://fontys.nl/Fontys-Huisstijl-Positionering-en-profilering-1.htm).

The theme has support for two slide types, the normal slide and the title page slide.

Normal slide (the subtitle is optional):
```latex
\begin{frame}
    \frametitle{Title}
    \framesubtitle{Subtitle}
\end{frame}
```

Title page slide (`\subtitle{...}` in the preamble is shown below the title):
```latex
\begin{titleframe}
    \titlepage
\end{titleframe}
```

A `titleframe` accepts the same options as a normal frame, for example `\begin{titleframe}[t]`.
A `titleframe` is always `fragile` (so it can contain code listings), which means `\end{titleframe}` must be on a line of its own.

## Colours

Titles, bullets and blocks use `fontys`; `\alert{...}` and alert blocks use `fontyspink`.

The following colours are available by default and can be used by their name:

| Name | Color |
| --- | --- |
| fontys |  ![fontys](images/fontys.png) |
| fontyspink | ![fontys](images/fontyspink.png) |
| fontysblue | ![fontys](images/fontysblue.png) |
| fontystitle | ![fontys](images/fontystitle.png)|
| slidebgcolor | ![fontys](images/slidebgcolor.png) |
| slidetextcolor| ![fontys](images/slidetextcolor.png) |
| f-secondary-blue | ![fontys](images/f-secondary-blue.png) |
| f-secondary-cyan | ![fontys](images/f-secondary-cyan.png) |
| f-secondary-dark-green | ![fontys](images/f-secondary-dark-green.png) |
| f-secondary-green | ![fontys](images/f-secondary-green.png) |
| f-secondary-dark-orange | ![fontys](images/f-secondary-dark-orange.png) |
| f-secondary-orange | ![fontys](images/f-secondary-orange.png) |
| f-secondary-yellow | ![fontys](images/f-secondary-yellow.png)| 
| f-grey | ![fontys](images/f-grey.png) |

## Contributing and releases

The theme uses [semantic versioning](https://semver.org) and is released automatically:

- Pull requests are squash-merged, so the PR title becomes the commit message on `main`.
  The title must follow [Conventional Commits](https://www.conventionalcommits.org); a check on every PR enforces this.
- Merging to `main` decides the next version from that title:
  - `fix: ...` releases a patch version (1.0.0 → 1.0.1)
  - `feat: ...` releases a minor version (1.0.0 → 1.1.0)
  - `feat!: ...` or `fix!: ...` (a breaking change) releases a major version (1.0.0 → 2.0.0)
  - other types (`docs:`, `ci:`, `chore:`, `refactor:`, ...) do not release, so use `fix:` or `feat:` for changes to the theme itself
- A release writes the version into the `.sty` files (commit `chore(release): X.Y.Z`), tags it `vX.Y.Z` and publishes a GitHub release with release notes and `beamer-fontys.zip`.
