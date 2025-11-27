# Campus Project Hub

Campus Project Hub — учебный репозиторий, в котором фронтендеры, джависты и менеджеры собирают общий демонстрационный проект: UI на React, REST‑бэкенд на Spring Boot и сопроводительная документация. Такой формат отражает командную работу на учебных парах и обеспечивает единый источник правды перед загрузкой проекта на GitHub.

## Описание проекта

Платформа помогает студентам обрабатывать учебные кейсы: вести список учебных групп, планировать практику, собирать отзывы и публиковать отчётность.  
Основные возможности:
- живой интерфейс для просмотра расписания и карточек проектов;
- API для регистрации команд, трекинга задач и генерации отчётов PDF/CSV;
- кабинет менеджера с чеклистами и шаблонами презентаций.

## Установка и запуск

### 1. Предварительные шаги
- Установите Node.js 20+ и npm 10+ (либо pnpm/yarn при желании).
- Установите JDK 17+ и Maven 3.9+ (или используйте `./mvnw`).
- Клонируйте репозиторий из GitHub:  
  `git clone git@github.com:<org>/campus-project-hub.git && cd campus-project-hub`

### 2. Frontend (React + Vite)
1. `cd frontend`
2. `cp .env.example .env.local` и заполните `VITE_API_URL=http://localhost:8080`
3. `npm install`
4. `npm run dev`
5. Откройте `http://localhost:5173`

Сборка и предпросмотр: `npm run build && npm run preview`  
Тесты: `npm run test`

### 3. Backend (Spring Boot)
1. `cd backend`
2. `cp .env.example .env` и задайте `DB_URL`, `DB_USER`, `DB_PASSWORD`
3. `./mvnw spring-boot:run`
4. REST API станет доступен на `http://localhost:8080/api`

Тесты: `./mvnw test`  
Сборка jar: `./mvnw clean package`

### 4. Быстрый bootstrap
```
./scripts/bootstrap.sh
```
Скрипт установит зависимости для обоих модулей (при наличии `package.json` и `pom.xml`).

## Примеры использования

- Запрос списка учебных групп:
  ```
  curl http://localhost:8080/api/groups \\
    -H 'accept: application/json'
  ```
- Создание команды через React Query:
  ```tsx
  import { useMutation } from '@tanstack/react-query';

  export const useCreateTeam = () =>
    useMutation((payload) =>
      fetch('/api/teams', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(payload),
      }),
    );
  ```
- Скриншоты UI и примеры отчётов храните в `docs/media/` (по мере готовности).

## Структура репозитория

- `frontend/` — React/Vite-приложение, UI-кит, тесты, Storybook.
- `backend/` — Spring Boot, REST-контроллеры, JPA-слой и миграции.
- `docs/` — архитектура, сценарии тестирования, презентации.
- `scripts/` — вспомогательные скрипты (`bootstrap`, миграции данных).
- `README.md` — основная документация проекта.

## Технические требования

- Языки: TypeScript 5.x, Java 17.
- Фреймворки: React 18, Vite 5, Spring Boot 3.3, PostgreSQL 15 (по умолчанию).
- ОС: macOS 13+/Windows 11/Ubuntu 22.04 (x86_64/ARM64).
- Инструменты: Git 2.44+, Docker 24+ (для локальных сервисов), Make 4.3+ (опционально).
- Браузеры: последние версии Chrome, Firefox, Safari для UI-части.

## Авторы и роли

- Алина Соколова — Lead Frontend, дизайн компонентов и интеграция Storybook.
- Максим Ким — Java Lead, проектирование API и интеграция с БД.
- Дарья Волкова — Project Manager, планирование спринтов и документация.
- Иван Пак — QA Lead, тестовые сценарии и автоматизация регресса.

## Контакты

- Email: campus.project.hub@gmail.com
- Telegram: [@campus_project_hub](https://t.me/campus_project_hub)
- Issues: [GitHub Issues](https://github.com/<org>/campus-project-hub/issues)


