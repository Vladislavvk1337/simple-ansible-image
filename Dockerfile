FROM python:3.12

# Als root: System-Pakete
RUN apt-get update && apt-get install -y \
    ffmpeg libsm6 libxext6 \
    git openssh-client vim curl sudo \
    && rm -rf /var/lib/apt/lists/*

# User erstellen
RUN useradd -m -u 1000 ansible && \
    echo "ansible ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers.d/ansible

#  Ansible installieren
USER ansible
WORKDIR /home/ansible
ENV PATH="/home/ansible/.local/bin:$PATH"

COPY ./files/kubectl ~/.local/bin/kubectl
COPY ./files/get_helm.sh /home/ansible/get_helm.sh

#  Helm installieren
RUN /home/ansible/get_helm.sh

# pip-Install 
RUN pip install --no-cache-dir --user \
    ansible ansible-lint ansible-navigator && \
    pip install --upgrade pip

# Collections
RUN ansible-galaxy collection install \
    ansible.posix community.general community.docker kubernetes.core ovirt.ovirt

WORKDIR /workspace
