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
## 10. File Permissions and Ownership

Linux uses *permissions* to control who can read, write, and execute files.

### 10.1 Understanding Permissions

There are three main permission types:

| Permission | Symbol | Meaning |
|---|---|---|
| Read | r | Allows reading a file |
| Write | w | Allows modifying a file |
| Execute | x | Allows executing a file |

There are three main user categories:

| Category | Meaning |
|---|---|
| u | Owner of the file |
| g | Group associated with the file |
| o | Other users |
| a | All users |

*Example permission:*

```
-rwxr-xr--
```

This means:

- *Owner:* Read, write, and execute.
- *Group:* Read and execute.
- *Others:* Read only.

### 10.2 The chmod Command

The *chmod* command changes file permissions.

*Syntax:*

```
chmod permissions filename
```

#### Symbolic Method

| Command | What it does |
|---|---|
| chmod u+x file.sh | Gives the owner execute permission |
| chmod g+w file.txt | Gives the group write permission |
| chmod o-r file.txt | Removes read permission from others |
| chmod a+x file.sh | Gives everyone execute permission |
| chmod u=rw file.txt | Gives the owner read and write permissions |

#### Numeric Method

| Number | Permission |
|---|---|
| 4 | Read |
| 2 | Write |
| 1 | Execute |
| 0 | No permission |

Common combinations:

| Number | Permission |
|---|---|
| 7 | Read, write, execute |
| 6 | Read and write |
| 5 | Read and execute |
| 4 | Read only |
| 0 | No permission |

*Examples:*

```
chmod 755 script.sh
chmod 644 file.txt
chmod 700 private.sh
```

- *755:* Owner has full permissions; group and others can read and execute.
- *644:* Owner can read and write; group and others can read.
- *700:* Only the owner has read, write, and execute permissions.

### 10.3 The chown Command

The *chown* command changes file ownership.

*Syntax:*

```
chown username file.txt
```

*Examples:*

```
chown username file.txt
chown username:groupname file.txt
chown -R username folder/
```

### 10.4 The chgrp Command

The *chgrp* command changes the group ownership of a file.

*Syntax:*

```
chgrp groupname filename
```

*Example:*

```
chgrp developers file.txt
```



## 12. Archives, Downloads, and Remote Machines

### 12.1 The tar Command

The *tar* command creates and extracts archive files.

| Command | What it does |
|---|---|
| tar -cvf archive.tar folder/ | Creates an archive |
| tar -xvf archive.tar | Extracts an archive |
| tar -czvf archive.tar.gz folder/ | Creates a compressed archive |
| tar -xzvf archive.tar.gz | Extracts a compressed archive |
| tar -tvf archive.tar | Lists archive contents |

*Examples:*

```
tar -cvf backup.tar Documents/
tar -xvf backup.tar
tar -czvf backup.tar.gz Documents/
tar -xzvf backup.tar.gz
```

### 12.2 The wget Command

The *wget* command downloads files from the internet.

*Syntax:*

```
wget URL
```

*Examples:*

```
wget https://example.com/file.zip
wget -O myfile.zip https://example.com/file.zip
wget -c https://example.com/file.zip
```

- -O: Saves the download using a specified filename.
- -c: Continues an interrupted download.

### 12.3 The curl Command

The *curl* command transfers data to or from a server.

*Examples:*

```
curl https://example.com
curl -O https://example.com/file.zip
curl -o output.html https://example.com
curl -I https://example.com
```

- -O: Saves the file using its original filename.
- -o: Saves the file using a specified filename.
- -I: Displays HTTP response headers.

### 12.4 The scp Command

The *scp* command securely copies files between local and remote machines using SSH.

*Syntax:*

```
scp source destination
```

Copy a local file to a remote machine:

```
scp file.txt username@192.168.1.10:/home/username/
```

Copy a remote file to your local machine:

```
scp username@192.168.1.10:/home/username/file.txt .
```

Copy a directory:

```
scp -r folder/ username@192.168.1.10:/home/username/
```
### the `rsync`- copies and synchronizes folders, transferring only what changed,
|options|meaning|
|---|---|
|-a| preserves permissions and times|
|-v| verbose. displays details of what is being transferred|
|-av| combines the archive mode and the verbose|
- `rsync -av ~/Documents/ user@server:/backups/documents/`
### the `ssh`- secure shell
- `ssh`- securely log in to a remote machine

