#!/bin/bash

terraform output -json linux_vm_fqdns > terraform_output_ip_addresses.json

echo "[linux]" > ansible/inventory.ini

jq -r '.[]' terraform_output_ip_addresses.json | while read dns; do
  ssh-keygen -R "$dns" 2>/dev/null
  echo "$dns ansible_python_interpreter=/usr/local/bin/python3.9" >> ansible/inventory.ini
done

cat <<EOF >> ansible/inventory.ini

[linux:vars]
ansible_user=azureuser
ansible_password=Password1234!
ansible_connection=ssh
ansible_ssh_common_args='-o StrictHostKeyChecking=no'
EOF

echo " ansible/inventory.ini generated WITH Python 3.9 path inline per host"

