# vi/vim Editor  Notes
- vi is a text editor that runs inside a terminal.
- vim is a improved vi
## 1.  vim modes
|mode|use|
|---|---|
|Normal Mode|used for navigating,deleting,coyping,pasting and commands|
|Insert Mode|used to enter a file and modifying text|
|Visual Mode|used to select text and lines|
|Command Mode|used to save,quit,search and replace|
- ### switch modes 
1. `Esc` - Return to Normal mode.
2. `i`,`o`,`A`,`O`,`I`,`a` - They enter Insert Mode.
3. `v` - enter Visual mode
4. `:` - enter the Command Mode
## 2.Opening files
- `vi file.txt`- when you want to open file and if it does not exist it will be created once you save.
## 3. Moving the cursor
|command|description|
|---|---|
|h|to move left|
|j|used to move down|
|k| used to move up|
|l| used to move right|
|w| move to the next word|
|b| move to the previous word|
|0| moves to the start of aline|
|$|move to the end of a line|
|(| position the cursor to the beginning of the current sentence|
|)|position the cursor to the beginning of the next sentence|
|{| moves a paragraph back|
|}| moves a paragraph forward|
|[[|moves a section back|
|]]|moves a section forward|
|gg|beginning of a file|
|G| the end of a file|
|ctrl + e|move screen down one line (without moving cursor)|
|Ctrl + y|move screen up one line (without moving cursor)|
|Ctrl + b|move screen up one page (cursor to last line)|
|Ctrl + f|move screen down one page (cursor to first line)|
|Ctrl + d| move cursor and screen down 1/2 page|
|Ctrl + u|move cursor and screen up 1/2 page|
- A number before a motion `5j` - moves five lines down.
## 4. Insert Text
|Command|Description|
|---|---|
|i|insert before the cursor|
|I |insert at the beginning of the line|
|a|insert (append) after the cursor|
|A| insert (append) at the end of the line|
|o|append (open) a new line below the current line|
|O|append (open) a new line above the current line|
|ea|insert (append) at the end of the word|
|Ctrl + h|delete the character before the cursor during insert mode|
|Ctrl + w|delete word before the cursor during insert mode|
|Ctrl + j| add a line break at the cursor position during insert mode|
|Ctrl + t|indent (move right) line one shiftwidth during insert mode|
|Ctrl + d| de-indent (move left) line one shiftwidth during insert mode|
|Ctrl + n|insert (auto-complete) next match before the cursor during insert mode|
|Ctrl + p|insert (auto-complete) previous match before the cursor during insert mode|
|Ctrl + rx |insert the contents of register x|
|Ctrl + ox|- Temporarily enter normal mode to issue one normal-mode command x.|
|Esc or Ctrl + c|exit insert mode|

## 5. Save,Quit and line numbers.
|Command|Description|type of mode|
|---|---|---|
|:w|saves the file|command-line mode|
|:w newname|saves the file under another name|command-line mode|
|:q|quit|command-line mode|
|:q!|quit without saving the changes|command-line mode|
|:wq|saves and exit|command-line mode|
|:x|save and exit |command-line mode|
|zz|saves and exit|nomal mode|
|zq|quit without saving the changes|normal mode|
|:wqa|save and quit on all tabs|command-line mode|
|:set number| shows the number lines|command-line mode|
|:set nonumber| hides the number lines|command-line mode|
|:e otherfile| open another file|command-line mode|

## 6. copying,pasting and deleting.
|command|description|type of mode|
|---|---|---|
|yy| (copy) a  currentline|normal mode|
|2yy |copy 2 lines|normal mode|
|yw|copy the characters of the word from the cursor position to the start of the next word|normal mode|
|yiw|copy word under the cursor|normal mode|
|yaw|copy word under the cursor and the space after or before it|normal mode|
|y$ or Y|yank (copy) to end of line|normal mode|
|p|paste the clipboard after cursor|normal mode|
|P |paste before cursor|normal mode|
|gp|paste the clipboard after cursor and leave cursor after the new text|normal mode|
|gP|paste before cursor and leave cursor after the new text|normal mode|
|x|delete the character under the cursor|normal mode|
|D|delete to the end of the line|normal mode|
|dd|delete (cut) a line|normal mode|
|2dd|delete (cut) 2 lines
|dw |delete (cut) the characters of the word from the cursor position to the start of the next word|normal mode|
|diw|delete (cut) word under the cursor|normal mode|
|daw |delete (cut) word under the cursor and the space after or before it|normal mode|
|:3,5d|delete lines starting from 3 to 5|command-line mode|
|:.,$d|From the current line to the end of the file|command-line mode|
|:.,1d|From the current line to the beginning of the file|command-line mode|
|:g/{pattern}/d|delete all lines containing pattern|command-line mode|
|:g!/{pattern}/d|delete all lines not containing pattern|command-line mode|
## 7. undo and redo
|commands|description|type of mode|
|---|---|---|
|u|undo|normal mode|
|Ctrl+r|redo|normal mode|
|.|repeat the last command|normal mode|
|U|restore last changed line|normal mode|
## 8. Text Editing
|command|description|type of mode|
|---|---|---|
|r|replace a single character.|normal mode|
|R|replace more than one character, until `ESC` is pressed.|normal mode|
|J|join line below to the current one with one space in between|normal mode|
|gJ|join line below to the current one without space in between|normal mode|
|gwip|reflow paragraph|normal mode|
|g~|switch case up to motion|normal mode|
|gu|change to lowercase up to motion|normal mode|
|gU|change to uppercase up to motion|normal mode|
|cc|change (replace) entire line|normal mode|
|c$ or C|change (replace) to the end of the line|normal mode|
|ciw|change (replace) entire word|norml mode|
|cw or ce|(replace) to the end of the word|normal mode|
|s|delete character and substitute text (same as cl)|normal mode|
|S|delete line and substitute text (same as cc)|normal modee|
|xp|transpose two letters (delete and paste)|normal mode|
## 9. searching and replacing
|command|description|type of mode|
|---|---|---|
|/pattern|search for pattern|normal mode|
|?pattern|search backward for pattern|normal mode|
|\vpattern|'very magic' pattern: non-alphanumeric characters are interpreted as special regex symbols (no escaping needed)|normal mode|
|n|repeat search in same direction|normal mode|
|N|repeat search in opposite direction|normal mode|
|:%s/old/new/g|replace all old with new throughout file|command-line mode|
|:%s/old/new/gc|replace all old with new throughout file with confirmations|command-line mode|
|:noh[lsearch]|remove highlighting of search matches|command-line mode|
|*|searches for the word under the cursor|command-line mode|
-  Add `c (/gc)`to be asked for confirmation on each one.
## 10 Visual Mode
1. `v`-enters the visual mode.
2. Difference

