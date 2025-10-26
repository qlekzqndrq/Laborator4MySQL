/* Laborator 4 MySQL

Setarea mediului de lucru:
- intram în C:/xampp/mysql/bin;
- scriem în file explorer cmd;
- în cmd scriem mysql.exe -p -u root;
- enter;
- enter;
- se va deschide baza de date MariaDB. */

-- Crearea și gestionarea bazelor de date

-- Crearea unei noi baze de date numită "biblioteca_online":
-- 1. Comanda: 

CREATE DATABASE biblioteca_online;

-- 2. Selectarea bazei de date: 

USE biblioteca_online;

-- 3. Vizualizarea bazelor de date existente: 

SHOW DATABASES; 

-- Crearea tabelelor

-- Crearea tabelului "carti":

CREATE TABLE carti (
 id INT AUTO_INCREMENT PRIMARY KEY,
 titlu VARCHAR(100) NOT NULL,
 autor VARCHAR(100) NOT NULL,
 an_publicare INT,
 pret DECIMAL(6,2),
 stoc INT DEFAULT 0
);

-- Crearea tabelului "autori":

CREATE TABLE autori (
 id INT AUTO_INCREMENT PRIMARY KEY,
 nume VARCHAR(50) NOT NULL,
 prenume VARCHAR(50) NOT NULL,
 data_nasterii DATE
);

-- Vizualizarea structurii tabelelor:

DESCRIBE carti; 
DESCRIBE autori;

-- Operații CRUD (CREATE = INSERT, READ = SELECT, UPDATE, DELETE)

-- a) Create - Inserarea datelor

-- În tabelul "autori":

INSERT INTO autori (nume, prenume, data_nasterii) VALUES
('Eminescu', 'Mihai', '1850-01-15'),
('Creanga', 'Ion', '1837-03-01'),
('Eliade', 'Mircea', '1907-03-09');

-- În tabelul "carti":

INSERT INTO carti (titlu, autor, an_publicare, pret, stoc) VALUES
('Luceafarul', 'Mihai Eminescu', 1883, 25.99, 100),
('Amintiri din copilarie', 'Ion Creanga', 1892, 30.50, 75),
('Maitreyi', 'Mircea Eliade', 1933, 35.00, 50);

-- b) Read - Interogarea datelor 

-- Selectarea tuturor cărților: 

SELECT * FROM carti;

-- Filtrarea cărților publicate după 1900: 

SELECT * FROM carti 
WHERE an_publicare > 1900;

-- Ordonarea autorilor după data nașterii:

SELECT * FROM autori 
ORDER BY data_nasterii;

-- c) Update - Actualizarea datelor

-- Actualizarea prețului unei cărți:

UPDATE carti SET pret = 27.99 
WHERE titlu = 'Luceafarul';

-- Creșterea stocului pentru toate cărțile:

UPDATE carti 
SET stoc = stoc + 10;

-- d) Delete - Ștergerea datelor

-- Ștergerea unei cărți specifice:

DELETE FROM carti 
WHERE titlu = 'Maitreyi';

-- Ștergerea autorilor născuți înainte de 1850 (demonstrație de condiție):

DELETE FROM autori 
WHERE data_nasterii < '1850-01-01';

-- Interogări avansate

-- Utilizarea funcțiilor de agregare:

SELECT AVG(pret) as pret_mediu, MAX(pret) as pret_maxim FROM carti;

-- Gruparea datelor:

SELECT an_publicare, COUNT(*) as numar_carti
FROM carti
GROUP BY an_publicare;

-- Utilizarea JOINS pentru a combina informații din ambele tabele:

SELECT c.titlu, CONCAT(a.prenume, ' ', a.nume) as autor_complet
FROM carti c
JOIN autori a ON c.autor = CONCAT(a.prenume, ' ', a.nume);

/* Temă
Să se creeze o tabelă "comenzi" care să conțină informații despre comenzile de cărți, inclusiv id-ul cărții
comandate, cantitatea și data comenzii. In noua tabelă să se insereze 10 înregistrări. Să se creeze o
interogare care să afișeze detaliile complete ale comenzilor, inclusiv titlul cărții și numele autorului. */

CREATE TABLE comenzi (
  id INT AUTO_INCREMENT PRIMARY KEY,
  id_carte INT NOT NULL,
  cantitate INT NOT NULL,
  data_comanda DATE NOT NULL,
  FOREIGN KEY (id_carte) REFERENCES carti(id)
);

INSERT INTO comenzi (id_carte, cantitate, data_comanda) VALUES 
(1, 2, '2025-10-01'),
(2, 1, '2025-10-02'),
(1, 3, '2025-10-03'),
(2, 2, '2025-10-04'),
(1, 1, '2025-10-05'),
(2, 4, '2025-10-06'),
(1, 5, '2025-10-07'),
(2, 2, '2025-10-08'),
(1, 1, '2025-10-09'),
(2, 3, '2025-10-10');

