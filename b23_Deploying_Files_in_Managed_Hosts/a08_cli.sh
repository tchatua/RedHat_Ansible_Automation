ll secure_backups/
total 0
drwxr-xr-x. 3 ec2-user ec2-user 17 Nov 29 23:19 redhatansibleclient0
drwxr-xr-x. 3 ec2-user ec2-user 17 Nov 29 23:19 redhatansibleclient1
drwxr-xr-x. 3 ec2-user ec2-user 17 Nov 29 23:19 ubuntuansibleclient0
drwxr-xr-x. 3 ec2-user ec2-user 17 Nov 29 23:19 ubuntuansibleclient1

ll secure_backups/redhatansibleclient0/var/log/cloud-init.log
ll secure_backups/redhatansibleclient1/var/log/cloud-init.log

ll secure_backups/ubuntuansibleclient0/var/log/cloud-init.log
ll secure_backups/ubuntuansibleclient1/var/log/cloud-init.log

[ec2-user@ansiblecontroller b23_Deploying_Files]$ ansible-playbook -i a00_Inventory.ini a08_Guided_Playbook.yml --check

PLAY [Guided Ansible Playbook] ********************************************************************************

TASK [Gathering Facts] ****************************************************************************************
ok: [redhatansibleclient0]
ok: [redhatansibleclient1]
ok: [ubuntuansibleclient1]
ok: [ubuntuansibleclient0]

TASK [Fetch the /var/log/secure log file from managed hosts to a centralized location on Ansible Server] ******
skipping: [redhatansibleclient0]
skipping: [redhatansibleclient1]
skipping: [ubuntuansibleclient0]
skipping: [ubuntuansibleclient1]

TASK [Copy the file and set the attributes.] ******************************************************************
ok: [ubuntuansibleclient0]
ok: [ubuntuansibleclient1]
ok: [redhatansibleclient1]
ok: [redhatansibleclient0]

TASK [Verify copied file exists] ******************************************************************************
ok: [ubuntuansibleclient1]
ok: [ubuntuansibleclient0]
ok: [redhatansibleclient0]
ok: [redhatansibleclient1]

TASK [display file information] *******************************************************************************
ok: [redhatansibleclient0] => {
    "msg": [
        "File copied successfully",
        "Path: /home/ec2-user/a00_Inventory.ini",
        "Size: 938 bytes"
    ]
}
ok: [redhatansibleclient1] => {
    "msg": [
        "File copied successfully",
        "Path: /home/ec2-user/a00_Inventory.ini",
        "Size: 938 bytes"
    ]
}
ok: [ubuntuansibleclient0] => {
    "msg": [
        "File copied successfully",
        "Path: /home/ubuntu/a00_Inventory.ini",
        "Size: 938 bytes"
    ]
}
ok: [ubuntuansibleclient1] => {
    "msg": [
        "File copied successfully",
        "Path: /home/ubuntu/a00_Inventory.ini",
        "Size: 938 bytes"
    ]
}

TASK [Check the status of the copied file.] *******************************************************************
skipping: [ubuntuansibleclient1]
skipping: [ubuntuansibleclient0]
skipping: [redhatansibleclient1]
skipping: [redhatansibleclient0]

TASK [Display the status of the copied file.] *****************************************************************
ok: [redhatansibleclient0] => {
    "msg": ""
}
ok: [redhatansibleclient1] => {
    "msg": ""
}
ok: [ubuntuansibleclient0] => {
    "msg": ""
}
ok: [ubuntuansibleclient1] => {
    "msg": ""
}

TASK [Ensure the default SELinux file context for user, role, type and level fields on the file] **************
ok: [ubuntuansibleclient0]
ok: [ubuntuansibleclient1]
changed: [redhatansibleclient0]
changed: [redhatansibleclient1]

TASK [Check the status of the file.] **************************************************************************
skipping: [ubuntuansibleclient0]
skipping: [ubuntuansibleclient1]
skipping: [redhatansibleclient0]
skipping: [redhatansibleclient1]

TASK [Display the status of the file.] ************************************************************************
ok: [redhatansibleclient0] => {
    "msg": ""
}
ok: [redhatansibleclient1] => {
    "msg": ""
}
ok: [ubuntuansibleclient0] => {
    "msg": ""
}
ok: [ubuntuansibleclient1] => {
    "msg": ""
}

PLAY RECAP ****************************************************************************************************
redhatansibleclient0       : ok=7    changed=1    unreachable=0    failed=0    skipped=3    rescued=0    ignored=0
redhatansibleclient1       : ok=7    changed=1    unreachable=0    failed=0    skipped=3    rescued=0    ignored=0
ubuntuansibleclient0       : ok=7    changed=0    unreachable=0    failed=0    skipped=3    rescued=0    ignored=0
ubuntuansibleclient1       : ok=7    changed=0    unreachable=0    failed=0    skipped=3    rescued=0    ignored=0

