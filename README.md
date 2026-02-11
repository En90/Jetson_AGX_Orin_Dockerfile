# Jetson_AGX_Orin_Dockerfile
### 前情提要
ICMEMS 實驗室購買一台 NVIDIA Jetson AGX Orin 電腦，預計使用 Docker 進行多人使用管理，本儲存庫用於保存建立基礎映像檔的 Dockerfile。

### 版本資訊
購買時 Orin 預裝 JetPack 5.1.2 並安裝 Ubunut 20.04，從 [連結](https://jetsonhacks.com/jetpack-and-jetson-linux-l4t-versions/) 可知對應的是 r35.4.1 的 container ，可以在 [連結](https://catalog.ngc.nvidia.com/orgs/nvidia/containers/l4t-jetpack?version=r35.4.1) 找到 Docker Image。本儲存庫僅提供 Jetson (ARM64) 架構使用的映像檔，不適用於桌機 (x86-64) 的 Ubuntu 或是虛擬機。

### Docker Images
本儲存庫提供三個 Dockerfile
* base (`jetson-base:jp5.1.2`) ：內含基本工具以及最基礎的 `l4t-jetpack`
* ros-noetic (`jetson-ros-noetic:jp5.1.2`) ：基於 base，建立 ros1 noetic 的環境
* ros2-foxy (`jetson-ros2-foxy:jp5.1.2`) ：基於 base，建立 ros2 foxy 的環境

### Build the Dockerfile
執行 Makefile 以同時建置三個映像檔：
```bash
cd jetson-docker
make build-all
docker images
```
或單獨建置各個映像檔：
```bash
docker build -t jetson-base:jp5.1.2 base/
docker build -t jetson-ros-noetic:jp5.1.2 ros-noetic/
docker build -t jetson-ros2-foxy:jp5.1.2 ros2-foxy/
```

### 使用對象與權限說明
本儲存庫僅供系統管理員維護與更新基礎 Docker Image 使用，一般研究員僅能使用（FROM）本儲存庫建置完成的 image，不應直接修改本儲存庫內容，如對 image 的更新與版本管理有問題請發 PR 給管理員。使用 Orin 進行研究時請於自己的專案儲存庫中撰寫 Dockerfile，例如：
```docker
FROM jetson-ros-noetic:jp5.1.2
```
並在此基礎上安裝個人所需套件、編譯專案程式碼。

### NVIDIA / CUDA 說明（Jetson）
本儲存庫所建置之 image 皆基於 NVIDIA 提供之 l4t-jetpack container，並適用於 Jetson AGX Orin。
注意事項：
* Jetson 平台之 CUDA / driver 由主機提供，Container 不應自行安裝 CUDA driver
* 使用 container 時請搭配 --runtime nvidia 標籤
    ```bash
    docker run -it --runtime nvidia --rm jetson-ros-noetic:jp5.1.2
    ```
* 在此建置下 JetPack 版本 r35.4.1 對應的是 CUDA 11.4
    ```bash
    nvcc --version
    ```