SELECT comenzi.id AS id_comanda, carti.titlu, carti.autor, comenzi.cantitate, 
comenzi.data_comanda, (carti.pret * comenzi.cantitate) AS total_comanda
FROM comenzi
JOIN carti ON comenzi.id_carte = carti.id;

-- Crearea și gestionarea unei baze de date MySQL în linia de comandă

/* Compania "EconoShop" dorește să implementeze o bază de date pentru gestionarea activităților sale. 
Baza de date trebuie să includă informații despre clienți, produse, comenzi, detalii comenzi și 
angajați. Relațiile dintre entități sunt următoarele:
a) Clienții pot plasa mai multe comenzi.
b) Fiecare comandă include mai multe produse.
c) Fiecare produs este gestionat de un angajat. 

Sarcini

1. Conectare la MySQL:
- Deschide terminalul și conectează-te la serverul MySQL: mysql -u root -p;

2. Crearea bazei de date: 
- Creează o bază de date numită EconoShop: CREATE DATABASE EconoShop;
- Selectează baza de date: USE EconoShop; 

3. Crearea tabelelor:
- Creează cele 5 tabele necesare: clients, employees, products, orders și order_details. */

-- a. Tabelul clients (acest tabel stochează informații despre clienți):

CREATE TABLE clients (
 client_id INT AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(100) NOT NULL,
 email VARCHAR(100) UNIQUE,
 phone VARCHAR(15),
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- b. Tabelul employees (acest tabel stochează informații despre angajați):

CREATE TABLE employees (
 employee_id INT AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(100) NOT NULL,
 position VARCHAR(50),
 hire_date DATE,
 salary DECIMAL(10, 2)
);

-- c. Tabelul products (acest tabel stochează informații despre produse și face referință la angajații care le gestionează):

CREATE TABLE products (
 product_id INT AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(100) NOT NULL,
 price DECIMAL(10, 2) NOT NULL,
 stock INT DEFAULT 0,
 managed_by INT,
 FOREIGN KEY (managed_by) REFERENCES employees(employee_id)
 ON DELETE SET NULL
 ON UPDATE CASCADE
);

-- d. Tabelul orders (acest tabel stochează informații despre comenzile făcute de clienți):

CREATE TABLE orders (
 order_id INT AUTO_INCREMENT PRIMARY KEY,
 client_id INT,
 order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 total_price DECIMAL(10, 2) DEFAULT 0,
 FOREIGN KEY (client_id) REFERENCES clients(client_id)
 ON DELETE CASCADE
 ON UPDATE CASCADE
);

-- e. Tabelul order_details (acest tabel stochează detalii despre produsele incluse în fiecare comandă):

CREATE TABLE order_details (
 order_detail_id INT AUTO_INCREMENT PRIMARY KEY,
 order_id INT,
 product_id INT,
 quantity INT NOT NULL,
 price DECIMAL(10, 2) NOT NULL,
 FOREIGN KEY (order_id) REFERENCES orders(order_id)
 ON DELETE CASCADE
 ON UPDATE CASCADE,
 FOREIGN KEY (product_id) REFERENCES products(product_id)
 ON DELETE CASCADE
 ON UPDATE CASCADE
);

/* 4. Popularea bazei de date cu date inițiale
- Populează tabelele cu date de test. */

-- a. Inserarea clienților:

INSERT INTO clients (name, email, phone) VALUES
 ('Ion Popescu', 'ion.popescu@gmail.com', '0722334455'),
 ('Maria Ionescu', 'maria.ionescu@yahoo.com', '0733445566'),
 ('Andrei Georgescu', 'andrei.georgescu@gmail.com', '0744556677');

-- b. Inserarea angajaților:

INSERT INTO employees (name, position, hire_date, salary) VALUES
 ('Elena Vasile', 'Manager', '2020-01-15', 5000.00),
 ('George Marinescu', 'Asistent', '2021-06-01', 3000.00);

-- c. Inserarea produselor:

INSERT INTO products (name, price, stock, managed_by) VALUES
 ('Laptop Lenovo', 3500.00, 10, 1),
 ('Telefon Samsung', 2500.00, 20, 2),
 ('Casti Audio', 150.00, 50, 2);

-- d. Inserarea comenzilor:

INSERT INTO orders (client_id, total_price) VALUES
 (1, 3650.00),
 (2, 150.00);

-- e. Inserarea detaliilor comenzilor:

INSERT INTO order_details (order_id, product_id, quantity, price) VALUES
 (1, 1, 1, 3500.00),
 (1, 3, 1, 150.00),
 (2, 3, 1, 150.00);

/* 5. Interogări pentru verificare
- Execută următoarele interogări pentru a verifica datele introduse. */

-- Afișează toți clienții:

SELECT * FROM clients;

-- Afișează toate produsele și angajații care le gestionează:

SELECT p.name AS Product, e.name AS Managed_By
FROM products p
LEFT JOIN employees e ON p.managed_by = e.employee_id;

-- Afișează comenzile și detaliile aferente:

SELECT o.order_id, c.name AS Client, p.name AS Product, od.quantity,
od.price FROM orders o
JOIN clients c ON o.client_id = c.client_id
JOIN order_details od ON o.order_id = od.order_id
JOIN products p ON od.product_id = p.product_id;

-- Actualizează stocul produselor după plasarea comenzilor:

UPDATE products
SET stock = stock - 1
WHERE product_id = 1;

-- Șterge un client și verifică efectele în cascadă asupra comenzilor și detaliilor comenzilor:

DELETE FROM clients 
WHERE client_id = 1;

/* Modificarea tabelelor folosind ALTER TABLE
Execută 5 modificări asupra bazei de date utilizând comanda ALTER TABLE. */

-- 1. Adaugă o coloană nouă în tabelul clients pentru a stoca adresa clientului:

ALTER TABLE clients 
ADD COLUMN address VARCHAR(200);

-- 2. Modifică tipul de date al coloanei phone din tabelul clients pentru a accepta numere mai lungi:

ALTER TABLE clients 
MODIFY phone VARCHAR(20);

-- 3. Adaugă o constrângere pentru a face coloana email unic identificabilă (UNIQUE):

ALTER TABLE clients 
ADD CONSTRAINT unique_email UNIQUE (email);

-- 4. Șterge coloana hire_date din tabelul employees:

ALTER TABLE employees 
DROP COLUMN hire_date;

-- 5. Renumește coloana position din tabelul employees în job_title:

ALTER TABLE employees 
CHANGE position job_title VARCHAR(50);

/* Ștergerea datelor folosind DELETE
Execută 5 operațiuni de ștergere folosind comanda DELETE. */

-- 1. Șterge un client pe baza numelui:

DELETE FROM clients 
WHERE name = 'Ion Popescu';

-- 2. Șterge toate produsele care au stocul mai mic de 5 unități:

DELETE FROM products 
WHERE stock < 5;

-- 3. Șterge toate comenzile pentru care total_price este egal cu 0:

DELETE FROM orders 
WHERE total_price = 0;

-- 4. Șterge angajații cu un salariu mai mic de 3000 RON:

DELETE FROM employees 
WHERE salary < 3000;

-- 5. Șterge toate detaliile comenzilor asociate unui produs care nu mai există:

DELETE FROM order_details 
WHERE product_id NOT IN (
  SELECT product_id
  FROM products
);

/* Actualizarea datelor folosind UPDATE
Execută 5 operațiuni de actualizare folosind comanda UPDATE. */

-- 1. Actualizează salariul tuturor angajaților cu 10%:

UPDATE employees 
SET salary = salary * 1.10;

-- 2. Actualizează total_price pentru toate comenzile, calculând suma prețurilor din order_details:

UPDATE orders o
SET total_price = (
  SELECT SUM(od.price * od.quantity)
  FROM order_details od
  WHERE od.order_id = o.order_id
);

-- 3. Adaugă o adresă generică pentru clienții care nu au încă o adresă:

UPDATE clients 
SET address = 'Adresa necunoscută' 
WHERE address IS NULL;

-- 4. Scade stocul produselor care au fost comandate cel puțin o dată:

UPDATE products p
SET stock = stock - (
  SELECT SUM(od.quantity)
  FROM order_details od
  WHERE od.product_id = p.product_id
)
WHERE p.product_id IN (
  SELECT product_id FROM order_details
);

-- 5. Actualizează toate numele angajaților pentru a fi scrise cu litere mari:

UPDATE employees 
SET name = UPPER(name);

/* Extragerea datelor folosind SELECT
Execută 5 interogări complexe folosind comanda SELECT. */

-- 1. Afișează numele clienților și numărul comenzilor plasate de fiecare:

SELECT c.name AS client_name, COUNT(o.order_id) AS order_count
FROM clients c
LEFT JOIN orders o ON c.client_id = o.client_id
GROUP BY c.name;

-- 2. Afișează toate produsele, împreună cu numele angajaților care le gestionează:

SELECT p.name AS product_name, e.name AS employee_name
FROM products p
LEFT JOIN employees e ON p.managed_by = e.employee_id;

-- 3. Afișează comenzile, totalul lor și numele clientului care le-a plasat:

SELECT o.order_id, o.total_price, c.name AS client_name
FROM orders o
INNER JOIN clients c ON o.client_id = c.client_id;

-- 4. Afișează produsele care nu au fost comandate niciodată:

SELECT p.name AS product_name
FROM products p
WHERE p.product_id NOT IN (SELECT product_id FROM order_details);

-- 5. Afișează numele și salariile angajaților care gestionează produse cu stoc mai mare de 10:

SELECT DISTINCT e.name, e.salary
FROM employees e
INNER JOIN products p ON e.employee_id = p.managed_by
WHERE p.stock > 10;

-- Temă pentru acasă

-- a) Modificarea bazei de date (ALTER TABLE modifică structura tabelului, nu datele din tabel):

