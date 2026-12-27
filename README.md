# CommitVisualizer
<img width="2588" height="1524" alt="Screenshot 2026-12-27 022945" src="https://github.com/user-attachments/assets/17db6372-b409-4eb8-a88f-e886d7d8e33b" />
<img width="2346" height="505" alt="Screenshot 2026-12-27 022714" src="https://github.com/user-attachments/assets/ffa2a75c-f3dc-4bbd-8d49-1fe58128e16d" />

An animated, Blueprint-style replay of a Git repository's history. One HTML file, no build step, no dependencies.

## Quick start

Open `index.html` in a modern browser. A demo plays right away.

**From GitHub:** enter `owner/repo` or a repository link and press **Load**. A `.history` file is downloaded, then the replay starts.

**From a local repository (Windows, needs Git):** run `make-history.bat`, give it your repository folder, then use **Open history file** on the `.history` file saved in Downloads.

**Other systems:**

```sh
git log --all --topo-order --reverse --date=iso-strict --decorate=short --pretty=format:"%x1e%h%x1f%p%x1f%an%x1f%ad%x1f%B%x1f%D" --output=repo.history
```

## Features

- Full commit messages in node cards, with a short recap feed below
- One row per branch, with shared, given and received counts
- **Extreme tree:** commits clustered by date, one color per day (lines show grouping, not Git parents)
- **Smooth view:** the camera glides forward at a steady speed
- Speed, seek, drag, zoom, 7 themes (dark by default, switch with < and >)

## Notes

- GitHub allows 60 unauthenticated API requests per hour per IP address. One request returns up to 100 commits.
- History files contain full commit messages and author names. Do not share files made from private repositories.

## License

[MIT](LICENSE) © 2026 [InterCentury](https://github.com/InterCentury)
