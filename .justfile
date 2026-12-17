#!/usr/bin/env -S just --justfile

set shell := ["fish", "-c"]
this := just_executable() + " -f " + quote(source_file())

_:
    @{{ this }} --list --unsorted
