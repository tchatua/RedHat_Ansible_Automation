ansible all -i a00_Inventory.ini -m ping
ansible all -i a00_Inventory.ini -m command -a "ls -la /home/ec2-user"
ansible all -i a00_Inventory.ini -m command -a "ls -la /home/ubuntu"
ansible all -i a00_Inventory.ini -m command -a "ls -la /home/{{ ansible_user }}"

ansible-playbook -i a00_Inventory.ini --syntax-check a01_Create_File_and_Set_Module.yml

ansible-playbook -i a00_Inventory.ini a01_Create_File_and_Set_Module.yml --check
ansible-playbook -i a00_Inventory.ini a01_Create_File_and_Set_Module.yml --check --diff
ansible-playbook -i a00_Inventory.ini a01_Create_File_and_Set_Module.yml --check -v
ansible-playbook -i a00_Inventory.ini a01_Create_File_and_Set_Module.yml --check -vv
ansible-playbook -i a00_Inventory.ini a01_Create_File_and_Set_Module.yml --check -vvv
ansible-playbook -i a00_Inventory.ini a01_Create_File_and_Set_Module.yml --check -vvvv

ansible-playbook -i a00_Inventory.ini a01_Create_File_and_Set_Module.yml --list-tasks
ansible-playbook -i a00_Inventory.ini a01_Create_File_and_Set_Module.yml --list-hosts

ansible-playbook -i a00_Inventory.ini a01_Create_File_and_Set_Module.yml
ansible all -i a00_Inventory.ini -m command -a "ls -la /home/{{ ansible_user }}"
ansible all -i a00_Inventory.ini -m shell -a "ls -la /home/{{ ansible_user }} | grep f01"

ansible-playbook -i a00_Inventory.ini a02_Copy_Module.yml
ansible all -i a00_Inventory.ini -m shell -a "ls -la /tmp/ | grep a01"
ansible all -i a00_Inventory.ini -m shell -a "cat /tmp/a01_Create_File_and_Set_Module.yml"

ansible-playbook -i a00_Inventory.ini a01_02_Create_File_with_Content_and_Set_Module
ansible all -i a00_Inventory.ini -m shell -a "cat /home/{{ ansible_user }}/config.yml"
ansible all -i a00_Inventory.ini -m shell -a "cat /home/{{ ansible_user }}/config.yml"

ansible all -i a00_Inventory.ini -m shell -a "cat /home/{{ ansible_user }}/f01_New_File"
ansible-playbook -i a00_Inventory.ini a04_lineinfile_Module.yml --syntax-check
ansible-playbook -i a00_Inventory.ini a04_lineinfile_Module.yml --check
ansible-playbook -i a00_Inventory.ini a04_lineinfile_Module.yml
ansible all -i a00_Inventory.ini -m shell -a "cat /home/{{ ansible_user }}/f01_New_File"

[ec2-user@ansiblecontroller b23_Deploying_Files]$ ansible all -i a00_Inventory.ini -m shell -a "ls -ltr /home/{{ ansible_user }}/f01_New_File"
ubuntuansibleclient0 | CHANGED | rc=0 >>
-rw-r----- 1 ubuntu ubuntu 373 Nov 29 19:27 /home/ubuntu/f01_New_File
ubuntuansibleclient1 | CHANGED | rc=0 >>
-rw-r----- 1 ubuntu ubuntu 373 Nov 29 19:27 /home/ubuntu/f01_New_File
redhatansibleclient0 | CHANGED | rc=0 >>
-rw-r-----. 1 ec2-user ec2-user 373 Nov 29 19:27 /home/ec2-user/f01_New_File
redhatansibleclient1 | CHANGED | rc=0 >>
-rw-r-----. 1 ec2-user ec2-user 373 Nov 29 19:27 /home/ec2-user/f01_New_File


ansible all -i a00_Inventory.ini -m shell -a "ls -ltr /home/{{ ansible_user }}/f01_New_File"
ubuntuansibleclient1 | CHANGED | rc=0 >>
-rw-r----- 1 ubuntu ubuntu 373 Nov 29 19:27 /home/ubuntu/f01_New_File
ubuntuansibleclient0 | CHANGED | rc=0 >>
-rw-r----- 1 ubuntu ubuntu 373 Nov 29 19:27 /home/ubuntu/f01_New_File
redhatansibleclient1 | CHANGED | rc=0 >>
-rw-r-----. 1 ec2-user ec2-user 373 Nov 29 19:27 /home/ec2-user/f01_New_File
redhatansibleclient0 | CHANGED | rc=0 >>
-rw-r-----. 1 ec2-user ec2-user 373 Nov 29 19:27 /home/ec2-user/f01_New_File



ansible all -i a00_Inventory.ini -m shell -a "ls -Z /home/{{ ansible_user }}/a00_Inventory.ini"


    cloud_init_log_file: /var/log/cloud-init.log # /var/log/auth.log
    cloud_init_log_dest: secure_backups
    # file_to_copy: /home/ec2-user/a16_Deploying_Files/a00_Inventory.ini # Full path
    file_to_copy: a00_Inventory.ini  # Relative path
    copying_file_dest: "/home/{{ ansible_user }}/{{ file_to_copy }}"




