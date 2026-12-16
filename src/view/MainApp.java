package view;

import model.DataStore;
import javafx.application.Application;
import javafx.scene.Scene;
import javafx.stage.Stage;

/**
 * JavaFX application: loads data at startup, saves it on close.
 *
 * @author Abror Dodobaev
 */
public class MainApp extends Application {

    @Override
    public void start(Stage stage) {
        DataStore.getInstance().loadAll();          // R7: load when the program starts

        MainWindow window = new MainWindow();
        stage.setTitle("Football Tournament Manager");
        stage.setScene(new Scene(window.getRoot(), 1000, 650));
        stage.setOnCloseRequest(e -> DataStore.getInstance().saveAll());
        stage.show();
    }

    public static void main(String[] args) {
        launch(args);
    }
}
