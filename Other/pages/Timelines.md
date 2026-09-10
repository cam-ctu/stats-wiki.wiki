# Overview


We want to capture the key dates, milestones and stats outputs within each study. 
This is to identify any clashes between studies' requirements, and enable oversight in 
choosing who is working on which studies.

## Database

The key data is catpured within an Access DB which lives only on the university drive at
`V:/STATISTICS/NON STUDY FOLDER/Work Load/timelines/Timlines.accdb`.  The database automatically exports
a copy in xml format, for use by the visualistion tool, when it is closed. 

This does require some setup steps. Then it is important to keep the information regularly updated, say monthly.
Ask coordinators for the initial estimated dates, and then any revisions. Generally, all dates will be uncertain and subject to change.
Don't deal with this by not entering a value (at the very least for start and end of a study), but put in a guess for a date.

The database is relational, with statisticians, studies, and task having their own tables. Use the form view to enter data, do not edit tables .

## Visualisation

The data are read into R and displayed in a figure. This has been embedded into a 
shiny app to allow an interface to de/select statistician and change date ranges.

Initially it was deployed as a Docker image, but this has proven too fragile. Now it lives as 
a shinylive [app](https://cam-ctu.github.io/timelines/). The processing is done within your browser.  

The code is in  this [repo](https://github.com/cam-ctu/timelines)

# Detailed Instructions

## Access DB

* Enter data by opening the TimeLines.accdb  .
* Use the navigation buttons at the very bottom of the screen to find your study
or create a new study at the end.
* Each row in the Timelines Box must have the first three columns completed.
* Use the tab button to get to the next column.
* Use the drop down button to select, rather than typing.


The data is sent to the visualisation app by exporting to a file "timelines.xml".
This should be created automatically on closing the access DB.  But you need to give permission

## Access DB Permissions

To set up 

* File> options > Trust Centre >Trust Center Settings > trusted locations> Add New Location
* Browse to \\ifs-prod-1160-cifs.ifs.uis.private.cam.ac.uk\CCTU\
* Tick Subfolders of this location are laso trusted > OK
* Tick "Allow Trusted Locatiosn on my network (not recommended)"
* Macro Settings > Enable All macros.

## Visualisation App


* Direct your browser to [timelines app](https://cam-ctu.github.io/timelines/)
* Select the file in this directory "timelines.xml"
