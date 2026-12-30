# CommitVisualizer
<img width="2588" height="1524" alt="Screenshot 2026-12-27 022945" src="https://github.com/user-attachments/assets/17db6372-b409-4eb8-a88f-e886d7d8e33b" />
<img width="2346" height="505" alt="Screenshot 2026-12-27 022714" src="https://github.com/user-attachments/assets/ffa2a75c-f3dc-4bbd-8d49-1fe58128e16d" />

An animated replay of a Git repository's history. One HTML file, no build step, no dependencies.

## Quick start

Open `index.html` in a modern browser. A demo plays right away. Press **Guide** in the app for these steps.

**From GitHub:** enter `owner/repo` or a repository link and press **Load**. A `.history` file is downloaded, then the replay starts.

**From a local repository (Windows, needs Git):** run `make-history.bat` (also downloadable from **Guide** in the app), give it your repository folder, then use **Open history file** on the `.history` file saved in Downloads.

**Other systems:**

```sh
git log --all --topo-order --reverse --date=iso-strict --decorate=short --pretty=format:"%x1e%h%x1f%p%x1f%an%x1f%ad%x1f%B%x1f%D" --output=repo.history
```

## Features

- **8 views:** left to right, day clusters, right to left, bottom to top, top to bottom, spiral, 3D tower, 3D tunnel
- **21 day node styles** for the Day clusters view
- **28 node styles**, including Resolve, Unreal and Blender inspired looks
- **12 line shapes** and **18 connection animations**, or none
- **23 node appear animations**, or none, with adjustable timing
- **27 themes** (dark by default)
- Background video, GIF or photo with blur, opacity and fit
- Settings panel that can be pinned to the side
- Commit search, click a node for details, Save PNG, full screen
- Full commit messages in node cards, with a short recap feed below
- One row per branch, with shared, given and received counts
- Speed, seek, drag, zoom and pinch to zoom

## Controls

| Key | Action |
| --- | --- |
| Space | Play or pause |
| Left / Right | Step one commit |
| F | Follow the replay |
| / | Search |
| Esc | Close the details or unpinned settings |

In the 3D views, drag to rotate and Shift+drag to move. In the other new views it is the reverse.

## Notes

- GitHub allows 60 unauthenticated API requests per hour per IP address. One request returns up to 100 commits.
- History files contain full commit messages and author names. Do not share files made from private repositories.
- In Day clusters, lines show grouping, not Git parents.

## License

[MIT](LICENSE) © 2026 [InterCentury](https://github.com/InterCentury)