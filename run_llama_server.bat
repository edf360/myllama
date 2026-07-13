@echo off
cd /d "%~dp0"

llama-server.exe ^
-m "Qwen3.6-27B-UD-Q5_K_XL.gguf" ^
--alias Qwen3.6-27B-UD-Q5_K_XL ^
-c 100000 ^
-ngl 999 ^
--spec-type draft-mtp ^
--spec-draft-n-max 2 ^
--temp 0.3 ^
--top-k 40 ^
--top-p 0.9 ^
--min-p 0.05 ^
--repeat-last-n 2048 ^
--repeat-penalty 1.05 ^
--flash-attn on ^
-ctk q8_0 ^
-ctv q8_0 ^
-b 1024 ^
-ub 512 ^
--reasoning off ^
--host 0.0.0.0 ^
--port 2345 ^
--parallel 2 ^
--cont-batching ^
--kv_unified

simple-router ^
--host 0.0.0.0 ^
--port 3456 ^
--provider-url http://localhost:2345
--provider-model Qwen3.6-27B-UD-Q5_K_XL

pause
