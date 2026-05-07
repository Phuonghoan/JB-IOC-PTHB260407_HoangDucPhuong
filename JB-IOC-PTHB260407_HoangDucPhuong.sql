-- PHẦN 1
-- Tạo bảng
CREATE TABLE Passengers (
    passenger_id VARCHAR(5) PRIMARY KEY NOT NULL,
    passenger_full_name VARCHAR(100) NOT NULL,
    passenger_email VARCHAR(100) NOT NULL,
	passenger_phone VARCHAR(15) NOT NULL,
	passenger_cccd VARCHAR(20) NOT NULL
);

CREATE TABLE Trains (
    train_id VARCHAR(5) PRIMARY KEY NOT NULL,
    train_name VARCHAR(100) NOT NULL,
    train_type VARCHAR(10) NOT NULL,
	total_seats INT NOT NULL
);

CREATE TABLE Tickets (
    ticket_id VARCHAR(5) PRIMARY KEY NOT NULL,
    passenger_id VARCHAR(5) NOT NULL,
    train_id VARCHAR(5) NOT NULL,
	departure_date DATE NOT NULL,
	seat_number VARCHAR(10) NOT NULL,
	ticket_price DECIMAL(10,2) NOT NULL,
	FOREIGN KEY (passenger_id) REFERENCES Passengers(passenger_id),
	FOREIGN KEY (train_id) REFERENCES Trains(train_id)
);

CREATE TABLE Transactions (
    transaction_id VARCHAR(5) PRIMARY KEY NOT NULL,
    ticket_id VARCHAR(5) NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
	transaction_date DATE NOT NULL,
	amount DECIMAL(10,2) NOT NULL,
	FOREIGN KEY (ticket_id) REFERENCES Tickets(ticket_id)
);

-- Dữ liệu mẫu
INSERT INTO Passengers (passenger_id, passenger_full_name, passenger_email, passenger_phone, passenger_cccd) VALUES
('P001', 'NGUYEN VAN AN', 'an.nguyen@example.com', '0912345678', '001234567890'),
('P002', 'Tran Thi Binh', 'binh.tran@example.com', '0923456789', '002345678901'),
('P003', 'Le Minh Chau', 'chau.le@example.com', '0934567890', '003456789012'),
('P004', 'Pham Quoc Dat', 'dat.pham@example.com', '0945678901', '004567890123'),
('P005', 'Vo Thanh Em', 'em.vo@example.com', '0956789012', '005678901234');

INSERT INTO Trains (train_id, train_name, train_type, total_seats) VALUES
('T001', 'Tau Thong Nhat 1', 'SE', 500),
('T002', 'Tau Thong Nhat 2', 'TN', 450),
('T003', 'Tau Sai Gon - Hue', 'SE', 400),
('T004', 'Tau Ha Noi - Lao Cai', 'TN', 350),
('T005', 'Tau Da Nang Express', 'SE', 300);

INSERT INTO Tickets (ticket_id, passenger_id, train_id, departure_date, seat_number, ticket_price) VALUES
('TK001', 'P001', 'T001', 2025-06-10, 'A01', 850000),
('TK002', 'P002', 'T002', 2025-06-11, 'B05', 650000),
('TK003', 'P003', 'T003', 2025-06-12, 'C10', 720000),
('TK004', 'P004', 'T004', 2025-06-13, 'D12', 500000),
('TK005', 'P005', 'T005', 2025-06-14, 'E08', 900000);

INSERT INTO Transactions (transaction_id, ticket_id, payment_method, transaction_date, amount) VALUES
('TR001', 'TK001', 'Credit Card', 2025-06-01, 850000),
('TR002', 'TK002', 'Cash', 2025-06-02, 650000),
('TR003', 'TK003', 'Bank Transfer', 2025-06-03, 720000),
('TR004', 'TK004', 'E-Wallet', 2025-06-04, 500000),
('TR005', 'TK005', 'Credit Card', 2025-06-05, 900000);

-- Update giảm giá vé 15% cho các vé khởi hành trước 2025-05-01
UPDATE Tickets 
SET ticket_price = ticket_price * 0.85
WHERE departure_date < 2025-05-01;

-- DELETE các giao dịch có phương thức là E-Wallet và số tiền nhỏ hơn 200.000VND
DELETE Transactions
WHERE payment_method = 'E-Wallet' OR amount < 200000;

-- PHẦN 2
-- Truy vấn dữ liệu

-- Lấy thông tin hành khách gồm: mã HK, họ tên, email, SĐT sắp xếp theo họ tên giảm dần.
SELECT passenger_id, passenger_full_name, passenger_email, passenger_phone 
FROM Passengers
ORDER BY passenger_full_name DESC;

-- Lấy danh sách đoàn tàu gồm: mã tàu, tên tàu, tổng số ghế, sắp xếp theo số ghế tăng dần.
SELECT train_id, train_name, total_seats
FROM Trains
ORDER BY total_seats ASC;

-- Lấy thông tin vé đã đặt gồm: Họ tên hành khách, Tên tàu, Ngày khởi hành, Số ghế.
SELECT passenger_id, train_id, departure_date, seat_number
FROM Tickets;

-- Lấy danh sách hành khách và tổng tiền đã thanh toán: mã HK, họ tên, phương thức thanh toán, số tiền thanh toán, sắp xếp theo số tiền tăng dần.
SELECT transaction_id, ticket_id, payment_method, amount
FROM Transactions
ORDER BY amount ASC;

