# Steam

**Студент:** Божидар Петков 
**Факултетен номер:** 2401321006  

---

## Описание на проекта
**Steam** е проект за база данни, Data Warehouse и аналитично табло в Power BI, посветен на платформата за видеоигри Steam. Включва релационната база SteamDB (с функции, процедури и тригер), хранилището за данни (Data Warehouse) и визуализации за анализ на данните.

---

## Инсталация и стартиране

### Изисквания:
* Microsoft SQL Server и SQL Server Management Studio (SSMS)
* Microsoft Power BI Desktop

### Стъпки:
1. Отворете **SQL Server Management Studio (SSMS)** и се свържете към вашия сървър.
2. Изпълнете SQL скрипта за създаване на базата SteamDB и таблиците.
3. Изпълнете SQL скрипта за попълване на данните в SteamDB.
4. Изпълнете SQL скриптовете за създаване на функцията (`fn_GetUserTotalSpent`), процедурата (`sp_GetUserLibrary`) и тригера (`trg_Reviews_UpdateModifiedDate`).
5. Заредете/създайте базата за Data Warehouse в SQL Server и заредете данните в нея.
6. Отворете `.pbix` файла в **Power BI Desktop**, задайте връзката към вашия SQL Server (ако е нужно) и натиснете **Refresh**.