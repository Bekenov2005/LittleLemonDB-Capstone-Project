# Little Lemon Database Capstone Project

Репозиторий содержит модель данных, SQL-скрипты развертывания базы данных `LittleLemonDB`, хранимые процедуры для управления бронированиями и заказами, ER-диаграмму и материалы анализа данных.

## Структура проекта

```text
LittleLemonDB_Project/
├── README.md                                          # Описание проекта и инструкция по запуску
├── sql/
│   ├── LittleLemonDB_schema.sql                       # Создание БД, таблиц (3NF), связей и тестовых данных
│   └── stored_procedures.sql                          # Хранимые процедуры (GetMaxQuantity, ManageBooking, AddBooking, UpdateBooking, CancelBooking)
├── diagrams_and_screenshots/
│   ├── LittleLemonDB_EER_Diagram.png                  # EER-диаграмма связей между таблицами
│   └── LittleLemon_Tableau_Dashboard.png              # Скриншот аналитического дашборда (продажи, прибыль, кухни, страны)
└── analytics/
    ├── LittleLemon_Data_Analysis.xlsx                 # Сводные таблицы, KPI и графики по датасету LittleLemon_data.xlsx
    └── LittleLemon_Analytics.twb                      # Рабочая книга Tableau с настроенным подключением и листами
```

## Реализованные хранимые процедуры

1. **`GetMaxQuantity()`** — возвращает максимальное количество заказанных позиций (`MAX(Quantity)`) в таблице `Orders`.
2. **`ManageBooking(booking_date, table_number)`** — проверяет, забронирован ли указанный столик на выбранную дату.
3. **`AddBooking(new_booking_id, customer_id, booking_date, table_number)`** — добавляет новую запись о бронировании в таблицу `Bookings`.
4. **`UpdateBooking(booking_id, booking_date)`** — обновляет дату существующего бронирования по его `BookingID`.
5. **`CancelBooking(booking_id)`** — удаляет бронирование по его `BookingID`.

## Инструкция по запуску в MySQL

1. Откройте MySQL Workbench или MySQL CLI.
2. Выполните скрипт `sql/LittleLemonDB_schema.sql` для создания схемы `LittleLemonDB`, таблиц и заполнения тестовыми записями.
3. Выполните скрипт `sql/stored_procedures.sql` для создания всех 5 хранимых процедур и проверки их работы через `CALL`.
