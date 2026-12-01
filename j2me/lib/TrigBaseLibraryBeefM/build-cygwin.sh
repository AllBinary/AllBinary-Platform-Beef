#!/usr/bin/env bash

# Checks the Beef files the Beef converter generated with BeefBuild (Beef 0.43): the hand written runtime, the Beef
# sources of the dependencies (META-INF/beef/src of their jars) and this project are copied to one short temporary
# workspace with one Beef library project (TargetType BeefLib: compiled, not linked, so no program is written), and
# BeefBuild type checks and compiles it. Every converted file is namespace AllBinary, so the files can use each other in
# any order. A dependency file that this project also has (the same package path) is this project's.
# Only an error in this project's files or the runtime (or an error BeefBuild gives without a file) fails the build; a
# dependency file can miss a class of an optional dependency of its own (not transitive in Maven, like Java).
# This project's sources are written to <output>/src.
# Arguments: source_dir output_dir object_dir dependency_dir runtime_dir compiler "flags" artifactId fail_on_error

set -uo pipefail

export PATH="/usr/local/bin:/usr/bin:/bin:$PATH"

source_dir="$(cygpath -u "$1")"
output_dir="$(cygpath -u "$2")"
object_dir="$(cygpath -u "$3")"
dependency_dir="$(cygpath -u "$4")"
runtime_dir="$(cygpath -u "$5")"
compiler="$(cygpath -u "$6")"
read -r -a compiler_flags <<< "$7"
artifact="$8"
fail_on_error="${9:-true}"

if [ ! -d "$source_dir" ]; then
    echo "No Beef sources: $source_dir"
    exit 0
fi

rm -rf "$output_dir" "$object_dir"
mkdir -p "$output_dir/src" "$object_dir"
cp -R "$source_dir/." "$output_dir/src/"

own_count="$(find "$source_dir" -type f -name '*.bf' | wc -l)"
echo "Beef files: $own_count"
if [ "$own_count" = "0" ]; then
    echo "Beef checked: $artifact"
    exit 0
fi

# A deep project folder plus a deep package can pass the Windows 260 character path limit, so the check runs in a short
# temporary workspace: src/runtime, src/dependencies and src/project
workspace="$(mktemp -d /tmp/beefcheckXXXXXX)"
trap 'rm -rf "$workspace"' EXIT
mkdir -p "$workspace/src/runtime" "$workspace/src/dependencies" "$workspace/src/project"
cp -R "$runtime_dir/." "$workspace/src/runtime/"
if [ -d "$dependency_dir/src" ]; then
    cp -R "$dependency_dir/src/." "$workspace/src/dependencies/"
fi
cp -R "$source_dir/." "$workspace/src/project/"
# Only the Beef files
find "$workspace/src" -type f ! -name '*.bf' -delete
# A dependency file that this project also has (the same package path) is this project's
(cd "$workspace/src/project" && find . -type f -name '*.bf') | while IFS= read -r file; do
    rm -f "$workspace/src/dependencies/$file"
done

cat > "$workspace/BeefSpace.toml" << 'EOF'
FileVersion = 1
Projects = {jcheck = {Path = "."}}

[Workspace]
StartupProject = "jcheck"
EOF
cat > "$workspace/BeefProj.toml" << 'EOF'
FileVersion = 1

[Project]
Name = "jcheck"
TargetType = "BeefLib"
EOF

"$compiler" -workspace="$(cygpath -w "$workspace")" "${compiler_flags[@]}" > "$object_dir/beefbuild.raw" 2>&1 < /dev/null
status=$?
tr -d '\r' < "$object_dir/beefbuild.raw" > "$object_dir/beefbuild.log"
rm -f "$object_dir/beefbuild.raw"
output="$(cat "$object_dir/beefbuild.log")"

# The error lines: ERROR: message at line L:C in <file>, or an error without a file
errors="$(echo "$output" | grep -E '^ERROR: ' | tr '\\' '/')"
own_errors="$(echo "$errors" | grep -E '/src/(project|runtime)/|^ERROR: [^/]*$' | grep -v -E '/src/dependencies/' | grep -c . )"
dependency_errors="$(echo "$errors" | grep -c -E '/src/dependencies/' )"
# BeefBuild prints "Errors: 0. Warnings: N." only when there are warnings: success is exit 0, the compilation time line
# (it really compiled) and no error line
compiled="$(echo "$output" | grep -c -E "^Beef compilation time" )"
[ -n "$errors" ] && compiled=0
if [ "$status" = "0" ] && [ "$compiled" != "0" ]; then
    echo "Beef checked: $artifact"
    exit 0
fi
if [ "$own_errors" = "0" ] && [ -n "$errors" ]; then
    echo "$errors" | head -20
    echo "Beef errors only in dependency files ($dependency_errors): not this project's"
    echo "Beef checked: $artifact"
    exit 0
fi
echo "$output" | grep -E '^ERROR' | tr '\\' '/' | grep -v -E '/src/dependencies/' | sed "s#$(cygpath -m "$workspace")/##I" | head -${BEEF_ERROR_LINES:-80}
echo "Beef own errors: $own_errors dependency errors: $dependency_errors (BeefBuild exit $status)"
echo "Beef build failed: $artifact" >&2
if [ "$fail_on_error" = "true" ]; then
    exit 1
fi
exit 0
