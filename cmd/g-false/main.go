package main

import (
	"os"

	"github.com/kevinchar93/go-coreutils/internal/false"
)

func main() {
	os.Exit(false.Main(os.Args[1:], os.Stdin, os.Stdout, os.Stderr))
}
