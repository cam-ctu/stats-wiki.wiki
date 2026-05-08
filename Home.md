This wiki is to document and provide training for detailed technical aspects of work within Statistics team at Cambridge Clinical Trials Unit.

It is meant to be editable by anyone within the team. The wiki has to be publicly visible (as it's free on github), so don't put anything remotely sensitive on here.


The content should be more specific than is contained in our SOPs, and is meant as guidance rather than strict instructions. It should be readable by someone new to the job.  Do not put trial-specific details on here, but rather record in the relevant folder. But if a general lesson can be learnt to be share to future trials, then by all means put it here. 

It is intended to be structured to have at most 3 levels, with this single page being the first level. 

# How to Contribute

Simply ensure with the admin that you have been given write permissions. Then you can directly click on the "edit" button to make changes to any existing page. This is definitely what we want you to do to improve the explanation or add details or...

Creating entirely new pages, or groups of pages as a topic is more involved. 
Suggest to use the functions in the "tools.R" file  `make_page()` and `make_topic()` as these 
will make checks and create the required folders and files using a `.template.md` file. Any changes to the footer or top level sidebar need to be done manually, if you create a new topic.
All within a local version of the repository. 

But if you want to do this manually read on.

I've decided on a 3-level hierarchical structure, which is how the underlying folder structure is set up

* Home page at the top.
* Topic-level folders, with a sub page inside giving an overview of the topic. The folder and the sub-page must have the same name and be unique, e.g. "R" is the folder and "R/R.md" is the subpage.  
* Any folder names starting with "_" will be ignored in the navigation  footers and sidebars. 
* Inside each topic-level folder is a subfolder called "pages"  and within this are individual pages where most of the useful information is kept. The file name sets the title in the wiki page and must be unique _across the entire wiki site_ .

The navigation in the footers and sidebars is auto-generated using a github action run from the parent [repository](https://github.com/cam-ctu/stats-wiki) and the "build_navigation.R" script kept within the wiki repository. It is very dependent on respecting the structure above. 

So to create a new page or topic,  you have to locally clone the wiki repository `https://github.com/cam-ctu/stats-wiki.wiki.git`,  and then create new folders and/or files. A local copy is present on the university drive at "V:\STATISTICS\NON STUDY FOLDER\Guidelines\stats-wiki.wiki". Commit the changes in git and push back to github.  The navigation should get automatically updated.
