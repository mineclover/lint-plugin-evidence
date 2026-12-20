// This go.mod is for LOCAL Go tooling only (gopls, `go test ./native`).
//
// ttsc does NOT use it: at build time ttsc copies the ./native package into
// @ttsc/lint's own Go module as a sub-package (contrib/evidence) and supplies
// every dependency from a generated go.work that overlays the installed ttsc
// package and its shim modules. A contributor therefore ships Go SOURCE, never
// a module — ttsc rejects a go.mod that sits inside the `source` directory
// itself, which is why this file lives one level above ./native and is
// excluded from what ttsc copies.
//
// The replace directives resolve through ./node_modules, so `pnpm install`
// is the only prerequisite and the pnpm catalog stays the single source of
// truth for which ttsc version the Go tests compile against.
module github.com/samchon/lint-plugin-evidence/packages/evidence

go 1.27

require (
	github.com/microsoft/typescript-go/shim/ast v0.0.0
	github.com/microsoft/typescript-go/shim/core v0.0.0
	github.com/microsoft/typescript-go/shim/parser v0.0.0
	github.com/microsoft/typescript-go/shim/tspath v0.0.0
	github.com/samchon/ttsc/packages/lint v0.0.0
)

require (
	github.com/Microsoft/go-winio v0.6.4 // indirect
	github.com/klauspost/compress v1.20.5 // indirect
	github.com/klauspost/cpuid/v2 v2.2.10 // indirect
	github.com/microsoft/TypeScript/tsc v0.0.0-20261217180605-715a8bf8d11b // indirect
	github.com/microsoft/TypeScript/tsc/shim/ast v0.0.0 // indirect
	github.com/microsoft/TypeScript/tsc/shim/checker v0.0.0 // indirect
	github.com/microsoft/TypeScript/tsc/shim/core v0.0.0 // indirect
	github.com/microsoft/TypeScript/tsc/shim/parser v0.0.0 // indirect
	github.com/microsoft/TypeScript/tsc/shim/printer v0.0.0 // indirect
	github.com/microsoft/TypeScript/tsc/shim/tspath v0.0.0 // indirect
	github.com/microsoft/typescript-go/shim/checker v0.0.0 // indirect
	github.com/zeebo/xxh3 v1.1.0 // indirect
	golang.org/x/sync v0.25.0 // indirect
	golang.org/x/sys v0.50.0 // indirect
	golang.org/x/text v0.44.0 // indirect
)

replace (
	github.com/microsoft/TypeScript/tsc/shim/ast => ./node_modules/ttsc/bridge/ast
	github.com/microsoft/TypeScript/tsc/shim/astnav => ./node_modules/ttsc/bridge/astnav
	github.com/microsoft/TypeScript/tsc/shim/bundled => ./node_modules/ttsc/bridge/bundled
	github.com/microsoft/TypeScript/tsc/shim/checker => ./node_modules/ttsc/bridge/checker
	github.com/microsoft/TypeScript/tsc/shim/compiler => ./node_modules/ttsc/bridge/compiler
	github.com/microsoft/TypeScript/tsc/shim/core => ./node_modules/ttsc/bridge/core
	github.com/microsoft/TypeScript/tsc/shim/diagnosticwriter => ./node_modules/ttsc/bridge/diagnosticwriter
	github.com/microsoft/TypeScript/tsc/shim/lsp => ./node_modules/ttsc/bridge/lsp
	github.com/microsoft/TypeScript/tsc/shim/parser => ./node_modules/ttsc/bridge/parser
	github.com/microsoft/TypeScript/tsc/shim/printer => ./node_modules/ttsc/bridge/printer
	github.com/microsoft/TypeScript/tsc/shim/scanner => ./node_modules/ttsc/bridge/scanner
	github.com/microsoft/TypeScript/tsc/shim/stringutil => ./node_modules/ttsc/bridge/stringutil
	github.com/microsoft/TypeScript/tsc/shim/transformers => ./node_modules/ttsc/bridge/transformers
	github.com/microsoft/TypeScript/tsc/shim/tsoptions => ./node_modules/ttsc/bridge/tsoptions
	github.com/microsoft/TypeScript/tsc/shim/tspath => ./node_modules/ttsc/bridge/tspath
	github.com/microsoft/TypeScript/tsc/shim/vfs => ./node_modules/ttsc/bridge/vfs
	github.com/microsoft/TypeScript/tsc/shim/vfs/cachedvfs => ./node_modules/ttsc/bridge/vfs/cachedvfs
	github.com/microsoft/TypeScript/tsc/shim/vfs/osvfs => ./node_modules/ttsc/bridge/vfs/osvfs
	github.com/microsoft/typescript-go/shim/ast => ./node_modules/ttsc/shim/ast
	github.com/microsoft/typescript-go/shim/bundled => ./node_modules/ttsc/shim/bundled
	github.com/microsoft/typescript-go/shim/checker => ./node_modules/ttsc/shim/checker
	github.com/microsoft/typescript-go/shim/compiler => ./node_modules/ttsc/shim/compiler
	github.com/microsoft/typescript-go/shim/core => ./node_modules/ttsc/shim/core
	github.com/microsoft/typescript-go/shim/diagnosticwriter => ./node_modules/ttsc/shim/diagnosticwriter
	github.com/microsoft/typescript-go/shim/parser => ./node_modules/ttsc/shim/parser
	github.com/microsoft/typescript-go/shim/scanner => ./node_modules/ttsc/shim/scanner
	github.com/microsoft/typescript-go/shim/tsoptions => ./node_modules/ttsc/shim/tsoptions
	github.com/microsoft/typescript-go/shim/tspath => ./node_modules/ttsc/shim/tspath
	github.com/microsoft/typescript-go/shim/vfs => ./node_modules/ttsc/shim/vfs
	github.com/microsoft/typescript-go/shim/vfs/cachedvfs => ./node_modules/ttsc/shim/vfs/cachedvfs
	github.com/microsoft/typescript-go/shim/vfs/osvfs => ./node_modules/ttsc/shim/vfs/osvfs
	github.com/samchon/ttsc/packages/lint => ./node_modules/@ttsc/lint
	github.com/samchon/ttsc/packages/ttsc => ./node_modules/ttsc
)