[ec2-user@ansiblecontroller b23_Deploying_Files]$ ansible-playbook -i a00_Inventory.ini a08_Guided_Playbook.yml

PLAY [Guided Ansible Playbook] ********************************************************************************

TASK [Gathering Facts] ****************************************************************************************
ok: [redhatansibleclient1]
ok: [redhatansibleclient0]
ok: [ubuntuansibleclient1]
ok: [ubuntuansibleclient0]

TASK [Fetch the /var/log/secure log file from managed hosts to a centralized location on Ansible Server] ******
ok: [ubuntuansibleclient1]
ok: [ubuntuansibleclient0]
ok: [redhatansibleclient0]
ok: [redhatansibleclient1]

TASK [Copy the file and set the attributes.] ******************************************************************
ok: [ubuntuansibleclient1]
ok: [ubuntuansibleclient0]
ok: [redhatansibleclient1]
ok: [redhatansibleclient0]

TASK [Verify copied file exists] ******************************************************************************
ok: [ubuntuansibleclient0]
ok: [ubuntuansibleclient1]
ok: [redhatansibleclient0]
ok: [redhatansibleclient1]

TASK [display file information] *******************************************************************************
ok: [redhatansibleclient0] => {
    "msg": [
        "File copied successfully",
        "Path: /home/ec2-user/a00_Inventory.ini",
        "Size: 938 bytes"
    ]
}
ok: [redhatansibleclient1] => {
    "msg": [
        "File copied successfully",
        "Path: /home/ec2-user/a00_Inventory.ini",
        "Size: 938 bytes"
    ]
}
ok: [ubuntuansibleclient0] => {
    "msg": [
        "File copied successfully",
        "Path: /home/ubuntu/a00_Inventory.ini",
        "Size: 938 bytes"
    ]
}
ok: [ubuntuansibleclient1] => {
    "msg": [
        "File copied successfully",
        "Path: /home/ubuntu/a00_Inventory.ini",
        "Size: 938 bytes"
    ]
}

TASK [Check the status of the copied file.] *******************************************************************
changed: [ubuntuansibleclient0]
changed: [ubuntuansibleclient1]
changed: [redhatansibleclient1]
changed: [redhatansibleclient0]

TASK [Display the status of the copied file.] *****************************************************************
ok: [redhatansibleclient0] => {
    "msg": "-rw-r-----. 1 ec2-user ec2-user unconfined_u:object_r:samba_share_t:s0 938 Nov 30 00:28 /home/ec2-user/a00_Inventory.ini"
}
ok: [redhatansibleclient1] => {
    "msg": "-rw-r-----. 1 ec2-user ec2-user unconfined_u:object_r:samba_share_t:s0 938 Nov 30 00:28 /home/ec2-user/a00_Inventory.ini"
}
ok: [ubuntuansibleclient0] => {
    "msg": "-rw-r----- 1 ubuntu ubuntu ? 938 Nov 30 00:28 /home/ubuntu/a00_Inventory.ini"
}
ok: [ubuntuansibleclient1] => {
    "msg": "-rw-r----- 1 ubuntu ubuntu ? 938 Nov 30 00:28 /home/ubuntu/a00_Inventory.ini"
}

TASK [Ensure the default SELinux file context for user, role, type and level fields on the file] **************
ok: [ubuntuansibleclient0]
ok: [ubuntuansibleclient1]
changed: [redhatansibleclient0]
changed: [redhatansibleclient1]

TASK [Check the status of the file.] **************************************************************************
changed: [ubuntuansibleclient0]
changed: [ubuntuansibleclient1]
changed: [redhatansibleclient0]
changed: [redhatansibleclient1]

TASK [Display the status of the file.] ************************************************************************
ok: [redhatansibleclient0] => {
    "msg": "-rw-r-----. 1 ec2-user ec2-user unconfined_u:object_r:user_home_t:s0 938 Nov 30 00:28 /home/ec2-user/a00_Inventory.ini"
}
ok: [redhatansibleclient1] => {
    "msg": "-rw-r-----. 1 ec2-user ec2-user unconfined_u:object_r:user_home_t:s0 938 Nov 30 00:28 /home/ec2-user/a00_Inventory.ini"
}
ok: [ubuntuansibleclient0] => {
    "msg": "-rw-r----- 1 ubuntu ubuntu ? 938 Nov 30 00:28 /home/ubuntu/a00_Inventory.ini"
}
ok: [ubuntuansibleclient1] => {
    "msg": "-rw-r----- 1 ubuntu ubuntu ? 938 Nov 30 00:28 /home/ubuntu/a00_Inventory.ini"
}

PLAY RECAP ****************************************************************************************************
redhatansibleclient0       : ok=10   changed=3    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0
redhatansibleclient1       : ok=10   changed=3    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0
ubuntuansibleclient0       : ok=10   changed=2    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0
ubuntuansibleclient1       : ok=10   changed=2    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0
