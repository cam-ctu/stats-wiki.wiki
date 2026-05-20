Basic concepts

* Want to enable reproducible code
* Want to put this on github
* Want to avoid giving out passwords.  So use  the [secret management](https://httr2.r-lib.org/articles/wrapping-apis.html#secret-management)
* Only save a temporary copy of the decompressed zip folder.  There are  tools to do the unzipping.  But need to use tempfolder in R as well.


This document highlights the steps to take in handling passwords from encrypted zip files in R. The password should be a combination of alpha-numerical no special characters for R to work properly.
The file and the password used in this are just for demonstration purposes. 
I will use a file named test.7z with a password PgThbytwquyvshg as an illustration file
#File name=test.7z,  password_file1= PgThbytwquyvshg 

**1. First step**
* Open a new R script

**2. Second step** 
* Run the code below which opens up .Renviron

`usethis::edit_r_environ(scope="user")`

The output from the command above is shown below:
<img width="850" height="292" alt="image" src="https://github.com/user-attachments/assets/efcd7cc2-d3e7-4251-8dac-340453603599" />

In the .Renviron write as shown below. It can be any study key, not just limited to phosphate

<img width="730" height="223" alt="image" src="https://github.com/user-attachments/assets/09d54077-a962-470c-b65a-20ea5650427b" />

The .Renviron  is in your /home directory within your instance of Rocker.
It should not be on the shared group drive.  If you work in multiple locations
you'll need to manually copy-paste between locations/drives

**3. Third step** 
* Go back to the R script and run the code below just once.

`httr2::secret_make_key()`

The output from the above command is show below.

<img width="495" height="78" alt="image" src="https://github.com/user-attachments/assets/5542fafc-422e-4d1f-ac6f-4df372627f51" />



