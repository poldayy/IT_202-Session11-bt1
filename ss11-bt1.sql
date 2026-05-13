CREATE DATABASE ss11_bt1;
USE ss11_bt1;

DELIMITER //

CREATE PROCEDURE CancelAppointment(IN p_appointment_id INT)
BEGIN
    -- Cập nhật trạng thái lịch khám thành "Đã hủy"
    UPDATE Appointments
    SET status = 'Cancelled'
    WHERE appointment_id = p_appointment_id;
END //

DELIMITER ;

CALL CancelAppointment();

-- đề yêu cầu chỉ hủy những đơn hàng ở trạng thái Pending chứ không phải toàn bộ 
-- đoạn code trên thiếu điều kiện cho status ở trạng thái Pending rồi dẫn đến lỗi 

-- Xóa 
DROP PROCEDURE CancelAppointment;

-- Viết lại mã mới 
DELIMITER //

CREATE PROCEDURE CancelAppointment(IN p_appointment_id INT)
BEGIN
    -- Cập nhật trạng thái lịch khám thành "Đã hủy"
    UPDATE Appointments
    SET status = 'Cancelled'
    WHERE appointment_id = p_appointment_id
    AND status = 'Pending'	;
END //

DELIMITER ;