-- 1. Adaugă o coloană discount (reducere) în tabelul products și setează o valoare implicită de 0%.

ALTER TABLE products 
ADD discount DECIMAL(5,2) DEFAULT 0;

-- 2. Creează o constrângere pentru a face coloana phone din tabelul clients obligatorie.

ALTER TABLE clients
MODIFY phone VARCHAR(20) NOT NULL;

-- 3. Renumește tabelul employees în staff.

ALTER TABLE employees 
RENAME TO staff;

-- 4. Adaugă o cheie străină în tabelul clients pentru a lega clienții de un angajat care îi gestionează (managed_by).

ALTER TABLE clients
ADD managed_by INT;

-- b) Manipularea datelor:

-- 1. Șterge toate comenzile plasate înainte de o anumită dată.

DELETE FROM orders
WHERE order_date < '2004-18-01';

-- 2. Actualizează prețul tuturor produselor cu o reducere de 15%.

UPDATE products
SET price = price * 0.85;

-- 3. Afișează toate comenzile care au mai mult de 3 produse incluse.

SELECT o.order_id, COUNT(od.product_id) AS numar_produse
FROM orders o
JOIN order_details od ON o.order_id = od.order_id
GROUP BY o.order_id
HAVING COUNT(od.product_id) > 3;

-- 4. Afișează numele clienților care au plasat comenzi cu o valoare totală mai mare de 5000 RON.

