@echo off
cd /d "%~dp0"

llama-server.exe ^
-m "Qwen3.6-27B-UD-Q5_K_XL.gguf" ^
-c 81920 ^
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
--port 1234 ^
--parallel 1

pause