|options|meaning|
|---|---|
|-L|forwards a local port to a remote port|
|-N| runs no remote command (port forwarding only)|
|-f| sends ssh to the background|
|-T|disables pseudo-terminal allocation|
|-q| quiet mode.|

#### `ssh-keygen`
- generates `ssh` in pairs `~/.ssh`
- `ssh-keygen -t ed25519`- creates `id_ed25519`

## 13. Pipes, Wildcards, and Redirection

### 13.1 Pipes (|)

A *pipe* sends the output of one command as input to another command.

*Example:*

```
ls -l | less
```

Other examples:

```
cat names.txt | sort
ps aux | grep firefox
ls -l | wc -l
```

### 13.2 Redirection

Redirection changes where command output goes.

| Symbol | Meaning | Example |
|---|---|---|
| > | Redirects output and overwrites a file | ls > files.txt |
| >> | Appends output to a file | date >> log.txt |
| < | Takes input from a file | sort < names.txt |
| 2> | Redirects error messages | ls missing 2> error.txt |
| &> | Redirects standard output and errors | command &> output.txt |

### 13.3 Wildcards

*Wildcards* help match multiple filenames.

| Wildcard | Meaning | Example |
|---|---|---|
| * | Matches any number of characters | ls *.txt |
| ? | Matches exactly one character | ls file?.txt |
| [abc] | Matches one character from the set | ls file[abc].txt |
| [0-9] | Matches one digit | ls file[0-9].txt |

*Examples:*

```
ls *.txt
ls *.pdf
rm file?.txt
cp image[1-3].jpg backup/
```

## 14. Variables and Command Substitution

### 14.1 Variables

Variables store information that can be reused.

*Syntax:*

```
variable_name=value
```

*Example:*

```
name="John"
age=25

echo $name
echo $age
```

*Important:* Do not put spaces around the equals sign when assigning a variable.

Correct:

```
name="John"
```

Incorrect:

```
name = "John"
```

### 14.2 Environment Variables

*Environment variables* store information used by the shell and other programs.

| Variable | Meaning |
|---|---|
| $HOME | Home directory |
| $USER | Current username |
| $PATH | Directories searched for executable commands |
| $PWD | Current working directory |
| $SHELL | Current user's shell |
| $HOSTNAME | Computer hostname |

*Examples:*

```
echo $HOME
echo $USER
echo $PATH
echo $PWD
```

To create an environment variable:

```
export COURSE="Linux"
```

### 14.3 Command Substitution

*Command substitution* allows you to store the output of a command inside a variable.

*Syntax:*

```
variable=$(command)
```

*Example:*

```
today=$(date)
echo "$today"
```

Another example:

```
files=$(ls)
echo "$files"
```

## 15. The cut Command

The *cut* command extracts specific sections of each line in a file.

It is commonly used to extract fields separated by delimiters.

*Syntax:*

```
cut [options] filename
```

| Command | What it does |
|---|---|
| cut -c 1-5 file.txt | Extracts characters 1 to 5 |
| cut -d "," -f 1 file.csv | Extracts the first comma-separated field |
| cut -d ":" -f 1 /etc/passwd | Extracts the first colon-separated field |
| cut -d "," -f 1,3 file.csv | Extracts fields 1 and 3 |
| cut -d "," -f 2- file.csv | Extracts the second field to the end |

*Important options:*

- -c: Selects characters.
- -d: Specifies the delimiter.
- -f: Selects fields.

*Example file (students.csv):*

\text
John,20,Nairobi
Mary,22,Mombasa
Peter,19,Kisumu
\

*Commands:*

```
cut -d "," -f 1 students.csv
cut -d "," -f 2 students.csv
cut -d "," -f 1,3 students.csv
```

## 16. The sed Command

The *sed* command is a stream editor used to search, replace, delete, and modify text.

*Syntax:*

```
sed [options] 'command' filename
```

### 16.1 Replacing Text

Replace the first occurrence of a word on each line:

```
sed 's/old/new/' file.txt
```

Replace all occurrences on each line:

```
sed 's/old/new/g' file.txt
```

Modify the original file:

```
sed -i 's/old/new/g' file.txt
```

