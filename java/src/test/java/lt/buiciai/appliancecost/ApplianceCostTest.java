package lt.buiciai.appliancecost;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertThrows;

import lt.buiciai.appliancecost.ApplianceCost.Summary;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.function.Executable;

class ApplianceCostTest {
    private static void refused(Executable call) {
        assertThrows(IllegalArgumentException.class, call);
    }

    @Test
    void energy() {
        assertEquals(3, ApplianceCost.energyKwh(2000, 1.5), 1e-9);
        assertEquals(8, ApplianceCost.energyKwh(1000, 10, 40, 2), 1e-9);
        refused(() -> ApplianceCost.energyKwh(-1, 1));
        refused(() -> ApplianceCost.energyKwh(1, 25));
        refused(() -> ApplianceCost.energyKwh(1, 1, 101, 1));
        refused(() -> ApplianceCost.energyKwh(Double.NaN, 1));
    }

    @Test
    void periods() {
        Summary s = ApplianceCost.summary(3, 0.25);
        assertEquals(0.75, s.day().cost(), 1e-9);
        assertEquals(21, s.week().kwh(), 1e-9);
        assertEquals(91.25, s.month().kwh(), 1e-9);
        assertEquals(1095, s.year().kwh(), 1e-9);
        assertEquals(273.75, s.year().cost(), 1e-9);
        assertEquals(182.5, ApplianceCost.summary(1, 1, 3.5).year().kwh(), 1e-9);
        refused(() -> ApplianceCost.summary(1, -1));
        refused(() -> ApplianceCost.summary(1, 1, 8));
        refused(() -> ApplianceCost.summary(1, 1, Double.NaN));
    }

    @Test
    void payback() {
        assertEquals(3, ApplianceCost.paybackYears(90, 30).getAsDouble(), 1e-9);
        assertFalse(ApplianceCost.paybackYears(90, 0).isPresent());
        refused(() -> ApplianceCost.paybackYears(-1, 1));
        refused(() -> ApplianceCost.paybackYears(1, Double.NaN));
    }
}
