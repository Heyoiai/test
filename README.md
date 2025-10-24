Скопировать скрипт:
sudo cp monitoring_test.sh /usr/local/bin
Установить права на запуск:
sudo chmod +x /usr/local/bin/monitoring_test.sh

Создать systemd файлы:
sudo cp monitor.service /etc/systemd/system/
sudo cp monitor.time /etc/systemd/system/

Включить автозапуск:
sudo systemctl daemon-reload
sudo systemctl enable monitor.timer
sudo systemctl start monitor.timer 