### 16.2 Deleting Lines

Delete the third line:

```
sed '3d' file.txt
```

Delete lines containing a particular word:

```
sed '/error/d' file.txt
```

Delete empty lines:

```
sed '/^$/d' file.txt
```

### 16.3 Printing Specific Lines

Display only the second line:

```
sed -n '2p' file.txt
```

Display lines 2 to 5:

```
sed -n '2,5p' file.txt
```

### 16.4 Useful sed Symbols

| Symbol | Meaning |
|---|---|
| s | Substitute text |
| g | Replace all occurrences on a line |
| d | Delete a line |
| p | Print a line |
| -i | Edit the original file |
| -n | Suppress automatic printing |

## 17. The awk Command

The *awk* command is a text-processing tool used to search, extract, and manipulate structured text.

It is especially useful for working with *columns and fields*.

*Syntax:*

```
awk 'pattern { action }' filename
```

### 17.1 Printing Columns

Example file:

\text
John 20 Nairobi
Mary 22 Mombasa
Peter 19 Kisumu
\

Print the first column:

```
awk '{print $1}' students.txt
```

Print the second column:

```
awk '{print $2}' students.txt
```

Print the first and third columns:

```
awk '{print $1, $3}' students.txt
```

### 17.2 Using a Delimiter

For comma-separated files:

```
awk -F "," '{print $1}' students.csv
```

Print the first and second fields:

```
awk -F "," '{print $1, $2}' students.csv
```

### 17.3 Filtering Data

Display records where the second field is greater than 20:

```
awk '$2 > 20' students.txt
```

Display records where the first field is John:

```
awk '$1 == "John"' students.txt
```

### 17.4 Using BEGIN and END

- BEGIN runs before processing the file.
- END runs after processing the file.

*Example:*

```
awk 'BEGIN {print "Student List"} {print $1} END {print "Finished"}' students.txt
```
### 17.5 Useful AWK Variables

| Variable | Meaning |
|---|---|
| $0 | Entire current line |
| $1 | First field |
| $2 | Second field |
| $3 | Third field |
| NF | Number of fields in the current line |
| NR | Current record or line number |
| FS | Input field separator |
| OFS | Output field separator |

## 18. Bash Scripting

*Bash scripting* allows you to write a sequence of commands in a file and execute them together.

### 18.1 Creating a Bash Script

Create a file:
```
\bash
nano script.sh
\
```
Add the following code:
```
\bash
#!/bin/bash

echo "Hello World"
echo "Welcome to Linux"
\
```
Save the file.

Make it executable:
```
\bash
chmod +x script.sh
\
```
Run the script:
```
\bash
./script.sh
\
```
### 18.2 The Shebang

The first line of a Bash script is called the *shebang*.
```
\bash
#!/bin/bash
\
```
It tells the operating system which interpreter should run the script.

### 18.3 Variables in Scripts
```
\bash
#!/bin/bash

name="John"

echo "My name is $name"
\
```
### 18.4 User Input

The *read* command collects input from the user.
```
\bash
#!/bin/bash

echo "Enter your name:"
read name

echo "Hello $name"
\
```
### 18.5 If Statements

*If statements* allow a script to make decisions.

*Syntax:*
```
\bash
if [ condition ]
then
    commands
else
    commands
fi
\
```
*Example:*
```
\bash
#!/bin/bash

read -p "Enter your age: " age

if [ "$age" -ge 18 ]
then
    echo "You are an adult"
else
    echo "You are under 18"
fi
\
```
### 18.6 Comparison Operators

| Operator | Meaning |
|---|---|
| -eq | Equal to |
| -ne | Not equal to |
| -gt | Greater than |
| -lt | Less than |
| -ge | Greater than or equal to |
| -le | Less than or equal to |

For string comparisons:

| Operator | Meaning |
|---|---|
| = | Strings are equal |
| != | Strings are not equal |
| -z | String is empty |
| -n | String is not empty |

### 18.7 Loops

Loops repeat commands.

**For loop:**
```
\bash
#!/bin/bash

for i in 1 2 3 4 5
do
    echo "$i"
done
\
```
**While loop:**
```
\bash
#!/bin/bash

count=1

while [ "$count" -le 5 ]
do
    echo "$count"
    count=$((count + 1))
done
\
```
### 18.8 Functions

