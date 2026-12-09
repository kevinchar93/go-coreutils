package false

import (
	"bytes"
	"fmt"
	"io"
)

func Main(args []string, stdin io.Reader, stdout, stderr io.Writer) int {
	var in bytes.Buffer
	in.ReadFrom(stdin)

	fmt.Fprintf(stdout, "false - %v > test-stdout", in.String())
	fmt.Fprintf(stderr, "false - %v > test-stderr", in.String())

	return 1
}
