# RegEX Notes
- RegEX is a pattern used to search, match, extract or replace text in large files or data set.
## 1.RegEX flavors
- RegEX flavors is a particular version or implementation of regular expression syntax.

|RegEX flavor|meaning|example|
|---|---|---|
|BRE(Basic Regular Expressions)|some special characters like `+,?,{}`may need a backlash for them to have there special meaning|`a\+`-matches one or more `a`|
|ERE(Extended Regular Expressions)|it allows operators like `+,?`to work without a backlash|`a+`-matches one or more `a`|
|PCRE(Perl-Compatible Regular Expressions)|it supports features like `lookbehind,lookforward `and `non-capaturing groups`|`foo(?=bar)`matches `foo` when it is followed by `bar`|
|Javascript RegEX|RegEX used in javascript to search, match or replace text in programs.|`\d+/g`find one or more digit in all occurance|
|Python RegEX|RegEX used in python through the `re` module to search,match or replace text|`re.findall(r'\d+',text)finds all sequences of digits|

## 2. RegEX Metacharacters and literals
|name|symbol|example|function|
|---|---|---|---|
|the dot|`.`|c.t|represents a single character|
|caret|`^`|^hello ,[^ABC]|- ^hello -matches the word hello at the start of a line ,-[^ABC]- matches any single character except the A,B or C.|
|dollar sign|`$`|\w+$|it shows the end of a line|
|backlash|`\`|\.|used to escape special characters|
|square brackets|`[]`|[ABC],[a-z],[0-9],[a-zA-Z0-9]|define a character set that matches one character from a set|
|hexadecimal digits|`[0-9a-fA-F]`|it matches one hexadecimal digits|
### other metacharacters
- `\.`- literal dot

- `\(`- literal opening parenthesis
- `\d`-a digit
- `\\`-a literal backlash
- `|`- a vertical bar it represents or.
## p
- POSIX -`[[:digit:]]`- any digit 0-9.
## 2. Quantifiers -How many times
|quantifier|meaning|example|
|---|---|---|
|`*`| means zero or nothing occurance|`f*`|
|`+`| means one or more occurances|`f+` at least one character|
|`?`|means zero or one occurance.it makes a character optional|`colou?r` matches `color`and`colour`|
|`z{3}`|matches exactly z three times|`zzz`|
|`z{2,}`|matches z exactly
two times|`zz`|
|`z{2,4}`|matches between 2 and 4| 2 to 4|

