#!/bin/bash

echo "[linux]" > ansible/inventory.ini

terraform output -json linux_vm_fqdns | jq -r '.[]' | while read -r dns; do
  ssh-keygen -R "$dns" 2>/dev/null
  echo "$dns" >> ansible/inventory.ini
done

cat <<EOF >> ansible/inventory.ini

[linux:vars]
ansible_user=azureuser
ansible_password=Password1234!
ansible_connection=ssh
ansible_ssh_common_args='-o StrictHostKeyChecking=no'
EOF

echo "ansible/inventory.ini generated using Terraform output"

