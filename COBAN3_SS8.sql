CREATE DATABASE SS8_C3;

CREATE TABLE phim (
    id INT PRIMARY KEY,
    tieu_de VARCHAR(255),
    dao_dien VARCHAR(255),
    nam_phat_hanh INT,
    the_loai VARCHAR(100),
    diem_danh_gia DECIMAL(3,1)
);

-- 2. Chèn dữ liệu mẫu
INSERT INTO phim (id, tieu_de, dao_dien, nam_phat_hanh, the_loai, diem_danh_gia) VALUES
(1, 'Inception', 'Christopher Nolan', 2010, 'Khoa học viễn tưởng', 8.8),
(2, 'The Dark Knight', 'Christopher Nolan', 2008, 'Hành động', 9.0),
(3, 'Parasite', 'Bong Joon Ho', 2019, 'Tâm lý', 8.5),
(4, 'Mắt Biếc', 'Victor Vũ', 2019, 'Lãng mạn', 7.8),
(5, 'Interstellar', 'Christopher Nolan', 2014, 'Khoa học viễn tưởng', 8.6),
(6, 'Avengers: Endgame', 'Anthony Russo', 2019, 'Hành động', 8.4),
(7, 'Joker', 'Todd Phillips', 2019, 'Tâm lý', 8.4);

-- 3. Truy vấn thực hành

-- a) Tìm tất cả các bộ phim của đạo diễn 'Christopher Nolan'
SELECT *
FROM phim
WHERE dao_dien = 'Christopher Nolan';

-- b) Liệt kê các bộ phim phát hành trong thập kỷ 2010 (2010-2019)
SELECT *
FROM phim
WHERE nam_phat_hanh BETWEEN 2010 AND 2019;

-- c) Tính điểm đánh giá trung bình của tất cả các bộ phim
SELECT AVG(diem_danh_gia) AS diem_trung_binh
FROM phim;

-- d) Liệt kê 3 bộ phim có điểm đánh giá cao nhất, sắp xếp theo thứ tự điểm từ cao xuống thấp
SELECT *
FROM phim
ORDER BY diem_danh_gia DESC