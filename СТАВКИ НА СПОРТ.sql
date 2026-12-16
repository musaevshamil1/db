
CREATE TYPE weight_class_enum AS ENUM (
    'Flyweight',
    'Bantamweight',
    'Featherweight',
    'Lightweight',
    'Welterweight',
    'Middleweight',
    'Light Heavyweight',
    'Heavyweight'
);

CREATE TYPE result_method_enum AS ENUM (
    'KO',
    'TKO',
    'Submission',
    'Decision',
    'Draw',
    'No Contest'
);

CREATE TYPE bet_status_enum AS ENUM (
    'pending',
    'win',
    'lose'
);

CREATE TABLE organizations (
    org_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    country VARCHAR(100)
);

CREATE TABLE events (
    event_id SERIAL PRIMARY KEY,
    org_id INT NOT NULL REFERENCES organizations(org_id) ON DELETE CASCADE,
    name VARCHAR(150) NOT NULL,
    event_date TIMESTAMP NOT NULL,
    location VARCHAR(150)
);

CREATE TABLE fighters (
    fighter_id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    nickname VARCHAR(100),
    wins INT NOT NULL DEFAULT 0 CHECK (wins >= 0),
    losses INT NOT NULL DEFAULT 0 CHECK (losses >= 0),
    draws INT NOT NULL DEFAULT 0 CHECK (draws >= 0),
    weight_class weight_class_enum NOT NULL
);