-- Lấy thông tin hành khách từ vị trí thứ 3 đến thứ 5 trong bảng Passengers sắp xếp theo tên (Z-A).
SELECT passenger_id, passenger_full_name, passenger_email, passenger_phone, passenger_cccd
FROM Passengers 
ORDER BY passenger_full_name DESC
LIMIT 2;

-- Liệt kê các hành khách đã đặt ít nhất 3 vé tàu.
SELECT passenger_id, COUNT(ticket_id) AS total_ticket
FROM Tickets
GROUP BY passenger_id
HAVING COUNT(ticket_id) >= 3

-- Liệt kê các đoàn tàu đã có hơn 10 lượt khách đặt vé.

-- Lấy danh sách hành khách có tổng tiền giao dịch > 2.000.000 VNĐ, gồm: mã HK, họ tên, mã tàu, tổng tiền.

-- Lấy danh sách hành khách có tên chứa chữ "Hoàng" hoặc địa chỉ email thuộc miền "@gmail.com". Sắp xếp theo tên tăng dần.
SELECT *
FROM Passengers
WHERE passenger_full_name LIKE '%Hoang%' OR passenger_email LIKE '%@gmail.com%'
ORDER BY passenger_full_name ASC;

-- Lấy danh sách đoàn tàu (trang thứ 2, mỗi trang 5 bản ghi) sắp xếp theo số ghế giảm dần.
SELECT *
FROM Trains 
ORDER BY total_seats DESC
LIMIT 5 OFFSET 5;

-- PHẦN 3
-- Tạo View vw_UpcomingTrips
CREATE VIEW vw_UpcomingTrips AS
SELECT 
    Passengers.passenger_full_name AS [full_name],
    Trains.train_name AS [train_name],
    Tickets.seat_number AS [seat_number],
    Tickets.ticket_price AS [ticket_price],
    Tickets.departure_date AS [departure_date]
FROM 
    Tickets
JOIN 
    Passengers ON Tickets.passenger_id = Passengers.passenger_id
JOIN 
    Trains ON Tickets.train_id = Trains.train_id
WHERE 
    Tickets.departure_date > '2025-06-01';

-- Tạo View vw_HighValueTickets
CREATE VIEW vw_HighValueTickets AS
SELECT 
    Passengers.passenger_full_name AS [full_name],
    Trains.train_name AS [train_name],
    Tickets.seat_number AS [seat_number],
    Tickets.ticket_price AS [ticket_price],
FROM 
    Tickets
JOIN 
    Passengers ON Tickets.passenger_id = Passengers.passenger_id
JOIN 
    Trains ON Tickets.train_id = Trains.train_id
WHERE 
    Tickets.ticket_price > 500000;

-- PHẦN 4
-- Tạo Trigger tg_check_ticket_date
CREATE TRIGGER tg_check_ticket_date
ON Tickets
FOR INSERT
AS
BEGIN
    -- Kiểm tra nếu ngày khởi hành nhỏ hơn ngày hiện tại
    IF EXISTS (
        SELECT 1
        FROM Tickets
        WHERE departure_date < CAST(GETDATE() AS DATE)
    )
    BEGIN
        -- Báo lỗi
        RAISE ERROR ('Ngày khởi hành không hợp lệ.');
        
        -- Hủy thao tác chèn dữ liệu
        ROLLBACK TRANSACTION;
    END
END;

-- Tạo Trigger tg_update_seats
CREATE TRIGGER tg_update_seats
ON Trains
AFTER INSERT
AS
BEGIN
    UPDATE Trains
    SET total_seats = total_seats - 1
    FROM Trains
    INNER JOIN Tickets ON Trains.train_id = tickets.train_id;
END;

-- PHẦN 5
-- Tạo Store Procedure sp_add_passenger
CREATE PROCEDURE sp_add_passenger
    p.passenger_id VARCHAR(5),
    p.passenger_full_name VARCHAR(100),
    p.passenger_email VARCHAR(100),
    p.passenger_phone VARCHAR(15),
    p.passenger_cccd VARCHAR(20)
LANGUAGE plpgsql
AS $$
BEGIN
        -- Thực hiện chèn dữ liệu
        INSERT INTO Passengers (passenger_id, passenger_full_name, passenger_email, passenger_phone, passenger_cccd)
        VALUES (p.passenger_id, p.passenger_full_name, p.passenger_email, p.passenger_phone, p.passenger_cccd);

        -- Xác nhận giao dịch
        COMMIT TRANSACTION;
        PRINT 'Thêm hành khách thành công.';
		
    EXCEPTION
		WHEN OTHERS THEN
		RAISE NOTICE 'Lỗi: %', SQLERRM;
        ROLLBACK;
END;
$$;

-- Tạo Store Procedure sp_cancel_ticket
CREATE PROCEDURE sp_cancel_ticket
    p.ticket_id VARCHAR(5)
LANGUAGE plpgsql
AS $$
BEGIN
        -- 1. Xóa các giao dịch liên quan trong bảng Transactions
        DELETE FROM Transactions 
        WHERE ticket_id = p.ticket_id;

        -- 2. Xóa vé trong bảng Tickets
        DELETE FROM Tickets 
        WHERE ticket_id = p.ticket_id;
		
-- Nếu có lỗi, rollback lại toàn bộ thao tác
EXCEPTION
		WHEN OTHERS THEN
		RAISE NOTICE 'Lỗi: Không thể hủy vé.';
        -- Nếu có lỗi, rollback lại toàn bộ thao tác
        ROLLBACK;
END;
$$