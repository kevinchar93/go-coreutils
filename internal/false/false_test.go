package false_test

import (
	"bytes"
	"strings"
	"testing"

	"github.com/kevinchar93/go-coreutils/internal/false"
	"github.com/stretchr/testify/assert"
)

func TestFalseMain(t *testing.T) {
	t.Run("main returns dummy status code & plays back dummy stdin input + outputs expected stdout/err output", func(t *testing.T) {

		args := []string{}
		stdin := strings.NewReader("test-input")
		var stdout, stderr bytes.Buffer

		exitCode := false.Main(args, stdin, &stdout, &stderr)
		expectedExitCode := 1
		expectedStdout := "false - test-input > test-stdout"
		expectedStderr := "false - test-input > test-stderr"

		assert.Equal(t, expectedExitCode, exitCode)
		assert.Equal(t, expectedStdout, stdout.String())
		assert.Equal(t, expectedStderr, stderr.String())
	})
}