SELECT c.name
FROM clients c
JOIN orders o ON c.client_id = o.client_id
WHERE o.total_price > 5000;

-- c) Interogări complexe:

-- 1. Găsește produsul cel mai comandat și numărul de comenzi în care apare.

SELECT od.product_id, COUNT(*) AS numar_comenzi
FROM order_details od
GROUP BY od.product_id
ORDER BY numar_comenzi DESC
LIMIT 1;

-- 2. Afișează toți angajații care gestionează produse cu un preț mediu mai mic de 100 RON.

SELECT s.name, AVG(p.price) AS pret_mediu
FROM staff s
JOIN products p ON s.employee_id = p.managed_by
GROUP BY s.name
HAVING AVG(p.price) < 100;

-- 3. Afișează comenzile care includ produse gestionate de cel puțin doi angajați diferiți.

SELECT od.order_id
FROM order_details od
JOIN products p ON od.product_id = p.product_id
GROUP BY od.order_id
HAVING COUNT(DISTINCT p.managed_by) >= 2;

-- 4. Găsește clienții care nu au plasat nicio comandă în ultimele 6 luni. 

SELECT c.name
FROM clients c
LEFT JOIN orders o 
       ON c.client_id = o.client_id 
       AND o.order_date >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH)
WHERE o.order_id IS NULL;

-- Să se exporte respectiv importe baza de date magazin2 în format SQL cu ajutorul interfeței grafice phpMyAdmin

-- Rezolvare - export:

-- Pas1. Se lansează în execuție Wamp sau XAMPP în funcție de ce există instalat pe calculatorul fiecăruia;
-- Pas2. Se verifică panoul de control a lui Wamp sau XAMPP;
-- Pas3. Se lansează browserul și se introduce adresa http://localhost/phpmyadmin;
-- Pas4. În fereastra apărută pe ecran se apasă butonul GO;
-- Pas5. Se selectează pictograma căsuță adică Home;
-- Pas6. Se selectează baza de date magazin2;
-- Pas7. Se selectează fila export și se alege formatul SQL pentru a realiza exportul;
-- Pas8. Se obține fișierul magazin2.sql;
-- Pas9. Se redenumește fișierul ca magazin3.sql.

-- Rezolvare - import:

-- Pas1. Se lansează în execuție Wamp sau XAMPP în funcție de ce există instalat pe calculatorul fiecăruia;
-- Pas2. Se verifică panoul de control a lui Wamp sau XAMPP;
-- Pas3. Se lansează browserul și se introduce adresa http://localhost/phpmyadmin;
-- Pas4. În fereastra apărută pe ecran se apasă butonul GO;
-- Pas5. Se selectează pictograma căsuță adică Home;
-- Pas6. Se crează baza de date magazin3;
-- Pas7. Se selectează fila import și se alege fișierul magazin3.sql pentru a realiza importul;
-- Pas8. Se obține baza de date magazin3.