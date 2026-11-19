If working in an R project for a study report, then use `cctu::gitcheck()` to see if you have any problematic files.

If you want to stop tracking a file, one that was added by accident then there are three key steps

## Remove from current repository

Simple command line `> git rm --cache  filename`

And then commit the repository and psuh to github.

## Add a .gitignore line

Edit or create a .gitignore file.  These can be nested within folder and have mulitiple documents. I recommend keeping the .gitignore nearby to the relevant folders, rather than trying to have a global file at the top level.  See online guidance about filename patterns to ignore a folder, or any file with a given file-extension. 

## Remove from history

THis is the hardest part. Generally you want to remove a file from ever having existed, if it is confidential.  But a key feature of git is to facilitate any previous version, which includes the troublesome file.  A specific tool has been written to overwrite the history.


* Download from https://rtyley.github.io/bfg-repo-cleaner/
* Install java as well
* Close github desktop and work on command line
* Need the jar file to live at the level above the repo folder 
```
> java -jar bfg-1.14.0.jar --delete-files filename  repo_folder
> cd repo_folder
> git reflog expire --expire=now --all && git gc --prune=now --aggressive
> git push --force
```

You may need to create a PErsonal Access token, with write permissions, you do this inside Github,  and then use your username, and the string that is generated as teh personal access token, as your password,  in the dialogue from the last command.  Do not try to use githubdesktop for this last step, as it breaks all the previous steps!



