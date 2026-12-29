Klee Android Building
===========

Getting started
---------------

To get started with Android, you'll need to get familiar with [Source Control Tools](https://source.android.com/setup/develop).

To initialize your local repository using the Google kernel manifest, use a command like this:
```
repo init --depth=1 -u https://github.com/ShinkaiProject/shinkai_manifest.git -b heptakaideka --git-lfs
```
Then use a command like this to clone the local manifest at the root of your local repository:
```
git clone https://github.com/xiaomi-klee-devs/android_manifest .repo/local_manifests -b android/lineage-24.0
```
Optional: switch kernel version before syncing (defaults to Linux 6.6 `bsp-klee-w-oss`):
```
# Use Linux 7.3
./.repo/local_manifests/switch-kernel.sh 7.3

# Use Linux 6.6
./.repo/local_manifests/switch-kernel.sh 6.6
```
Then to sync up:
```
repo sync --no-clone-bundle --no-tags -j"$(nproc --all)"
```

Building the ROM
-------------------

Initialize the ROM build environment by sourcing the envsetup.sh script:
```
source build/envsetup.sh
```
Select your build type using export:
```
export HALCYON_BUILD_TYPE=Alpha/Beta/Enchanted
```
Use breakfast to configure the build for your device:
```
lunch halcyon_klee-cp2a-userdebug
```
Start the compilation:
```
m xana -j$(nproc --all)
```
