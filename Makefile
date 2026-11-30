.POSIX:

CRYSTAL = crystal
CRFLAGS = --release
LLVM_CONFIG = llvm-config
LLVM_INCLUDE = `$(LLVM_CONFIG) --includedir`
CLANG_RESOURCE_DIR = `\`$(LLVM_CONFIG) --bindir\`/clang -print-resource-dir`
C2CR = CFLAGS="-resource-dir $(CLANG_RESOURCE_DIR)" bin/c2cr -I$(LLVM_INCLUDE) --remove-enum-prefix

all: bin/c2cr

bin/c2cr: samples/c2cr.cr samples/c2cr/*.cr src/*.cr src/clang-c/*
	@mkdir -p bin
	$(CRYSTAL) build $(CRFLAGS) samples/c2cr.cr -o bin/c2cr

libclang: .PHONY
	@mkdir -p src/clang-c/
	$(C2CR) clang-c/BuildSystem.h > src/clang-c/BuildSystem.cr
	# $(C2CR) clang-c/CXCompilationDatabase.h > src/clang-c/CXCompilationDatabase.cr
	$(C2CR) clang-c/CXDiagnostic.h > src/clang-c/CXDiagnostic.cr
	$(C2CR) clang-c/CXErrorCode.h > src/clang-c/CXErrorCode.cr
	$(C2CR) clang-c/CXFile.h > src/clang-c/CXFile.cr
	$(C2CR) clang-c/CXSourceLocation.h > src/clang-c/CXSourceLocation.cr
	$(C2CR) clang-c/CXString.h > src/clang-c/CXString.cr
	$(C2CR) clang-c/Documentation.h > src/clang-c/Documentation.cr
	# $(C2CR) clang-c/ExternC.h > src/clang-c/ExternC.cr
	$(C2CR) clang-c/FatalErrorHandler.h > src/clang-c/FatalErrorHandler.cr
	$(C2CR) clang-c/Index.h > src/clang-c/Index.cr
	# $(C2CR) clang-c/Platform.h > src/clang-c/Platform.cr
	$(C2CR) clang-c/Rewrite.h > src/clang-c/Rewrite.cr

.PHONY:
