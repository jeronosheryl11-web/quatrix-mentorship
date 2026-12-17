# BASH NOTES
- Bash is a type of shell that accepts command from the user and passes them to the operating system to execute.
## 1. Navigating and listing
|command|meaning|
|---|---|
|pwd|displays the full path of the working directory|
|ls|list files and directories in the current directory|
|ls -l|displays a file in long format including permissions,ownership,size and date|
|ls -a|displays files including hidden files|
|ls -A|displays hidden files except.`.`and`..`|
|ls -t|sorts entries by modification time(newest first)
|ls -s|sorts entries by size(largest first)|
|ls -r|reverses the current sorting order|
|ls -lh|displays files in human readable format|
|ls -R|list files recursively in subdirectories|
|ls -p|adds `\` to directory name|
- ls with`?` wilcard

| Command | Matches | Why |
| :--- | :--- | :--- |
| `ls ?.txt` | `a.txt`, `b.txt` | One character before `.txt` |
| `ls ??.txt` | `ab.txt` | Exactly two characters before `.txt` |
| `ls file?.txt` | `file1.txt`, `file2.txt`, `fileA.txt` | One character after `file`, so `file10.txt` is excluded |
| `ls file??.txt` | `file10.txt` | Exactly two characters after `file` |
| `ls ???*` | Any name with 3 or more characters | `???` needs three characters, `*` allows zero or more after |
|cd|moves from one  directory to another|
|cd ..|moves one directory level up|
|cd /|moves to the root directory|
|cd ~|moves to the home directory|
|cd -|moves to the previous working directory|
|tree|display files and folders in tree -like structure|
|tree -L 2| displays directorry two levels up|
|tree -d |displays  directories only|

## 2. viewing file  
|command|meaning|
|---|---|
|cat|displays file contents|
|cat -n| displays content with lines|
|less|allows you to view large files on the scren|
|head|displays the begging of a file|
|head -n 5| display the first five lines|
|tail -n 4|display the last four lines|
|tail -n +2 file.txt|display everything starting from line 2|
|tail -f file.txt|continously monitors new content added to a file.|
## 3.searching ,sorting and comparing

### `grep` (Pattern Matching)
`grep` (**g**lobal **r**egular **e**xpression **p**rint) searches text for lines that match a pattern and prints those lines.
 
#### Syntax
 
```bash
grep [options] PATTERN [file ...]
command | grep [options] PATTERN
```
 
- With no file given, `grep` reads from standard input (so it works at the end of a pipe).
- With several files, each output line is prefixed with the file name.
- Exit status: `0` = match found, `1` = no match, `2` = error. Useful in scripts and `if` statements.
 
```bash
grep "error" app.log              # lines containing "error"
grep "error" file1.txt file2.txt  # search several files
grep "error" *.log                # search with a wildcard
grep "hello world" notes.txt      # quote patterns with spaces
cat app.log | grep "error"        # same thing via a pipe
```
 
Quote the pattern (single quotes are safest) so the shell doesn't interpret special characters.
 
#### Options
 
| Option | Meaning | Example |
| :--- | :--- | :--- |
| `-i` | Ignore case | `grep -i "error" log` |
| `-v` | Invert: lines that do NOT match | `grep -v "^#" config` |
| `-n` | Show line numbers | `grep -n "TODO" app.py` |
| `-c` | Count matching lines (not matches) | `grep -c "error" log` |
| `-l` | List only names of files with a match | `grep -l "main" *.py` |
| `-L` | List files with NO match | `grep -L "main" *.py` |
| `-w` | Match whole words only | `grep -w "cat" file` |
| `-x` | Match the whole line exactly | `grep -x "done" file` |
| `-o` | Print only the matching part | `grep -o "[0-9]\+" file` |
| `-r` / `-R` | Search directories recursively | `grep -r "TODO" .` |
| `-A N` / `-B N` / `-C N` | Show `N` lines **A**fter, **B**efore, or **C**ontext around a match | `grep -C 2 "ERROR" app.log` |
| `-h` | Hide file names in output | `grep -h "x" *.txt` |
| `-H` | Always show file names | `grep -H "x" file` |
| `-s` | Suppress "no such file" errors | `grep -s "x" missing` |
| `-q` | Quiet: no output, just exit status | `grep -q "x" file && echo found` |
| `-m N` | Stop after N matching lines | `grep -m 3 "x" file` |
| `-e` | Specify a pattern (use several times) | `grep -e "a" -e "b" file` |
| `-f file` | Read patterns from a file | `grep -f words.txt data` |
| `-E` | Extended regex (ERE) | `grep -E "a|b" file` |
| `-F` | Fixed strings (no regex, fastest) | `grep -F "1.5" file` |
| `-P` | Perl regex (GNU grep only) | `grep -P "\d+" file` |
 
Options can be combined: `grep -rin "error" .` is `-r -i -n`.
 
#### Regex vs. Wildcards
 
| Feature | Shell Wildcard | Regex |
| :--- | :--- | :--- |
| Any characters | `*` | `.*` |
| One character | `?` | `.` |
| Start / End anchor | *(none)* | `^` (start), `$` (end) |
| Used by | `ls`, `cp`, `rm`, `find -name` | `grep`, `sed`, `awk` |
 
`grep "*.txt"` does not mean "all .txt files". It's a regex where `*` repeats the previous item.
 
```bash
grep "Alice" .test.student.csv            # rows containing Alice
grep -i "alice" .test.student.csv         # case-insensitive
grep -n "Alice" .test.student.csv         # with line numbers
grep -c "Alice" .test.student.csv         # how many rows
grep -v "^id" .test.student.csv           # skip a header starting with id
grep -E "^[0-9]+," .test.student.csv      # rows starting with a number then comma
grep -E ",(A|B)$" .test.student.csv       # rows ending in ,A or ,B
grep -oE "[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}" file  # extract email addresses
```
 
#### Common Mistakes Made
 
- **Forgetting quotes:** `grep hello world file` searches for `hello` in files `world` and `file`. Use `grep "hello world" file`.
- **Using wildcard syntax as a regex:** Use `.*`, not `*`, for "anything".
- **Unescaped special characters:** To find a literal `.`, `$`, `[`, or `*`, escape them (`\.`) or use `grep -F`.
- **Using `|`, `+`, `?` without `-E`:** In basic regex they are literal (or need a backslash). Use `grep -E`.
- **`-i` forgotten:** `grep` is case-sensitive by default.
- **Missing `-r`:** `grep "x" folder/` fails with "Is a directory". Use `grep -r "x" folder/`.
- **`grep -v` and a pipe:** `grep -v "a" | grep "b"` excludes first, then filters. Order matters.
- **macOS/BSD `grep` differences:** `-P` is not available, and `\+` / `\|` in basic mode may not work. Use `-E` for portability.
- **Binary file matches:** `grep` may print `Binary file x matches`. Use `-a

### `find` (Directory Hierarchy Search)
Locates specific entries inside directory structures based on names, types, timestamps, or sizes. Unlike `locate`, `find` searches the live filesystem in real time.
 
* **`-type f`**: Restricts the search specifically to regular files.
 
```bash
find . -type f -name "*.txt"
```
 
* **`-type d`**: Restricts the search specifically to directories.
 
```bash
find ~/Documents/git/ -type d -name "*-*"
```
 
#### Searching by Type
 
| `-type` | Meaning |
| :--- | :--- |
| `f` | Regular file |
| `d` | Directory |
| `l` | Symbolic link |
| `b` / `c` | Block / character device |
| `p` | Named pipe |
| `s` | Socket |
 
```bash
find . -type f                  # files only
find . -type d                  # directories only
find . -type d -name "test*"    # directories named test*
find . -type l                  # symlinks
find . -type f -name "*.sh"     # shell scripts
```
 
#### Searching by Size & Time
 
```bash
find . -size +1M                # larger than 1 MB
find . -size -100k              # smaller than 100 KB
find . -size 0                  # empty files
find . -type f -empty           # empty files (or empty directories with -type d)
find . -size +10M -size -50M    # between 10 and 50 MB
find . -mtime -7                # modified within the last 7 days
find . -mmin -60                # modified within the last 60 minutes
```
 
* **`-name` / `-iname`**: Pattern matching filter (`-iname` ignores case). Always quote wildcards so Bash doesn't expand them before `find` sees them!
* **`-maxdepth N`**: Limits how many subfolder levels deep `find` will descend.
 
```bash
find ~/Documents/ -iname "*zippy*"
```
 
---
### `sort` (Ordering Text Rows)
Rearranges lines of text alphabetically, numerically, or by specific columns.
 
* `sort names.txt` — Alphabetical sort (A to Z).
* `sort -r names.txt` — Reverse alphabetical sort (Z to A).
* `sort -n numbers.txt` — Sorts numbers by mathematical value instead of ASCII string order (prevents `10` from coming before `2`).
* `sort -h sizes.txt` — Sorts human-readable sizes (`2K`, `1M`, `3G`).
* `sort -u names.txt` — Sorts the file and removes duplicate lines in a single step.
* `sort -t',' -k2,2 data.csv` — Splits data by a comma delimiter (`-t','`) and sorts strictly on the 2nd column (`-k2,2`).
### `uniq`-remove duplicates lines.
- `uniq name.txt`- removes adjacent repeated lines
- `uniq -c name.txt`- counts repeated adjacent lines
- `uniq -d name.txt`-shows only duplicated lines
### `wc`-word count
- `wc -l notes.txt`- counts lines in the file.
- `wc -w notes.txt`- counts words in the file
- `wc -c notes.txt`- count bytes in the file
### `tr` (Character Translation)
Translates, replaces, or deletes single characters from standard input.
 
```bash
tr [options] SET1 [SET2]
```
 
| Option | Meaning |
| :--- | :--- |
| *(none)* | Translate `SET1` characters to `SET2` (1-to-1 position mapping) |
| `-d` | Delete characters in `SET1` |
| `-s` | Squeeze repeated adjacent characters into one |
 
* **Note:** `tr` does not accept filename arguments directly—pass data via pipes (`|`) or input redirection (`< file.txt`).
 
```bash
echo "2026-11-02" | tr -d '-'           # Outputs: 20261102
echo "hello" | tr 'a-z' 'A-Z'           # Outputs: HELLO
echo "too    many   spaces" | tr -s ' ' # Outputs: too many spaces
```
 
### `join` (Relational Mapping)
Merges lines of two files based on a shared key column (similar to an SQL `INNER JOIN`).
 
* **Requirement:** Both input files **must be sorted** on the join field beforehand.
 
```bash
join -t';' -1 1 -2 1 students.txt counties.txt
```
 
### `xargs` (Argument Conversion)
Converts standard input streams into command-line arguments for tools that don't accept piped input directly (like `rm`, `cp`, or `mkdir`).
 
* Always pair `find ... -print0` with `xargs -0` to separate filenames with null bytes (`\0`), preventing crashes when filenames contain spaces or newlines.
 
```bash
# Count lines across all shell scripts safely
find . -name "*.sh" -print0 | xargs -0 wc -l
```
### `diff` -compare files
- `diff file.txt file2.txt`- compare the two files
- `diff -y file1.txt file2.txt`-compare files side by side
 * **`-u`**: Outputs changes in **unified format** (used by `git diff`, showing `-` for removed lines and `+` for added lines with surrounding context).
* **`-y`**: Displays files side-by-side in two columns.
* **`-i`**: Ignores case differences.
* **`-r`**: Runs recursively across all files inside two directories.
 
```bash
diff -u file1.txt file2.txt
diff -r backup_folder/ current_folder/
```
## creating copying moving and deleting
- `mkdir project_data` -creates one directory
- `mkdir -p a/b/c`- create nested directories in one go,
- `mkdir -m 755 data_2023 `-create with specific permissions (mode)
### `touch`-create empty file
- ` touch notes.txt`-creates an empty file 
- `touch file1.txt file2.txt`- creates multiple files
### `cp`- copy files
- `cp ~/Documents/git/mentor/.sampledata/31??_* ~/Documents/bash-sandbox/test_folder`- copies files into the `test_folder`
#### options
|option|function|
|---|---|
|-r|copy directory recursively|
|-i| prompts for confirmation before overwriting an existing file.|
|-v| show copied file|
|-p| preserve file attribute|
|-u|copy if source is newer or destination is missing|
|cp report.xlsx financial_report.xlsx|-copies a file to a new name in the same folder.|
### `mv`- move or rename
- `mv old.txt new.txt`- rename a file
- `mv -i `- prompts before overwriting.
- `mv -n` - never overwrite an existing file.
### `rm`-remove files
- `rm`- removes files.
- ` rm -i` -prompts for each file,
- `rm -f` never prompts,
- `rm -r` -removes directories and their contents
- `rm -rf old_backup`-  combines them
- `rmdir`- removes only empty directories; fails if the directory has content.
## `history and aliases`
### `history`- list previous command
- `history | grep find` - past uses of `find`
- `history | tail -n 5 `- the 5 most recent commands.
- `history -c `-clears the list
- `history -d N`- deletes entry `N`
- `history -a`-appends new history entries
- `history -n`- reads new history lines 
- `history -r`- reads the history file
- `!!`- repeat the previous commands
- `!50`- repeats the command history entry 50
### `alias`- creates a shortcut of a command
- `alias ll='ls -l'`- creates a temporary alias that lasts for the current session only.
- ` alias` -with no arguments lists all aliases
- `unalias ll`-removes it.
- `unalias -a` -removes all alias in the current terminal.
### `echo` (Print Text)
Prints arguments separated by spaces followed by a newline.
 
* `echo "text" > file.txt` — Overwrites a file with the string.
* `echo "text" >> file.txt` — Appends the string to the bottom of a file.
* `echo -e "Line 1\nLine 2"` — Enables interpretation of backslash escapes (`\n` newline, `\t` tab).
 
### `printf` (Formatted Print)
Prints formatted text strings reliably across all POSIX shells. Unlike `echo`, it **never** adds an automatic newline unless you include `\n`.
 
* `printf "%s has %d files\n" "$USER" 12`
  * `%s` — String placeholder.
  * `%d` — Signed integer placeholder.
  * `%.2f` — Floating-point number rounded to 2 decimal places.
  * `\n` — Explicit newline character.
 
### Text Editors
* **`nano`** — Beginner-friendly terminal editor with keyboard shortcuts displayed along the bottom (`Ctrl+O` to save, `Ctrl+X` to exit).
* **`vi` / `vim`** — Modal command-line text editors pre-installed on virtually every Linux server.
  * Press `i` to enter **Insert mode** (type text).
  * Press `Esc` to return to **Normal mode**.
  * Type `:w` + `Enter` to save, `:q` + `Enter` to quit, `:wq` to save and quit, or `:q!` to quit without saving.
 
---
