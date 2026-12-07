import com.b4n1.notary.NotaryClient;

/** Consumer probe for the real-install smoke: compiled against the built jar. */
public final class Smoke {
    public static void main(String[] args) {
        NotaryClient.Result r = new NotaryClient().license("status", null, false);
        if (!r.ok()) {
            throw new IllegalStateException(r.stderr);
        }
        System.out.println("ok");
    }
}
