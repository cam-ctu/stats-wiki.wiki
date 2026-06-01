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

**4. Step four** 

* Copy the output from step 3 and replace where there is XXXX  in .Renviron as shown below

<img width="724" height="241" alt="image" src="https://github.com/user-attachments/assets/9eb3f1c3-839e-41e3-b0ca-bb8fbf2e6f0e" />

**5. Step five** 

* Save the .Renviron close it.

**6. Step six**

The .Renviron file creates environment variables (https://en.wikipedia.org/wiki/Environment_variable)
but only on in the background automatically when starting up R. You can manually set them with >Sys.setenv(study_key=”XXXX” ), or simply restart R.

<img width="706" height="180" alt="image" src="https://github.com/user-attachments/assets/08aa9678-e882-4c0a-a0c1-894e21068a90" />

**7. Step seven** 

In the terminal window within R run the code below to get 7z extraction tools

`sudo apt-get update`

`sudo apt install p7zip-full`

<img width="940" height="126" alt="image" src="https://github.com/user-attachments/assets/43f55a42-00d3-4e5e-bef8-870ee153b514" />


**8. Step eight** 
* Run this code by first replacing password with actual password for file in #this case, Password= PgThbytwquyvshg , and the key=study_key 

#httr2::secret_encrypt("Password", "key") as shown below.

`httr2::secret_encrypt("PgThbytwquyvshg ", "study_key")`

#Output below. This breaks the password up into two parts: a string that you do save in code; plus a key string. The key string you create once and save in a special file that lives just on your PC.   If you put the two pieces together then the password is re-created. Delete from the File once you have run.  You must not save the actual password value directly.

<img width="672" height="48" alt="image" src="https://github.com/user-attachments/assets/8e490bff-91b3-4ed9-a8f7-42a3b646182d" />

**9. Step nine** 

* Copy the output from the step 8 and replace where there is YYYY and replace key with phosphate_key in this “httr2::secret_decrypt("YYYYY", "key")”
 
#Then run the code below to view the actual password for the encrypted file.

`httr2::secret_decrypt("PuBdKrSVxb7Nw0KhXbihSE6gdQyYycVrTcUGKQ0hjA","study_key")`

<img width="940" height="51" alt="image" src="https://github.com/user-attachments/assets/8e58280f-e9b8-4e95-9c5b-47883ce7847d" />

**10. Step ten**

 * Create a temporary directory

`tmp_dir <- tempdir()`

* Run the code below after replacing ZZZZ with the output in step 8 and key with phosphate_key as done in step 9 and 7zfilename with the actual encrypted 7z file..

##cmd <- paste0("7z e -p\"", httr2::secret_decrypt("ZZZZZZ", "study_key1"), "\" -o",tmp_dir," '", normalizePath(filepath),"7zfilename'")

#Decrypt a password-protected file

`cmd <- paste0("7z e -p\"",httr2::secret_decrypt("PuBdKrSVxb7Nw0KhXbihSE6gdQyYycVrTcUGKQ0hjA", "study_key"),"\" -o", tmp_dir," '",normalizePath(filepath) "/test.7z'")`

#To extract the file, run the code below:

`system(cmd)`

#output below;

<img width="940" height="537" alt="image" src="https://github.com/user-attachments/assets/b904f39a-2241-4469-a10d-3ef8fa0cce92" />

Don’t worry about the error; if you followed the steps correctly, you will see the new file being added to the files window list in R. In this case, 

“example_scan_data_.xlsx” was added.

#check the filenames created

`dir(tmp_dir)`

#Read the dataset depending on the format to your directory or temporal directory in case of blinded data

`data <- read.xlsx(file = file.path(tmp_dir, "example_scan_data_.xlsx"))`

##Delete extracted files ASAP once they are read into R

`unlink(tmp_dir, recursive=TRUE)`


**Reference**

#1. [(https://httr2.r-lib.org/reference/secrets.html)](url)

#2. Simon Bond

#3. Hudson Mumbole

###Copy and paste the code below and follow the instructions above
```
#To run this script please follow the instruction in the accompanying word document named "steps for handling passwords and zip_7z  files in R.doc"

#To run this script please follow the instruction in the accompanying word document named "steps for handling passwords and zip_7z  files in R.doc"

####---- set up file use once ----#####

#usethis::edit_r_environ(scope="user")

#the .Renviron  is in your /home directory within your instance of Rocker.

#It should not be on the shared group drive.  If you work in multiple locations

#you'll need to manually copy-paste between locations/drives

#httr2::secret_make_key()

#type in  ,  where XXXX is the output from the line above

#study_key= XXXXXX

#ctrl-s

#In the terminal window run

#Update package lists
#sudo apt install p7zip-full ##run this only if you installing for the first time

#sudo apt update

#Verify installation

#7z --version

#to get 7z extraction tool.

##DELETE THIS From the File once you have run .  You must not save the actual password value directly

##You can replace study in study_key with the name of the study for easy remembering 

##This example below is when you have encrypted file, use one if you just have one encrypted file

#httr2::secret_encrypt("password_file1", "study_key1")

#httr2::secret_encrypt("password_file2", "study_key2")

##DELETE DELETE DELETE #

#copy the outputs into code that uses the "password_file1"  values

#You can/must save the values of outputs from httr2::secret_encrypt()

##------ code to use in regular wokr  ----##

##You can first create a temporal directory if you are dealing with blinded data

#tmp_dir <- tempdir()

#cmd <- paste0("7z e -p\"", httr2::secret_decrypt("ZZZZZZ", "study_key1"), "\" -o",tmp_dir," '", normalizePath(filepath),"7zfilename'")

##This decrypts the encrypted file

#system(cmd)

#check the filenames created

#dir(tmp_dir)

#Read the dataset to your directory or temporal directory in case of blinded data

#data <-read.csv(file=file.path(tmp_dir, "7zfilename"))

##Delete extracted files ASAP once they are read into R

unlink(tmp_dir, recursive=TRUE)
```





