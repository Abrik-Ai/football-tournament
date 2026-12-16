package view;

import javafx.scene.control.Alert;

/**
 * Shared helper so every tab shows errors the same way (R6).
 * Usage in a tab:  catch (InvalidPlayerException ex) { Alerts.error(ex.getMessage()); }
 *
 * @author Abror Dodobaev
 */
public final class Alerts {

    private Alerts() { }

    public static void error(String message) {
        Alert alert = new Alert(Alert.AlertType.ERROR);
        alert.setTitle("Invalid input");
        alert.setHeaderText(null);
        alert.setContentText(message);
        alert.showAndWait();
    }

    public static void info(String message) {
        Alert alert = new Alert(Alert.AlertType.INFORMATION);
        alert.setHeaderText(null);
        alert.setContentText(message);
        alert.showAndWait();
    }
}
