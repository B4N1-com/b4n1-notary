// b4n1-notary: seal one directory and read the Merkle root. Offline.
//
// Run from the module root: `go run ./examples`.
package main

import (
	"fmt"
	"os"
	"path/filepath"
	"strings"

	b4n1notary "github.com/B4N1-com/b4n1-notary/sdks/go"
)

func main() {
	root, err := os.MkdirTemp("", "b4n1notary-go-")
	if err != nil {
		fail(err)
	}
	defer os.RemoveAll(root)

	if err := os.WriteFile(filepath.Join(root, "document.txt"), []byte("b4n1-notary example\n"), 0o644); err != nil {
		fail(err)
	}

	result := b4n1notary.NewClient().Stamp(root, "")
	if !result.OK() {
		fail(fmt.Errorf("stamp failed (exit %d): %s", result.ExitCode, result.Stderr))
	}
	if !strings.Contains(result.Stdout, "Merkle root:") {
		fail(fmt.Errorf("no Merkle root in the answer: %s", result.Stdout))
	}

	fmt.Println("b4n1-notary", b4n1notary.SDKVersion, "stamp OK")
}

func fail(err error) {
	fmt.Fprintln(os.Stderr, "example failed:", err)
	os.Exit(1)
}
