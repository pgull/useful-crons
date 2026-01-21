# useful-crons

## Empty Desktop + Downloads to Trash (daily 4AM)

Script:
- `scripts/empty-desktop-downloads.sh`

What it does:
- Moves every item from `~/Desktop` and `~/Downloads` into `~/.Trash`.
- If a name already exists in Trash, it appends a timestamp to avoid collisions.

Cron entry:
```cron
0 4 * * * /bin/zsh /Users/pgull/Code/useful-crons/scripts/empty-desktop-downloads.sh >/tmp/empty-desktop-downloads.log 2>&1
```

Install cronjob:
```sh
crontab -e
```

Manual run (optional):
```sh
/bin/zsh /Users/pgull/Code/useful-crons/scripts/empty-desktop-downloads.sh
```

Log output:
- `/tmp/empty-desktop-downloads.log`
