CREATE TABLE ORDERS (
OrderID INT PRIMARY KEY auto_increment,
CustomerName VARCHAR(100),
OrderDate DATETIME,
TotalAmount DECIMAL(18, 2),
Status VARCHAR(20),
IsDeleted BIT DEFAULT 0
) ;

INSERT INTO ORDERS (CustomerName, OrderDate, TotalAmount, Status) VALUES
(N'Nguyen Văn A', '2023-01-10', 500000, 'Completed' ),
(N'Khách hàng vang lai', '2023-02-15', 1200000, 'Canceled' ),
(N'Trần Thi B', '2023-05-20', 300000, 'Canceled' ),
(N'Lê Văn C', '2024-01-05', 850000, 'Completed');
SELECT * FROM ORDERS WHERE Status = 'Completed';

-- giải pháp 1:xóa dữ liệu hoàn toàn,độ rủi ro cao,tốc độ nhanh
DELETE FROM ORDERS
WHERE Status = 'Canceled';

-- giải pháp 2: đánh dấu đã xóa ở các hàng có status là canceled,tốc độ chậm,độ ruit ro thấp,có thể lấy lại dữ liệu
UPDATE ORDERS
SET IsDeleted = 1
WHERE Status = 'Canceled';

SELECT * FROM ORDERS
WHERE IsDeleted = 0;

SELECT * FROM ORDERS
WHERE Status = 'Canceled';