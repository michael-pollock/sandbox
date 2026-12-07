# C Projects

## compile.sh
compile.sh is a file used to compile and optionally run a c program. I have placed it here and create a symlink in the individual projects for easy access and global updates.

### Create a symlink in linux
To create a symlink, do the following:  
`ln -s /path/to/original /path/to/symlink`

For example, below is what I did to create the symlink in the intr_project folder. 

1) cd into intro_project
2) run the following:
 - `ln -s ../compile.sh compile`

To only compile the file, run `./compile filename.c`

To compile and run the file, run `./compile filename.c run`