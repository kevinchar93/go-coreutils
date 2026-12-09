package main

import (
	"os"

	"github.com/kevinchar93/go-coreutils/internal/true"
)

func main() {
	os.Exit(true.Main(os.Args[1:], os.Stdin, os.Stdout, os.Stderr))
}
