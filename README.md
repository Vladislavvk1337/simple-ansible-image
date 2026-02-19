
```bash
sudo docker build . -t ansible-dev

docker run --rm -it \
     -v ~/workdir:/workspace \
     -v ~/.ssh:/home/ansible/.ssh:Z \
     -v ~/.kube:/home/ansible/.kube:Z \
     ansible-dev:latest bash

```

Playbooks unter /workspace ausführen, z.B. ansible-playbook site.yml.
SSH-Keys per Volume einbinden (-v \~/.ssh:/home/ansible/.ssh:Z) oder im Container anlegen.​