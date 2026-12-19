package model;

import java.util.ArrayList;
import java.util.List;

/**
 * Singleton that keeps every list in the application (R5, R10).
 *
 * HOW TO ADD YOUR MODULE (each member, in a PR):
 *   1. Add a typed list:   private final List<Player> players = new ArrayList<>();
 *   2. Add add/remove/get methods that call notifyListeners() after a change.
 *   3. Add your load/save lines in loadAll() / saveAll().
 * Never use raw types (List instead of List<Player>).
 *
 * @author Abror Dodobaev
 */
public final class DataStore {

    private static DataStore instance;

    private final List<DataListener> listeners = new ArrayList<>();

    // ---- module lists go here ----

    private DataStore() { }                     // nobody else can create one

    public static DataStore getInstance() {
        if (instance == null) {
            instance = new DataStore();
        }
        return instance;
    }

    // ---- Observer ----

    public void addListener(DataListener listener) {
        listeners.add(listener);
    }

    public void removeListener(DataListener listener) {
        listeners.remove(listener);
    }

    /** Call after every add/remove/update so all views refresh. */
    public void notifyListeners() {
        for (DataListener l : listeners) {
            l.onDataChanged();
        }
    }

    // ---- File I/O (R7) ----

    /** Loads every module's CSV file. A missing file just means an empty list. */
    public void loadAll() {
        // e.g. players.addAll(PlayerCsv.parse(CsvFiles.readLines("players.csv")));
        notifyListeners();
    }

    /** Saves every module's list to its CSV file. */
    public void saveAll() {
        // e.g. CsvFiles.writeLines("players.csv", PlayerCsv.format(players));
    }
}
