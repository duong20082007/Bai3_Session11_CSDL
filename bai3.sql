DELIMITER //

CREATE PROCEDURE calculate_money(
    INOUT p_money DECIMAL(18,2),       
    IN p_patient_type VARCHAR(20),     
    OUT p_notification VARCHAR(100)    
)
BEGIN
    IF p_money < 0 THEN
        SET p_money = 0;
        SET p_notification = 'Lỗi: Chi phí không hợp lệ';
    ELSE
        IF p_patient_type = 'BHYT' THEN
            SET p_money = p_money * 0.20;
            
        ELSEIF p_patient_type = 'VIP' THEN
            SET p_money = p_money * 0.90; 
            
        ELSE
            SET p_money = p_money;      
        END IF;
        
        SET p_notification = 'Đã tính toán xong';
    END IF;

END //

DELIMITER ;

DELIMITER ;
SET @money = 500000;
CALL calculate_money(@money,'BHYT',@notification);
CALL calculate_money(@money,'VIP',@notification);
CALL calculate_money(@money,'THUONG',@notification);

SET @money = -500000;	
CALL calculate_money(@money,'BHYT',@notification);

SELECT @notification;
SELECT @money