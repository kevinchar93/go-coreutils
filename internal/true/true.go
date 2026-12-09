package true

import (
	"bytes"
	"fmt"
	"io"
)

func Main(args []string, stdin io.Reader, stdout, stderr io.Writer) int {
	var in bytes.Buffer
	in.ReadFrom(stdin)

	fmt.Fprintf(stdout, "true - %v > test-stdout", in.String())
	fmt.Fprintf(stderr, "true - %v > test-stderr", in.String())

	return 1
}
