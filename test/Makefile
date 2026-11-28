all:
	gprbuild -p -P google-protobuf-test.gpr -XGENERATE=True
	gprbuild -p -P google-protobuf-test.gpr
	bin/pb_harness
	./testcases/build.sh
clean:
	rm -rf .obj bin src/gen


