package true_test

import (
	"bytes"
	"strings"
	"testing"

	"github.com/kevinchar93/go-coreutils/internal/true"
	"github.com/stretchr/testify/assert"
)

func TestTrueMain(t *testing.T) {
	t.Run("main returns dummy status code & plays back dummy stdin input + outputs expected stdout/err output", func(t *testing.T) {

		args := []string{}
		stdin := strings.NewReader("test-input")
		var stdout, stderr bytes.Buffer

		exitCode := true.Main(args, stdin, &stdout, &stderr)
		expectedExitCode := 1
		expectedStdout := "true - test-input > test-stdout"
		expectedStderr := "true - test-input > test-stderr"

		assert.Equal(t, expectedExitCode, exitCode)
		assert.Equal(t, expectedStdout, stdout.String())
		assert.Equal(t, expectedStderr, stderr.String())
	})
}