|command|description|
|---|---|
|v|used to select a character|
|V(capital V)|used to select the entire line|
|ctrl +v|enters the visual block mode which allows you to select a rectangular block of text|
3. how to select a word,an entire line,multiple lines
- To select a word or a characters:press `v` and move the cursor.
- To select an entire line :press `V`.
- To select multiple lines:press `v`,and the use `j` or`k` to extend solution.
- `viw`-selects a word under the cursor.

4. Delete and Copy

|command|description|
|---|---|
|d|delete selected area|
|y|copy selected text|

5. how to exit visual mode.
`Esc`
6. how to select multiple lines and indent them simultaneously
- use `v` to enter visual mode and use `j` to move and press `>` to indent the selected lines.

7. how to select a rectangular block of text and delete
- `ctrl+v`- this allows you to enter the rectangular block visual mode and `d` deletes the selected block.
8. how to replace selected text with new content
- `v`- enter and select text in the visual mode and`c` to change the selected text.
9. how to select he entire paragraph
- `vip` -v -enters the visual mode
 - i-means inside
 - p- represents the paragraph
10. selecting a text from the cursor to end of a line
- `v$`
11. copy a selected block.
- `ctrl+v`- allows you to select a block.
- `y`-used to copy the selected block
- `p`-used to paste the copied block.


## 11. Command-line mode
1. how to enter command-line mode -
`:`
2. saving a file -
`:w`

3. exiting without saving the changes -
`:q!`

4. save and exit -`:wq`

5. search for specific word - `/lifeboat`

6. navigating between search results.

|command|function|
|---|--|
|n|go to next search results|
|N|go to previous search result|

7. replacing a specific word through the file
`:%s/lifeboat/moodle/g`

8. display line numbers
`:set number`
9. saving a file under different name
- `:w newname`
10. how to open another file without exiting the current vim
- `:e filename.txt`
11. how to switch between multiple open files
- `:bn`- moves to the next file.
- `:bp`-moves to the previous file
- `:ls`-list open buffer
- `:bd`- deletes the buffer
12. how to execute a shell command
- `:!command`
13. how to replace a word only within specific range
- `:10,20s/old/new/g`
14. how to replace  a word in the current line
- `:s/old/new/g`
15. asking for confirmation before replacing
- `:%s/old/new/gc` -%-means the entire file
- c-means  confirmation
16. searching a word while ignoring case sensitivity
- `/word\c`
17. searching for a word and highlighting
all matching occurrences
- `:set hlsearch`- enables search highlighting
- `/word`-search for the word
18. removing the search highlighting
- `:nohlsearch`- removes the search highlighting
19. sorting lines alphabetically
- `:sort`
20. display current file full path
- `:echo expand('%:p')`
21. how to set automatic indentation
- `:set autoindent`
22. how to run orexecute a sequence of vim commands on the command line
- `vim -c ":%s/old/new/g" file.txt`

## 12. Opening a protected file
- This is a file owned by root
`vi /etc/host` -opens fine and allows you to edit but `:w` -when savings fails with a permission error.
- `:w !sudo tee %` -saves the file .
- `sudo vi /etc/hosts`- open the file with administrator privileges
allowing `:w` to work.

## 13. swap files
- A swap file is a temporary hidden file created by vim to help protect unsaved work `.swp`show up with `ls -a`

- **swap files options**

|option|function|
|---|---|
|R|recover unsaved work|
|Q|quit|
|D|delete the swap file|

## 14. creating a vim configuration file(.vimrc)
- `~/.vimrc` is a configuration file that allows you to customize vim.
- `vi ~/.vimrc` this is how to open the file.
- `source $VIMRUNTIME/defaults.vim` - this loads the default settings.

## 15. Indication text
|command|function|
|---|---|
|>> |indent (move right)  a line |
|<<|de-indent (move left) line|
|>%|indent a block with () or {} (cursor on brace)|
|<%|de-indent a block with () or {} (cursor on brace)|
|>ib|indent inner block with ()|
|>at|indent a block with <> tags|
|3==|re-indent 3 lines|
|=%|re-indent a block with () or {} (cursor on brace)|
|=iB|re-indent inner block with {}|
|gg=G|re-indent entire buffer|
|]p| paste and adjust indent to current line|

