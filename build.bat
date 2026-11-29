@echo off
chcp 65001 >nul
echo [1/2] Building release\Samsung_Bluetooth_Ultimate_v1.0.zip...
wsl -d Ubuntu -e bash -c "cd /mnt/d/Samsung-Bluetooth-Ultimate/module && python3 -c 'import zipfile, os; z=zipfile.ZipFile(\"../release/Samsung_Bluetooth_Ultimate_v1.0.zip\",\"w\",zipfile.ZIP_DEFLATED); [z.write(os.path.join(r,f), os.path.relpath(os.path.join(r,f),\".\")) for r,_,fs in os.walk(\".\") for f in fs]; z.close()'"

echo [2/2] Updating project_for_ai.txt...
wsl -d Ubuntu -e bash -c "cd /mnt/d/Samsung-Bluetooth-Ultimate && python3 -c 'import os; out=[]; [out.extend([f\"=== {os.path.join(r,f)} ===\", open(os.path.join(r,f),encoding=\"utf-8\",errors=\"ignore\").read(), \"\"]) for r,_,fs in sorted(os.walk(\"module\")) for f in sorted(fs) if not f.endswith(\".so\")]; open(\"project_for_ai.txt\",\"w\",encoding=\"utf-8\").write(\"\n\".join(out))'"

echo.
echo DONE! Ready in D:\Samsung-Bluetooth-Ultimate\
pause
