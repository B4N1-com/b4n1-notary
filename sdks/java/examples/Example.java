import com.b4n1.notary.NotaryClient;

import java.nio.file.Files;
import java.nio.file.Path;

/** b4n1-notary: seal one directory and read the Merkle root. Offline. */
public final class Example {
    public static void main(String[] args) throws Exception {
        Path root = Files.createTempDirectory("b4n1notary-java-");
        Files.writeString(root.resolve("document.txt"), "b4n1-notary example\n");

        NotaryClient.Result result = new NotaryClient().stamp(root.toString(), null);
        if (!result.ok()) {
            throw new IllegalStateException("stamp failed (exit " + result.exitCode + "): " + result.stderr);
        }
        if (!result.stdout.contains("Merkle root:")) {
            throw new IllegalStateException("no Merkle root in the answer: " + result.stdout);
        }

        System.out.println("b4n1-notary " + NotaryClient.SDK_VERSION + " stamp OK");
    }
}
