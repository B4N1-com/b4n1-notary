package com.b4n1.notary;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

/**
 * b4n1-notary SDK — authorship integrity and sealing.
 *
 * <p>Thin Java wrapper around the b4n1-notary binary. The engine is fetched
 * from the versioned GitHub release, verified by SHA-256 and cached.
 * Override it with {@code B4N1_NOTARY_BIN} (legacy alias
 * {@code B4N1NOTARY_BIN_PATH}).
 */
public final class NotaryClient {

    public static final String SDK_VERSION = "0.2.6";

    /** Outcome of one notary command. */
    public static final class Result {
        public final int exitCode;
        public final String stdout;
        public final String stderr;

        Result(int exitCode, String stdout, String stderr) {
            this.exitCode = exitCode;
            this.stdout = stdout;
            this.stderr = stderr;
        }

        public boolean ok() {
            return exitCode == 0;
        }
    }

    private final String binary;

    public NotaryClient() {
        this(resolveBinary());
    }

    public NotaryClient(String binaryPath) {
        if (binaryPath == null) {
            throw new IllegalStateException(
                    "b4n1-notary binary not found. Set B4N1_NOTARY_BIN or allow the release resolver to fetch the engine.");
        }
        this.binary = binaryPath;
    }

    /**
     * Ruta del motor: resolveBinary sale de B4N1_&lt;CRATE&gt;_BIN (o su alias de
     * ruta) o del asset del release, verificado y cacheado. Sin bin/
     * empotrado ni adivinar por PATH.
     */
    public static String resolveBinary() {
        return Resolver.resolve();
    }

    /**
     * Legacy helper for older jars that embedded the engine under
     * {@code /native/}; current artifacts resolve the release asset instead.
     */
    private static File extractBundled(String name) {
        try (InputStream in = NotaryClient.class.getResourceAsStream("/native/" + name)) {
            if (in == null) {
                return null;
            }
            Path dir = Files.createTempDirectory("b4n1-notary-");
            Path out = dir.resolve(name);
            Files.copy(in, out, StandardCopyOption.REPLACE_EXISTING);
            File file = out.toFile();
            file.setExecutable(true, true);
            file.deleteOnExit();
            dir.toFile().deleteOnExit();
            return file;
        } catch (IOException | RuntimeException e) {
            return null;
        }
    }

    private Result run(List<String> args) {
        List<String> command = new ArrayList<>();
        command.add(binary);
        command.addAll(args);
        try {
            Process process = new ProcessBuilder(command).start();
            String stdout = readAll(process.getInputStream());
            String stderr = readAll(process.getErrorStream());
            int code = process.waitFor();
            return new Result(code, stdout, stderr);
        } catch (Exception e) {
            return new Result(-1, "", e.getMessage());
        }
    }

    private static String readAll(InputStream in) throws Exception {
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        byte[] buffer = new byte[8192];
        int read;
        while ((read = in.read(buffer)) != -1) {
            out.write(buffer, 0, read);
        }
        return out.toString(StandardCharsets.UTF_8);
    }

    public Result stamp(String path, String identity) {
        List<String> args = new ArrayList<>(List.of("stamp", "--path", path));
        if (identity != null) {
            args.add("--identity");
            args.add(identity);
        }
        return run(args);
    }

    public Result verify(String path, String proof) {
        return run(List.of("verify", "--path", path, "--proof", proof));
    }

    public Result verifyOts(String path, String proof, boolean checkCalendar, String header) {
        List<String> args = new ArrayList<>(List.of("verify-ots", "--path", path, "--proof", proof));
        if (checkCalendar) {
            args.add("--check-calendar");
        }
        if (header != null) {
            args.add("--header");
            args.add(header);
        }
        return run(args);
    }

    public Result history(String path) {
        return run(List.of("history", "--path", path));
    }

    public Result license(String action, String key, boolean json) {
        List<String> args = new ArrayList<>();
        args.add("license");
        if (action != null) {
            args.add(action);
        }
        if (key != null) {
            args.add(key);
        }
        if (json) {
            args.add("--json");
        }
        return run(args);
    }
}
