package hospital.model;

import java.math.BigDecimal;

public record Doctor(int id, String fullName, String title, String specialization, String department, String roomNumber, BigDecimal consultationFee) {
    public Doctor(int id, String fullName, String title, String specialization, String department, String roomNumber) {
        this(id, fullName, title, specialization, department, roomNumber, BigDecimal.ZERO);
    }
}
