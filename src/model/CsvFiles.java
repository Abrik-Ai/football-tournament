package model;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.List;

/**
 * Shared helper for reading and writing the CSV files in the data/ folder (R7).
 * Every module uses this so the program never crashes on a missing file.
 *
 * @author Abror Dodobaev
 */
public final class CsvFiles {

    public static final String DATA_DIR = "data";
    public static final String SEPARATOR = ",";

    private CsvFiles() { }

    /** Returns the lines of data/fileName, or an empty list if the file is missing or unreadable. */
    public static List<String> readLines(String fileName) {
        Path path = Paths.get(DATA_DIR, fileName);
        if (!Files.exists(path)) {
            return new ArrayList<>();
        }
        try {
            List<String> lines = new ArrayList<>();
            for (String line : Files.readAllLines(path, StandardCharsets.UTF_8)) {
                if (!line.isBlank()) {
                    lines.add(line);
                }
            }
            return lines;
        } catch (IOException e) {
            System.err.println("Could not read " + path + ": " + e.getMessage());
            return new ArrayList<>();
        }
    }

    /** Writes the lines to data/fileName, creating the data/ folder if needed. */
    public static void writeLines(String fileName, List<String> lines) {
        Path path = Paths.get(DATA_DIR, fileName);
        try {
            Files.createDirectories(path.getParent());
            Files.write(path, lines, StandardCharsets.UTF_8);
        } catch (IOException e) {
            System.err.println("Could not write " + path + ": " + e.getMessage());
        }
    }

    /** Splits one CSV line into fields. Keep fields free of commas (validate in setters). */
    public static String[] split(String line) {
        return line.split(SEPARATOR, -1);
    }

    /** Joins fields into one CSV line. */
    public static String join(Object... fields) {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < fields.length; i++) {
            if (i > 0) {
                sb.append(SEPARATOR);
            }
            sb.append(fields[i]);
        }
        return sb.toString();
    }
}
