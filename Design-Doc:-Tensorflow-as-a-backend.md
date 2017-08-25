**Design doc has moved to [Google Docs](https://docs.google.com/document/d/1zQTH-X6-ODRcSpbxmiwFJYXXsBUdWo8B-fxLy4z0CEU/edit?usp=sharing)**

This task list remains in the wiki.

# Tasks

- [ ] Benchmark possible optimization strategies.

  - [x] Measure overhead of Tensorflow on small computations.

  - [x] Compare performance of Tensorflow vs Eigen for various-sized linear algebra.

  - [ ] Measure how well Tensorflow parallelizes over independent parts of a graph.

    - [ ] Compile multiple expressions into a single graph.

- [x] Compile and link against the Tensorflow library.

  - [x] [PR](https://github.com/tensorflow/tensorflow/pull/10469) Add dual API support to Tensorflow (see [`v1.1.0-nimble branch](https://github.com/nimble-dev/tensorflow/tree/v1.1.0-nimble)).

  - [x] [PR](https://github.com/nimble-dev/nimble/pull/430) Support compiling against `tensorflow/c/c_api.h` and linking against `_pywrap_tensorflow_internal.so` in Nimble.

    - [x] Add base64 decoding library to Nimble.

    - [x] Add helpers to check `TF_Status`, e.g. `TF_CHECK_OK()`.

    - [x] Convert between `NimArr<>` and `TF_Tensor`.

    - [x] Add helpers to handle sessions and running.

    - [x] Optimize to share/cache sessions or graphs.

- [ ] Generate Tensorflow code.

  - [x] [PR](https://github.com/nimble-dev/nimble/pull/425) Factor eigenization logic out of `sizeProcessing`.

  - [x] [branch](https://github.com/nimble-dev/nimble/tree/tensorflow-generate-sketch) Add an alternate Tensorflow compiler stage gated by `nimbleOptions(useTensorflow = TRUE)`.

  - [ ] Decide what generated code should look like.

    - [x] [notebook](https://fritzo.github.io/nimble-notes/tf-prototype.html) For `RCfunction`s.

    - [ ] [notebook](https://fritzo.github.io/nimble-notes/tf-models.html) For `nimbleModel`s.

    - [ ] For inference algorithms against models.