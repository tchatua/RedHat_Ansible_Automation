# Deploying files to Managed hosts

## Goal:
- Deploy, 
- manage, 
- and adjust files on hosts managed by Ansible

## Modifying and copying files to hosts
- Red Hat Ansible Engine ships with a large collection of modules(The module library) 
- Modules are developed as part of the upstream Ansible project
- The files modules library includes modules allowing me to accomplish most tasks related to Linux file management such as:
    - Creating files
    - Copying files
    - Editing files
    - Modifying files permissions and other attriubutes offiles

## Commonly used files modules

> blockinfile
- Insert, 
- update, 
- or remove a block of multiline text surrounded by customized maker lines

> file
- Set attributes such as:
    - permissions, 
    - ownership, 
    - SELinuix contexts, 
    - and time stamps of regular files, 
    - symlinks, 
    - hard links, 
    - and directories
- File module can :
    - create or rermove regular file, 
    - symlinks, 
    - hard links, 
    - and directories
- A number of other file-related modules support the same options to set attributes as the file modules, including the copy module

> copy
- Copy a file from the local or remote machine to a location on a managed host
- Similar to the file module, the copy module can also set file attributes, including SELinux context

> fetch
- This module work like a copy module, but in reverse.
- This module is used for fecttching file from remote machinesto the control node and storingthem in a file tree, organized by host name

> lineinfile
- Ensure that a particular line is in a file, or replace an existing line using a back-*reference regula expression
- This module is primarily useful when I want to change a single line in a file

> stat
- Retrieve status information for a file, similar to the Linux stat command

```sh
│   ├── 
│   ├── 
│   ├── 
├── 
├── 
│   ├── 
│   │   ├── 
│   │   └── 
│   ├── 
│   │   ├── 
│   │   └── 
│   └── 
├── 
│   └── 
├── 
│   └── 
├── 
└── 
```