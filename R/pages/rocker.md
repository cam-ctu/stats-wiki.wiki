# Introduction

We want to have a standardised installation of R/RStudio to then be able to test the 
installation of this software, and also attempt to standardise and test the set of add-on packages.

Docker is a tool to allow such standardised instances of software in general. 
You have a docker desktop tool to allow it to use your hardware, download an "image" file and then 
run a "container". By magic you have in your browser the exact same software running.

Rocker is applying this general approach to R and RStudio. A git repository exists that creates the images building R/Studio
from scratch. We have our own copy of this (which is used to update ours) with some tailor-made choices
of packages.

# Initial Setup

1. [docker desktop](https://www.docker.com/products/docker-desktop/) Download docker desktop and setup and run
2. on a local drive create a "docker" folder. Make sure this is not being synched by onedrive or anything else.
3. create `.../docker/.config/rstudio` .  This allows you to save the configuration of rstudio.
4. copy into docker folder the two attached files  `compose.yaml` and `.env` from `/mnt/uni/STATISTICS/NON STUDY FOLDER/Software/docker`
5. edit `.env` with your userid and password,
6. edit compose.yaml from line 20 . This creates links from "real" folders on the left of ":" to virtual ones inside the docker container. The docker folder you created in b)  is "/spare_not_backup/docker"  on my home PC, for example.  Don't change the STATISTCS or CCTU lines. Ensure the line for .config/rstudio is correct. You might want to add other links to your local drives. Don't bother about onedrive- I never use it. 
7. If working remotely, ensure that the Cambridge University VPN is connected.
8. launch a command line inside the docker folder and run `> docker compose up -d`
9. after an initial download go to a browser and the page localhost:8787

Comment,  if you get something wrong with the mounting of drives,  then likely you are going to have to delete the container totally and start again. If you keep trying to connect, with an old faulty mount,  even if you correct everything, then it will stick with the faulty one and fail. There is no helpful error message to explain this.  Hence needing to delete.


# Updating versions

## Docker Image

We use the last-but-one version of R.  So each time a new version comes up we need to update the image. 

An announcement will be made to ensure that the [repository](https://github.com/cam-ctu/rocker_edit) is updated.

At that point you need to:

1. edit `compose.yaml` line 4 `image: shug0131/cctu:X.Y.Z` where X,Y,Z change. Currently it's 4.6.0 
2. Command line in the docker folder

```
> docker compose down 
> docker compose up -d
```

## R Packages

Now if you have used packages outside of the standard in-house set-up (so best to avoid if possible) then you will
need to update them. We recommend using `renv` package to manage this and keep your set of package versions reproducible.

See  /mnt/uni/STATISTICS/NON STUDY FOLDER/Guidelines/renv_cctu.pdf for advice.

For each project that is using renv, follow these steps.

* inside R run `> options(repos=Sys.getenv("CRAN"))`  a
* copy that line in to `.Rprofile` file, after  the `rsource("renv/activate.R")` line, as the order does matter here!
*  `> renv::install()`
* `> renv::snapshot()`
* check if anything else is suggest with `> renv::status()`

# Maintenance of repository

Looking after the [rocker edit](https://github.com/cam-ctu/rocker_edit) is best done by looking at the repository itself to understand how it works.

On a regular basis over night  it

* checks across various inputs for different version changes
* checks if the parent [rocker](https://github.com/rocker-org/rocker-versioned2) has changed
* If any thing has changed, then it will create a pull request to check if you want to accept the changes
Look at the files that have changed and in most cases just accept it. Simon get's emailed notifications of these steps.
* Images will be rebuilt as needed through github actions
* A few of the scripts copied from [rocker](https://github.com/rocker-org/rocker-versioned2) are edited to produce our in-house version
So do be aware of this by looking at [repo update](https://github.com/cam-ctu/rocker_edit/blob/master/.github/workflows/repo_update.yml) to see which files have `-master` or `-edit` appended. And then consider if you need to make manual edits.
* Have a look at [Edit](https://github.com/cam-ctu/rocker_edit/wiki/Edits) to see a detailed listing of the edited files, and a comparison to the original.  If the original changes with a repo_update then you may need to transfer this change manually to the edited version.
* Sometimes bugs arise, in the github actions, so compare to see what is happening in the [rocker](https://github.com/rocker-org/rocker-versioned2) actions and maybe raise issues.

# Testing of R

We test each version of the in-house image, by running all the installation test that are possible. This happens in a github repository
[testing repo](https://github.com/cam-ctu/rocker_uat) by workflow actions.
It should check for any updates overnight.  However it will stop doing this if nothing changes for 60 days. So do check and manually run them if needed.

The output is this website to record all the testing and its results

[Rocker UAT](https://cam-ctu.github.io/rocker_uat/default.html)


