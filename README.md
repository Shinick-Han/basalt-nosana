# basalt-nosana

[Basalt](https://github.com/jesdga95/basalt) v0.7.3 (MIT) packaged as a container for Nosana GPU jobs.
The image holds the official Linux x64 release archive (checksum-verified) and a Python venv; at start the
entrypoint downloads the model pack from Hugging Face and runs `basalt serve` with the arguments given.

```sh
docker run --gpus all -p 8080:8080 ghcr.io/shinick-han/basalt-nosana:v0.7.3 \
  --kv int8 --max-context 262144 --ple-io ram --api-key KEY
```

Env: `BASALT_PACK_REPO` (default `jesdga/Qwen4-35B-A3B-Basalt`), `BASALT_PACK_FILE`
(default `Qwen4-35B-A3B-NVFP4.basalt`), `BASALT_MODELS_DIR` (default `/models`).
Needs an NVIDIA Blackwell GPU (sm_120) and a 580.95+ driver. Built by GitHub Actions on push to `main`.
