---
- name: Deploying Files To Managed Hosts
  hosts: dev        # run on all servers in the dev group
  become: true      # escalate to root
  gather_facts: yes # collect system facts (OS, memory, mounts, etc.)
  tasks:
    - name: Fetch file
      ansible.builtin.fetch:
        src: /tmp/a01_Create_File_and_Set_Module.yml
        dest: "{{ lookup('env', 'HOME') }}/{{ inventory_hostname }}.yml"
        flat: true
