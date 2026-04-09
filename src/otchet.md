## Part 1. Готовый докер

### 1.1. Возьми официальный докер-образ с nginx и выкачай его

> docker pull

<img src="./screenshots/100.png">

### 1.2. Проверь наличие докер-образа

> docker images

<img src="./screenshots/101.png">

### 1.3. Запусти докер-образ

> docker run -d [image_id|repository]

<img src="./screenshots/102.png">

### 1.4. Проверь, что образ запустился

> docker ps

<img src="./screenshots/103.png">

### 1.5. Посмотри информацию о контейнере

> docker inspect [container_id|container_name]

<img src="./screenshots/104.png">

### 1.6. По выводу команды определи и помести в отчёт:

- размер контейнера

<img src="./screenshots/105.png">

- список замапленных портов

<img src="./screenshots/106.png">

- ip контейнера

<img src="./screenshots/107.png">

### 1.7. Останови докер образ

> docker stop [container_id|container_name]

<img src="./screenshots/108.png">

### 1.8. Проверь, что образ остановился

> docker ps

<img src="./screenshots/109.png">

### 1.9. Запусти докер с портами 80 и 443 в контейнере, замапленными на такие же порты на локальной машине, через команду run.

<img src="./screenshots/110.png">

### 1.10. Проверь, что в браузере по адресу localhost:80 доступна стартовая страница nginx.

<img src="./screenshots/111.png">

### 1.11. Перезапусти докер контейнер

> docker restart [container_id|container_name]

<img src="./screenshots/112.png">

### 1.12. Проверь любым способом, что контейнер запустился.

<img src="./screenshots/113.png">

## Part 2. Операции с контейнером

### 2.1. Прочитай конфигурационный файл nginx.conf внутри докер контейнера через команду exec.

<img src="./screenshots/114.png">

### 2.2. Создай на локальной машине файл nginx.conf.

<img src="./screenshots/115.png">

### 2.3. Настрой в нем по пути /status отдачу страницы статуса сервера nginx.

<img src="./screenshots/116.png">

### 2.4. Скопируй созданный файл nginx.conf внутрь докер-образа через команду docker cp.

<img src="./screenshots/117.png">

### 2.5. Перезапусти nginx внутри докер-образа через команду exec.

<img src="./screenshots/118.png">

### 2.6. Проверь, что по адресу localhost:80/status отдается страничка со статусом сервера nginx.

<img src="./screenshots/119.png">

### 2.7. Экспортируй контейнер в файл container.tar через команду export.

<img src="./screenshots/120.png">

### 2.8. Останови контейнер.

<img src="./screenshots/121.png">

### 2.9. Удали образ через docker rmi [image_id|repository], не удаляя перед этим контейнеры.

<img src="./screenshots/122.png">

### 2.10. Удали остановленный контейнер.

<img src="./screenshots/123.png">

### 2.11. Импортируй контейнер обратно через команду import.

<img src="./screenshots/124.png">

### 2.12. Запусти импортированный контейнер.

<img src="./screenshots/125.png">

### 2.13. Проверь, что по адресу localhost:80/status отдается страничка со статусом сервера nginx.

<img src="./screenshots/126.png">

## Part 3. Мини веб-сервер

### 3.1. Напиши мини-сервер на C и FastCgi, который будет возвращать простейшую страничку с надписью Hello World!.

- написали мини-сервер

<img src="./screenshots/127.png">

- запустили контейнер

<img src="./screenshots/128.png">

- смотрим номер контейнера

<img src="./screenshots/129.png">

- скопировали программу сервера в контейнер

<img src="./screenshots/130.png">

- запустили в контейнере командную строку

<img src="./screenshots/131.png">

- установили необходимые программы и библиотекку

> apt install gcc \
> apt install spawn-fcgi \
> apt install libfcgi-dev

<img src="./screenshots/132.png">

### 3.2. Запусти написанный мини-сервер через spawn-fcgi на порту 8080.

<img src="./screenshots/133.png">

### 3.3. Напиши свой nginx.conf, который будет проксировать все запросы с 81 порта на 127.0.0.1:8080.

- написали nginx.conf

<img src="./screenshots/134.png">

- скопировали nginx.conf в контейнер

<img src="./screenshots/135.png">

- перезапустили nginx внутри докер-образа

<img src="./screenshots/136.png">

### 3.4. Проверь, что в браузере по localhost:81 отдается написанная тобой страничка.

<img src="./screenshots/137.png">

### 3.5. Положи файл nginx.conf по пути ./nginx/nginx.conf (это понадобится позже).

<img src="./screenshots/138.png">

## Part 4. Свой докер

### 4.1. Напиши свой докер-образ, который:

1) собирает исходники мини сервера на FastCgi из Части 3;

2) запускает его на 8080 порту;

3) копирует внутрь образа написанный ./nginx/nginx.conf;

<img src="./screenshots/139.png">

4) запускает nginx.

<img src="./screenshots/140.png">

### 4.2. Собери написанный докер-образ через docker build при этом указав имя и тег.

<img src="./screenshots/141.png">

### 4.3. Проверь через docker images, что все собралось корректно.

<img src="./screenshots/142.png">

### 4.4. Запусти собранный докер-образ с маппингом 81 порта на 80 на локальной машине и маппингом папки ./nginx внутрь контейнера по адресу, где лежат конфигурационные файлы nginx'а (см. Часть 2).

<img src="./screenshots/143.png">

### 4.5. Проверь, что по localhost:80 доступна страничка написанного мини сервера.

<img src="./screenshots/144.png">

### 4.6. Допиши в ./nginx/nginx.conf проксирование странички /status, по которой надо отдавать статус сервера nginx.

<img src="./screenshots/145.png">

### 4.7. Перезапусти докер-образ.

<img src="./screenshots/146.png">

### 4.8. Проверь, что теперь по localhost:80/status отдается страничка со статусом nginx

<img src="./screenshots/147.png">

## Part 5. Dockle

### Part 5.1. Просканируй образ из предыдущего задания через dockle [image_id|repository].

<img src="./screenshots/148.png">

### Part 5.2. Исправь образ так, чтобы при проверке через dockle не было ошибок и предупреждений.

<img src="./screenshots/149.png">

## Part 6. Базовый Docker Compose

### 6.1. Напиши файл docker-compose.yml, с помощью которого:

- Подними докер-контейнер из Части 5 (он должен работать в локальной сети, т.е. не нужно использовать инструкцию EXPOSE и мапить порты на локальную машину).

<img src="./screenshots/150.png">

- Подними докер-контейнер с nginx, который будет проксировать все запросы с 8080 порта на 81 порт первого контейнера.

<img src="./screenshots/151.png">

### 6.2. Замапь 8080 порт второго контейнера на 80 порт локальной машины.

<img src="./screenshots/152.png">

### 6.3. Останови все запущенные контейнеры.

<img src="./screenshots/153.png">

### 6.4. Собери и запусти проект с помощью команд 

> docker-compose build 

<img src="./screenshots/154.png">

> docker-compose up

<img src="./screenshots/155.png">

### 6.5. Проверь, что в браузере по localhost:80 отдается написанная тобой страничка, как и ранее.

<img src="./screenshots/156.png">