CREATE TABLE fights (
    fight_id SERIAL PRIMARY KEY,
    event_id INT NOT NULL REFERENCES events(event_id) ON DELETE CASCADE,
    fighter1_id INT NOT NULL REFERENCES fighters(fighter_id) ON DELETE CASCADE,
    fighter2_id INT NOT NULL REFERENCES fighters(fighter_id) ON DELETE CASCADE,
    winner_id INT REFERENCES fighters(fighter_id) ON DELETE CASCADE,
    weight_class weight_class_enum NOT NULL,
    result_method result_method_enum,
    round INT CHECK (round IS NULL OR round BETWEEN 1 AND 5),
    CHECK (fighter1_id <> fighter2_id)
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    balance DECIMAL(10,2) NOT NULL DEFAULT 0.00 CHECK (balance >= 0),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE bets (
    bet_id SERIAL PRIMARY KEY,
    user_id INT NOT NULL REFERENCES users(user_id) ON DELETE CASCADE,
    fight_id INT NOT NULL REFERENCES fights(fight_id) ON DELETE CASCADE,
    predicted_winner_id INT NOT NULL REFERENCES fighters(fighter_id) ON DELETE CASCADE,
    amount DECIMAL(10,2) NOT NULL CHECK (amount > 0),
    odds DECIMAL(6,2) NOT NULL CHECK (odds > 1.00),
    status bet_status_enum NOT NULL DEFAULT 'pending'
);

INSERT INTO organizations (name, country) VALUES
('UFC', 'USA'),
('Bellator', 'USA'),
('PFL', 'USA'),
('ACA', 'Russia');

INSERT INTO events (org_id, name, event_date, location) VALUES
(1, 'UFC 300', '2026-05-02 22:00:00', 'Las Vegas'),
(1, 'UFC 301', '2026-05-10 22:00:00', 'Rio de Janeiro'),
(1, 'UFC 302', '2026-05-17 22:00:00', 'Newark'),
(2, 'Bellator 311', '2026-05-24 21:00:00', 'London'),
(3, 'PFL 5', '2026-05-30 20:00:00', 'New York'),
(1, 'UFC Fight Night 250', '2026-01-18 21:00:00', 'Abu Dhabi'),
(2, 'Bellator 305', '2026-02-14 21:00:00', 'Dublin'),
(4, 'ACA 175', '2026-02-28 20:00:00', 'Grozny'),
(1, 'UFC 298', '2026-03-08 22:00:00', 'Anaheim'),
(3, 'PFL 2', '2026-04-04 20:00:00', 'Atlanta'),
(1, 'UFC 299', '2026-04-13 22:00:00', 'Miami'),
(2, 'Bellator 315', '2026-06-14 21:00:00', 'Paris'),
(3, 'PFL 8', '2026-07-20 20:00:00', 'Seattle'),
(1, 'UFC 305', '2026-08-17 22:00:00', 'Perth'),
(4, 'ACA 185', '2026-09-28 20:00:00', 'Sochi');

INSERT INTO fighters (name, nickname, wins, losses, draws, weight_class) VALUES
('Ислам Махачев', 'The Eagle', 25, 1, 0, 'Lightweight'),
('Чарльз Оливейра', 'Do Bronx', 34, 10, 0, 'Lightweight'),
('Арман Царукян', 'Ahalkalakets', 21, 3, 0, 'Lightweight'),
('Джастин Гэтжи', 'The Highlight', 25, 4, 0, 'Lightweight'),
('Леон Эдвардс', 'Rocky', 22, 4, 0, 'Welterweight'),
('Белал Мухаммад', 'Remember the Name', 24, 3, 0, 'Welterweight'),
('Шавкат Рахмонов', 'Nomad', 18, 0, 0, 'Welterweight'),
('Камару Усман', 'The Nigerian Nightmare', 20, 4, 0, 'Welterweight'),
('Алекс Перейра', 'Poatan', 11, 2, 0, 'Light Heavyweight'),
('Магомед Анкалаев', 'The Russian Terror', 20, 1, 1, 'Light Heavyweight'),
('Иржи Прохазка', 'Denisa', 30, 4, 0, 'Light Heavyweight'),
('Исраэль Адесанья', 'The Last Stylebender', 24, 3, 0, 'Middleweight'),
('Дрикус дю Плесси', 'Stillknocks', 22, 2, 0, 'Middleweight'),
('Шон Стрикленд', 'Tarzan', 28, 6, 0, 'Middleweight'),
('Хамзат Чимаев', 'Borz', 13, 0, 0, 'Middleweight'),
('Илия Топурия', 'El Matador', 15, 0, 0, 'Featherweight'),
('Макс Холлоуэй', 'Blessed', 26, 7, 0, 'Featherweight'),
('Александр Волкановски', 'The Great', 26, 4, 0, 'Featherweight'),
('Мовсар Евлоев', 'The Artist', 18, 0, 0, 'Featherweight'),
('Шон О''Мэлли', 'Sugar', 18, 2, 0, 'Bantamweight'),
('Мераб Двалишвили', 'Machine', 17, 4, 0, 'Bantamweight'),
('Петр Ян', 'No Mercy', 17, 5, 0, 'Bantamweight'),
('Александре Пантожа', 'The Cannibal', 27, 5, 0, 'Flyweight'),
('Джон Джонс', 'Bones', 27, 1, 0, 'Heavyweight'),
('Том Аспиналл', 'The Honey Badger', 15, 3, 0, 'Heavyweight');

INSERT INTO fights (event_id, fighter1_id, fighter2_id, winner_id, weight_class, result_method, round) VALUES
(1, 1, 2, 1, 'Lightweight', 'Submission', 4),
(1, 9, 10, 9, 'Light Heavyweight', 'KO', 2),
(1, 12, 13, NULL, 'Middleweight', 'Draw', 3),
(1, 16, 17, 16, 'Featherweight', 'KO', 3),
(2, 3, 4, 3, 'Lightweight', 'Decision', 5),
(2, 20, 21, 21, 'Bantamweight', 'Decision', 5),
(2, 23, 20, 23, 'Flyweight', 'Submission', 2),
(3, 5, 6, 6, 'Welterweight', 'Decision', 5),
(3, 7, 8, 7, 'Welterweight', 'TKO', 3),
(3, 12, 13, NULL, 'Middleweight', 'Draw', 5),
(4, 11, 10, 10, 'Light Heavyweight', 'KO', 1),
(4, 18, 19, 18, 'Featherweight', 'Decision', 5),
(5, 20, 22, 20, 'Bantamweight', 'KO', 2),
(5, 24, 25, NULL, 'Heavyweight', NULL, NULL),
(5, 1, 3, NULL, 'Lightweight', NULL, NULL),
(6, 14, 15, 15, 'Middleweight', 'Submission', 1),
(6, 23, 21, 23, 'Flyweight', 'Decision', 5),
(7, 5, 8, 5, 'Welterweight', 'Decision', 5),
(7, 16, 18, 16, 'Featherweight', 'TKO', 2),
(8, 11, 9, 9, 'Light Heavyweight', 'KO', 2),
(8, 22, 21, 21, 'Bantamweight', 'Decision', 5),
(9, 2, 4, 2, 'Lightweight', 'Submission', 3),
(9, 13, 14, 13, 'Middleweight', 'TKO', 4),
(9, 24, 25, NULL, 'Heavyweight', 'Draw', 3),
(10, 7, 6, 7, 'Welterweight', 'KO', 4),
(10, 19, 17, 17, 'Featherweight', 'Decision', 5),
(11, 1, 2, 1, 'Lightweight', 'TKO', 3),
(11, 9, 11, 9, 'Light Heavyweight', 'Decision', 5),
(12, 14, 15, 15, 'Middleweight', 'Submission', 2),
(12, 24, 25, NULL, 'Heavyweight', NULL, NULL),
(13, 20, 22, NULL, 'Bantamweight', NULL, NULL),
(14, 16, 19, NULL, 'Featherweight', NULL, NULL),
(15, 11, 10, NULL, 'Light Heavyweight', NULL, NULL);

INSERT INTO users (username, email, balance) VALUES
('vanya_kek', 'vanya@mail.ru', 5000.00),
('petya_pro', 'petya@mail.ru', 12000.50),
('mma_fan_99', 'fan99@mail.ru', 800.00),
('bettor_777', 'bettor777@mail.ru', 15000.00),
('test_user', 'test@mail.ru', 100.00),
('khabib_time', 'khabib@mail.ru', 7500.00),
('knockout_king', 'ko_king@mail.ru', 3200.00),
('lucky_strike', 'lucky@mail.ru', 9500.00),
('fight_guru', 'guru@mail.ru', 6400.00),
('pro_bettor', 'pro@mail.ru', 18000.00),
('red_corner', 'red@mail.ru', 2100.00),
('blue_corner', 'blue@mail.ru', 4300.00),
('octagon_fan', 'octagon@mail.ru', 3100.00),
('ufc_addict', 'addict@mail.ru', 8900.00),
('casual_viewer', 'casual@mail.ru', 550.00);

INSERT INTO bets (user_id, fight_id, predicted_winner_id, amount, odds, status) VALUES
(1, 1, 1, 1000.00, 1.85, 'win'),
(2, 1, 2, 500.00, 2.10, 'lose'),
(3, 1, 1, 1500.00, 1.70, 'win'),
(4, 2, 10, 2000.00, 2.00, 'lose'),
(2, 2, 9, 800.00, 1.90, 'win'),
(5, 4, 16, 300.00, 1.60, 'win'),
(6, 4, 17, 1200.00, 2.40, 'lose'),
(2, 5, 4, 1000.00, 2.20, 'lose'),
(7, 5, 3, 1500.00, 1.75, 'win'),
(8, 6, 20, 2000.00, 1.95, 'lose'),
(2, 6, 20, 700.00, 1.95, 'lose'),
(9, 7, 23, 900.00, 1.50, 'win'),
(10, 8, 5, 2500.00, 1.80, 'lose'),
(2, 8, 5, 600.00, 1.80, 'lose'),
(11, 9, 7, 1100.00, 1.65, 'win'),
(12, 11, 11, 1300.00, 2.15, 'lose'),
(2, 11, 11, 900.00, 2.15, 'lose'),
(13, 12, 18, 1700.00, 1.70, 'win'),
(14, 13, 20, 2100.00, 1.85, 'win'),
(2, 13, 22, 400.00, 2.90, 'lose'),
(15, 16, 15, 1000.00, 2.30, 'win'),
(1, 16, 14, 800.00, 1.75, 'lose'),
(3, 17, 23, 1400.00, 1.55, 'win'),
(2, 17, 21, 1100.00, 2.60, 'lose'),
(4, 18, 5, 1600.00, 1.90, 'win'),
(5, 19, 16, 500.00, 1.45, 'win'),
(2, 19, 18, 1000.00, 2.80, 'lose'),
(6, 20, 11, 1800.00, 2.10, 'lose'),
(7, 21, 21, 1200.00, 1.65, 'win'),
(8, 22, 2, 2200.00, 1.85, 'win'),
(2, 22, 4, 750.00, 2.05, 'lose'),
(9, 23, 13, 1300.00, 1.80, 'win'),
(10, 25, 7, 1900.00, 1.75, 'win'),
(2, 25, 6, 850.00, 2.15, 'lose'),
(11, 26, 17, 1600.00, 1.60, 'win'),
(12, 27, 1, 2400.00, 1.40, 'win'),
(2, 27, 2, 950.00, 3.10, 'lose'),
(13, 28, 9, 1500.00, 1.70, 'win'),
(14, 29, 15, 2000.00, 1.55, 'win'),
(2, 29, 14, 650.00, 2.50, 'lose'),
(15, 14, 24, 1000.00, 1.50, 'pending'),
(1, 15, 1, 1200.00, 1.65, 'pending'),
(3, 30, 25, 800.00, 1.80, 'pending'),
(4, 31, 20, 1500.00, 1.90, 'pending'),
(5, 32, 16, 400.00, 1.60, 'pending'),
(6, 33, 10, 1100.00, 2.20, 'pending'),
(7, 3, 12, 500.00, 3.50, 'lose'),
(8, 3, 13, 500.00, 3.50, 'lose'),
(9, 10, 12, 600.00, 3.40, 'lose'),
(10, 10, 13, 600.00, 3.40, 'lose');

----1----
SELECT
    f.name,
    (SELECT COUNT(*) FROM fights WHERE winner_id = f.fighter_id) AS win,
    (SELECT COUNT(*) FROM fights 
     WHERE (fighter1_id = f.fighter_id OR fighter2_id = f.fighter_id)
     AND winner_id IS NOT NULL 
     AND winner_id <> f.fighter_id) AS lose,
    (SELECT COUNT(*) FROM fights 
     WHERE (fighter1_id = f.fighter_id OR fighter2_id = f.fighter_id)
       AND result_method = 'Draw') AS draws
FROM fighters f;


---2-----
SELECT u.username, COUNT(*) AS lose_count
FROM users u
JOIN bets b ON b.user_id = u.user_id
WHERE b.status = 'lose'
GROUP BY u.username
ORDER BY lose_count DESC
LIMIT 1;

---3---
SELECT EXTRACT(MONTH FROM event_date) AS month, COUNT(*) AS events_count
FROM events
WHERE EXTRACT(YEAR FROM event_date) = EXTRACT(YEAR FROM CURRENT_DATE)
GROUP BY month
ORDER BY events_count DESC
LIMIT 1;

---4----
SELECT e.name, count(*) as draws_count
FROM fights f
JOIN events e ON f.event_id = e.event_id
WHERE f.result_method = 'Draw'
GROUP BY e.name

---5---
SELECT e.name, AVG(f.round) AS avg_rounds
FROM events e
JOIN fights f ON e.event_id = f.event_id
WHERE f.round IS NOT NULL
GROUP BY e.name;
