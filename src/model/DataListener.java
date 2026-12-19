package model;

/**
 * Observer (R10). Views implement this; the DataStore calls it whenever data
 * changes so tables can refresh. No javafx imports allowed here (R9).
 *
 * @author Abror Dodobaev
 */
public interface DataListener {
    void onDataChanged();
}
