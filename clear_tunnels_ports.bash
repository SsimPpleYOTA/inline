#!/bin/bash

# Порты для закрытия
PORTS=(10014 10202 10215 10206 10222 10200)

for port in "${PORTS[@]}"; do
    echo "Проверка порта $port..."
    
    # Получаем PID процессов, использующих порт
    pids=$(sudo lsof -ti :$port)
    
    if [ -n "$pids" ]; then
        echo "Найдены процессы на порту $port:"
        sudo lsof -i :$port
        
        # Завершаем процессы
        echo "Завершение процессов..."
        sudo kill -9 $pids
        
        # Проверяем результат
        if [ $? -eq 0 ]; then
            echo "Процессы на порту $port успешно завершены."
        else
            echo "Не удалось завершить процессы на порту $port."
        fi
    else
        echo "Процессы на порту $port не найдены."
    fi
    echo
done

echo "Операция завершена."
