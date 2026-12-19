package view;

import javafx.scene.control.Label;
import javafx.scene.control.Tab;
import javafx.scene.control.TabPane;
import javafx.scene.layout.BorderPane;

/**
 * Main window: one tab per module (R8).
 *
 * HOW TO ADD YOUR TAB: create view/YourModuleTab.java that builds a Tab
 * (form + TableView + Delete button), then add ONE line in buildTabs().
 *
 * @author Abror Dodobaev
 */
public class MainWindow {

    private final BorderPane root = new BorderPane();
    private final TabPane tabPane = new TabPane();

    public MainWindow() {
        tabPane.setTabClosingPolicy(TabPane.TabClosingPolicy.UNAVAILABLE);
        buildTabs();
        root.setCenter(tabPane);
    }

    private void buildTabs() {
        // e.g. tabPane.getTabs().add(new PlayerTab().getTab());
        tabPane.getTabs().add(new Tab("Welcome",
                new Label("Football Tournament Manager: module tabs coming soon.")));
    }

    public BorderPane getRoot() {
        return root;
    }
}
