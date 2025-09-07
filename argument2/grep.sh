# grep [options] pattern [file...]
grep "apple" fruits.txt

# fruits.txt
apple
orange
melon
apples
Apple


# -i: Makes the search case-insensitive.
grep -i "apple" fruits.txt

# -v: Inverts the match, showing lines that do not contain the pattern.
grep -v "apple" fruits.txt

# -r or -R: Recursively searches directories.
grep -r "apple" /path/to/directory

# -l: Lists file names only if the file contains the pattern.
grep -l "apple" /path/to/directory/*

# -n: Displays line numbers alongside each matching line.
grep -n "apple" fruits.txt

# -c: Counts the number of lines that match the pattern.
grep -c "apple" fruits.txt

# using pipe
cat fruits.txt | grep "apple"

# regular expression
grep -E "appl(e|es)" fruits.txt
