# resume

Based it off [Jake's](https://github.com/jakegut/resume) and [Martin's](https://martinsit.ca) resume with my own modifications

## Man how do I work this?

Basically, sign onto [Overleaf](https://www.overleaf.com), create a new blank project, create a new `resume.tex`, copy [`template.tex`](template.tex) into it, and bim bam boom start editing (switch to visual editor if you're not familiar with LaTeX)

My own resume is accessible [here](https://harshdadhich.com/resume/latest.pdf), feel free to refer to how I structured stuff in [`latest.tex`](latest.tex)

![](example.png)

## Building

[`latest.tex`](latest.tex) is the only source. `make` builds two PDFs from it:

- `latest.pdf` has the public contact details. This is what CI builds and deploys
- `curr.pdf` is the copy I actually send out, with the email and phone from `private.tex`

`private.tex` is gitignored so those never reach the repo. It looks like:

```tex
\renewcommand{\contactemail}{you@example.com}
\renewcommand{\contactphone}{(555) 010-0199}
\renewcommand{\contacttel}{+15550100199}
```

## License

MIT
