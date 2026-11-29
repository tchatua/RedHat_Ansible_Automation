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






