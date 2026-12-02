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
  1. Create a new folder in the default directory
  2. Copy all the `.sty` files and the `logo_*` images from this repository into the newly created folder

Check that LaTeX finds the theme; this should print the path of the installed file:
```sh
kpsewhich beamerthemeFontys.sty
```

### Updating

If you installed with Git, run `git pull` in the `beamer-fontys` folder.

Every build log shows which version of the theme was used, for example:
```
Package: beamerthemeFontys 2026/12/02 v1.1 Fontys beamer theme
```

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
| `lang` | `en`, `nl`, `de` | `en` | Logo (Dutch for `nl`, international otherwise) and which language-specific text is shown, see below |
| `mode` | `light`, `dark` | `light` | Light or dark slides |
| `sectionframes` | `true`, `false` | `false` | Start every `\section` with a section title slide in the title frame style (not counted in the frame numbers; `\section*` gets none) |

For example `\usetheme[lang=nl, mode=dark, sectionframes]{Fontys}`.

The language option is used to include the correct images for either the Dutch (NL) template or the international (EN) template, for more information see [huisstijl](https://fontys.nl/Fontys-Huisstijl-Positionering-en-profilering-1.htm).

### Language-specific text

The commands `\EN{...}`, `\NL{...}` and `\DE{...}` print their text only when it matches the `lang` option, so one source file can hold several languages:

```latex
\EN{Welcome}\NL{Welkom}\DE{Willkommen}
```

With `lang=nl` only "Welkom" is shown; with `lang=en` (or no `lang`) only "Welcome".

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
