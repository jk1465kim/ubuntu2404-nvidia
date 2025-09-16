locals {
  install_cuda = <<-EOF
    #!/bin/bash
    wget https://developer.download.nvidia.com/compute/cuda/repos/ubuntu2404/x86_64/cuda-keyring_1.1-1_all.deb
    sudo dpkg -i cuda-keyring_1.1-1_all.deb
    sudo apt-get update
    sudo apt-get -y install cuda-toolkit-12-8
    sudo apt-get -y install nvidia-driver-assistant
    sudo apt-get -y install libnccl2=2.26.2-1+cuda12.8 libnccl-dev=2.26.2-1+cuda12.8
    sudo apt-get -y install openmpi-bin libopenmpi-dev
    sudo apt-get install -y libfreeimage3 libfreeimage-dev libglfw3 libglfw3-dev freeglut3-dev libssl-dev
    sudo git clone https://github.com/NVIDIA/nccl-tests /root/nccl-tests
    sudo git clone https://github.com/wilicc/gpu-burn /root/gpu-burn
    sudo wget https://github.com/Kitware/CMake/releases/download/v4.1.1/cmake-4.1.1.tar.gz -P /root/
    sudo wget https://us.download.nvidia.com/tesla/570.172.08/NVIDIA-Linux-x86_64-570.172.08.run -P /root/
    sudo git clone --branch v12.8 --depth 1 http://github.com/NVIDIA/cuda-samples /root/cuda-samples
    sudo apt-get -y install datacenter-gpu-manager-exporter datacenter-gpu-manager-4-cuda12
  EOF
}

