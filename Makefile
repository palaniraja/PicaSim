.PHONY: build-mac run-sim
build-mac:
# 	git submodule update --init
	cmake -S . -B build -DPICASIM_ENABLE_VR=OFF -DPICASIM_ENABLE_KEYBOARD=ON
	cmake --build build -- -j$(shell sysctl -n hw.logicalcpu)

run-sim:
	cd data && ../build/picasim
