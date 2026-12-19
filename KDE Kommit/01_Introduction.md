# Introduction
[Kommit](https://apps.kde.org/kommit/) is a Git GUI client developped by KDE for linux.

# How to set SSH key on linux

1. Run the following command on the terminal:
    
    ssh-keygen -t ed25519 -C "your@email"
    
    Press Enter for the default path. You can leave the passphrase empty for simplicity.

2. Run this following command to print the public ssh key:
    
    cat ~/.ssh/id_ed25519.pub
    
3. Copy the output. Go to **Github->Profile->Settings->SSH** and **GPG keys->New** SSH key

4. Add a **Title** to the key and **paste** the public .ssh key copied before into the key section. Click on Add SSH key.

5. Run the follwoing command on the terminal to trust Github and establish connection:
   
    ssh -T git@github.com

# How to check current branch
To check the current branch in Kommit check the status bar on the bottom right of the window, it should show something like: Current branch: main

# How to view the changed files
On the top left there is a button called Changed files

# How to reload the repository
On the top left menu navigate to File->Recent repos->Select the current repository
