- name: Guided Ansible Playbook
  hosts: dev
  become: true
  gather_facts: yes
  vars:
    cloud_init_log_file: /var/log/cloud-init.log # /var/log/auth.log
    cloud_init_log_dest: secure_backups
    # file_to_copy: /home/ec2-user/a16_Deploying_Files/a00_Inventory.ini # Full path
    file_to_copy: a00_Inventory.ini  # Relative path
    copying_file_dest: "/home/{{ ansible_user }}/{{ file_to_copy }}"

  tasks:
    - name: Fetch the /var/log/secure log file from managed hosts to a centralized location on Ansible Server #1
      ansible.builtin.fetch:
        src:  "{{ cloud_init_log_file }}"    
        dest: "{{ cloud_init_log_dest }}"
        # flat: no

    - name: Copy the file and set the attributes. #2
      ansible.builtin.copy:
        src: "{{ file_to_copy }}"
        dest: "{{ copying_file_dest }}"
        owner: "{{ ansible_user }}"
        group: "{{ ansible_user }}"
        mode: '0600'  # File permissions 
        # setype: samba_share_t

    - name: Verify copied file exists #3
      ansible.builtin.stat:
        path: "{{ copying_file_dest }}"
      register: copied_file  

    - name: display file information #4  
      ansible.builtin.debug:
        msge:
          - "File copied successfully"
          - "Path: {{ copying_file_dest }}"
          - "Size: {{copied_file.stat.size}} bytes"
      when: copied_file.stat.exists   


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
changed: [ubuntuansibleclient0]
changed: [ubuntuansibleclient1]
changed: [redhatansibleclient0]
changed: [redhatansibleclient1]

TASK [Verify copied file exists] ******************************************************************************
ok: [ubuntuansibleclient1]
ok: [ubuntuansibleclient0]
ok: [redhatansibleclient0]
ok: [redhatansibleclient1]

TASK [display file information] *******************************************************************************
An exception occurred during task execution. To see the full traceback, use -vvv. The error was: NoneType: None
fatal: [redhatansibleclient0]: FAILED! => {"msg": "Invalid options for ansible.builtin.debug: msge"}
An exception occurred during task execution. To see the full traceback, use -vvv. The error was: NoneType: None
fatal: [redhatansibleclient1]: FAILED! => {"msg": "Invalid options for ansible.builtin.debug: msge"}
An exception occurred during task execution. To see the full traceback, use -vvv. The error was: NoneType: None
fatal: [ubuntuansibleclient0]: FAILED! => {"msg": "Invalid options for ansible.builtin.debug: msge"}
An exception occurred during task execution. To see the full traceback, use -vvv. The error was: NoneType: None
fatal: [ubuntuansibleclient1]: FAILED! => {"msg": "Invalid options for ansible.builtin.debug: msge"}

PLAY RECAP ****************************************************************************************************
redhatansibleclient0       : ok=4    changed=1    unreachable=0    failed=1    skipped=0    rescued=0    ignored=0
redhatansibleclient1       : ok=4    changed=1    unreachable=0    failed=1    skipped=0    rescued=0    ignored=0
ubuntuansibleclient0       : ok=4    changed=1    unreachable=0    failed=1    skipped=0    rescued=0    ignored=0
ubuntuansibleclient1       : ok=4    changed=1    unreachable=0    failed=1    skipped=0    rescued=0    ignored=0
