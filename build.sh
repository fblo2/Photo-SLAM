TORCH_DIR=$(python -c "import torch; print(torch.utils.cmake_prefix_path)")
export Torch_DIR=$TORCH_DIR
export OpenCV_DIR="/usr/local/lib/cmake/opencv4"

# # DBoW2
# cd ./ORB-SLAM3/Thirdparty/DBoW2
# mkdir build
# cd build
# cmake .. -DCMAKE_BUILD_TYPE=Release $CMAKE_OPTIONS# add OpenCV_DIR definitions if needed, example:
# #cmake .. -DCMAKE_BUILD_TYPE=Release -DOpenCV_DIR=/home/rapidlab/libs/opencv/lib/cmake/opencv4
# make -j4

# cd ../../g2o

# # g2o
# mkdir build
# cd build
# cmake .. -DCMAKE_BUILD_TYPE=Release $CMAKE_OPTIONS
# make -j4

# cd ../../Sophus

# # Sophus
# mkdir build
# cd build
# cmake .. -DCMAKE_BUILD_TYPE=Release $CMAKE_OPTIONS
# make -j4

# # ORB_SLAM3
# cd ../../../Vocabulary
# echo "Uncompress vocabulary ..."
# tar -xf ORBvoc.txt.tar.gz
# cd ..


# mkdir build
# cd build
# cmake .. -DCMAKE_BUILD_TYPE=Release # add OpenCV_DIR definitions if needed, example:
# #cmake .. -DCMAKE_BUILD_TYPE=Release -DOpenCV_DIR=/home/rapidlab/libs/opencv/lib/cmake/opencv4
# make -j4

#Photo-SLAM
echo "Building Photo-SLAM ..."
cd /home/xujiayi/Projects/Photo-SLAM
mkdir build
cd build
# cmake .. # add Torch_DIR and/or OpenCV_DIR definitions if needed, example:
cmake .. -DTorch_DIR=/home/xujiayi/libtorch/share/cmake/Torch
# -DOpenCV_DIR=/home/rapidlab/libs/opencv/lib/cmake/opencv4
make -j2