Functions allow you to reuse blocks of code.
```
\bash
#!/bin/bash

greet() {
    echo "Hello Linux"
}

greet
\
```
### 18.9 Exit Status

Every command returns an *exit status*.

- 0 means success.
- A non-zero value usually means an error or unsuccessful operation.

*Example:*
```
\bash
ls
echo $?
\
```
### 18.10 Useful Bash Special Variables

| Variable | Meaning |
|---|---|
| $0 | Script filename |
| $1 | First argument |
| $2 | Second argument |
| $# | Number of arguments |
| $@ | All arguments |
| $? | Exit status of the last command |
| $$ | Process ID of the current shell |

*Example:*
```
\bash
#!/bin/bash

echo "Script name: $0"
echo "First argument: $1"
echo "Second argument: $2"
echo "All arguments: $@"
\
```
Run:
```
\bash
./script.sh John 25
\
```
## 19. File and Directory Information

These commands provide information about files, directories, and disk usage.

| Command | What it does | Example |
|---|---|---|
| file | Identifies a file type | file image.jpg |
| stat | Displays detailed file information | stat file.txt |
| du | Shows directory or file space usage | du -sh Documents/ |
| df | Displays filesystem disk space | df -h |
| wc | Counts lines, words, and bytes | wc file.txt |
| wc -l | Counts lines | wc -l file.txt |
| wc -w | Counts words | wc -w file.txt |
| wc -c | Counts bytes | wc -c file.txt |
| basename | Displays a filename without its directory path | basename /home/user/file.txt |
| dirname | Displays the directory part of a path | dirname /home/user/file.txt |

## 20. Basic System Information Commands

| Command | What it does |
|---|---|
| whoami | Displays the current username |
| who | Displays logged-in users |
| id | Displays user and group IDs |
| uname | Displays system information |
| uname -a | Displays detailed system information |
| hostname | Displays the computer name |
| date | Displays the current date and time |
| cal | Displays a calendar |
| uptime | Shows how long the system has been running |
| clear | Clears the terminal screen |
| man | Displays a command's manual |
| whatis | Gives a short description of a command |
| which | Shows the location of an executable |
| whereis | Locates a command's binary, source, and manual files |

*Examples:*

\bash
whoami
id
uname -a
hostname
date
uptime
man ls
which python
\

## 21. Important Linux Concepts

### 21.1 Absolute Paths

An *absolute path* starts from the root directory /.

*Example:*

\text
/home/john/Documents/notes.txt
\

### 21.2 Relative Paths

A *relative path* starts from the current working directory.

*Example:*

\text
Documents/notes.txt
\

### 21.3 Special Directory Symbols

| Symbol | Meaning |
|---|---|
| / | Root directory |
| ~ | Home directory |
| . | Current directory |
| .. | Parent directory |
| - | Previous working directory when used with cd |

### 21.4 Standard Streams

Linux commands commonly use three standard streams.

| Stream | Number | Meaning |
|---|---|---|
| Standard input | 0 | Receives input |
| Standard output | 1 | Displays normal output |
| Standard error | 2 | Displays error messages |

## 22. Quick Revision Table

| Command | Main purpose |
|---|---|
| pwd | Show current directory |
| ls | List files |
| cd | Change directory |
| tree | Display directory structure |
| cat | Display file contents |
| less | View files page by page |
| head | Show first lines |
| tail | Show last lines |
| grep | Search text |
| find | Search for files and directories |
| sort | Sort lines |
| uniq | Identify or remove adjacent duplicates |
| diff | Compare files |
| cut | Extract fields or characters |
| wc | Count lines, words, and bytes |
| touch | Create an empty file |
| mkdir | Create directories |
| cp | Copy files and directories |
| mv | Move or rename files |
| rm | Delete files |
| rmdir | Delete empty directories |
| echo | Display or write text |
| nano | Edit text files |
| chmod | Change permissions |
| chown | Change ownership |
| alias | Create command shortcuts |
| history | Display command history |
| tar | Archive files |
| wget | Download files |
| curl | Transfer data |
| scp | Securely copy files remotely |
| sed | Edit text streams |
| awk | Process structured text |
| df | Display disk space |
| du | Display file and directory sizes |
| whoami | Display current username |