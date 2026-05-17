Phần A:
UPDATE Appointments
SET appointment_date = '2025-01-01'
WHERE appointment_id = 104;

Sự khác biệt cốt lõi giữa OLD.appointment_date và NEW.appointment_date trong thao tác này là OLD là lấy giá trị cũ trước khi được cập nhật và New là lấy giá trị sau khi cập nhật.
Thì trong thao tác này thì OLD đang lấy lịch khám ban đầu(hơn ngày hiện tại) nên điều kiện là sai nên cảnh báo không chạy và dữ liệu được lưu.

DROP TRIGGER  PreventPastAppointments ;

DELIMITER //

CREATE TRIGGER PreventPastAppointments
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
    -- Use NEW.appointment_date to check the incoming value
    IF NEW.appointment_date < NOW() THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Lỗi: Không thể đặt lịch khám vào thời điểm trong quá khứ!';
    END IF;
END //

DELIMITER ;
