# SPDX-FileCopyrightText: Copyright (c) 2026 Aliaksei Bialiauski
# SPDX-License-Identifier: MIT

# Compile all the `*.typ` documents to PDFs.
typst:
    mkdir -p target
    find keynotes -name '*.typ' -exec sh -c 'for f do typst compile "$f" "target/$(basename "$f" .typ).pdf" && echo "Compiled: $f 👍"; done' sh {} +
