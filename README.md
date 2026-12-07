# Упаковка в Docker Compose

[![hexlet-check](https://github.com/justbegan/devops-for-developers-project-74/actions/workflows/hexlet-check.yml/badge.svg)](https://github.com/justbegan/devops-for-developers-project-74/actions/workflows/hexlet-check.yml)
[![push](https://github.com/justbegan/devops-for-developers-project-74/actions/workflows/push.yml/badge.svg)](https://github.com/justbegan/devops-for-developers-project-74/actions/workflows/push.yml)

Автоматизация развертывания и обновления локального окружения с помощью Docker Compose, Github Actions (CI), Makefile

Учебный проект Хекслета: https://ru.hexlet.io/programs/devops-for-developers
Как это должно работать: https://asciinema.org/a/zVrFYtslVReMsTyqEEetdWUY5

## Стек

- Инструменты

## Требования

Нужны Docker и Docker Compose версии 2. Команды вызываются как `docker compose`. Зависимости на хост ставить не нужно.

## Установка и запуск

```bash
git clone https://github.com/justbegan/devops-for-developers-project-74.git
cd devops-for-developers-project-74
make compose-setup
docker compose up -d
```

`make compose-setup` копирует `.env.example` в `.env` и ставит зависимости внутри контейнера. Сайт открывается на https://localhost

Остановить контейнеры: `docker compose down`. Запустить снова: `docker compose up -d`

## Тесты

```bash
make ci
```

Тесты собираются и запускаются внутри Docker в отдельном проекте Compose. База разработки при этом не меняется.

## Образ

Образ на Docker Hub: [burning31burning31/devops-for-developers-project-74](https://hub.docker.com/r/burning31burning31/devops-for-developers-project-74)

У образа два тега: `latest` и полный номер коммита. По номеру коммита видно из каких исходников собран образ. Digest этого тега:

```bash
docker buildx imagetools inspect burning31burning31/devops-for-developers-project-74:НОМЕР_КОММИТА
```

Строка Digest совпадает со сводкой workflow push.

---

<details>
<summary>Автоматические тесты Хекслета</summary>

Тесты запускаются на каждый коммит. За запуск отвечает файл `.github/workflows/hexlet-check.yml` — не удаляйте и не переименовывайте ни его, ни репозиторий.

</details>

## О Хекслете

[Хекслет](https://ru.hexlet.io/) — школа программирования: авторские программы обучения с практикой, поддержкой наставников и реальными проектами, которые остаются в резюме. Этот репозиторий — один из таких проектов.
