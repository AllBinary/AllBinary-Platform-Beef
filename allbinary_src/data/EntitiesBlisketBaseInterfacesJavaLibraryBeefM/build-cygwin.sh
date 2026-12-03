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
# Tier 3, the Java class path order (AngelScript precedent): maven-dependency-plugin unpacks every dependency over the
# earlier ones, so a same path file of a later dependency (TempBase TsUtil.bf) replaced the one of an earlier dependency
# (J2MEOnly TsUtil.bf), unlike Java where the first class path entry wins. The pom writes the class path
# (dependency:build-classpath, target/beef-classpath.txt); every dependency file that more than one entry has is taken
# from the first entry that has it.
classpath_file="$(dirname "$object_dir")/beef-classpath.txt"
if [ -f "$classpath_file" ] && [ -d "$dependency_dir/src" ]; then
    tr ';' '\n' < "$classpath_file" | tr -d '\r' | grep -v '^$' | while IFS= read -r entry; do
        entry_u="$(cygpath -u "$entry")"
        if [ -f "$entry_u" ]; then
            unzip -Z1 "$entry_u" 2>/dev/null | tr -d '\r' | grep -E '^META-INF/beef/src/.*\.bf$' | sed "s#^#$entry_u\t#"
        elif [ -d "$entry_u/META-INF/beef/src" ]; then
            (cd "$entry_u" && find META-INF/beef/src -type f -name '*.bf') | sed "s#^#$entry_u\t#"
        fi
    done > "$object_dir/classpath_files.txt"
    awk -F'\t' '{ count[$2]++; if (!($2 in first)) { first[$2] = $1 } } END { for (path in count) { if (count[path] > 1) { print first[path] "\t" path } } }' "$object_dir/classpath_files.txt" | sort > "$object_dir/classpath_first.txt"
    jar_dir="$object_dir/jar"
    cut -f1 "$object_dir/classpath_first.txt" | sort -u | while IFS= read -r entry_u; do
        if [ -f "$entry_u" ]; then
            rm -rf "$jar_dir"
            mkdir -p "$jar_dir"
            unzip -o -qq "$entry_u" -d "$jar_dir" > /dev/null 2>&1
            source_root="$jar_dir"
        else
            source_root="$entry_u"
        fi
        grep -F "$entry_u	" "$object_dir/classpath_first.txt" | cut -f2 | while IFS= read -r path; do
            [ -f "$source_root/$path" ] && cp "$source_root/$path" "$workspace/src/dependencies/${path#META-INF/beef/src/}"
        done
    done
    rm -rf "$jar_dir"
    echo "Beef dependency files in more than one class path entry (first one taken): $(grep -c . "$object_dir/classpath_first.txt")"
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
# Tier 3: BeefBuild displays at most 100 errors ("Errors: N. Only the first 100 are displayed."), so when it hides some,
# an error of this project's files can be among the hidden ones: that is not checked, so it fails like an own error
# (the 100 counts warnings too: hidden is more errors in "Errors: N." than ERROR lines shown)
error_total="$(echo "$output" | grep -o -E '^Errors: [0-9]+' | grep -o -E '[0-9]+' | head -1)"
error_shown="$(echo "$output" | grep -c -E '^ERROR: ')"
hidden=0
[ -n "$error_total" ] && [ "$error_total" -gt "$error_shown" ] && hidden=1
if [ "$own_errors" = "0" ] && [ -n "$errors" ] && [ "$hidden" != "0" ]; then
    echo "$output" | grep -E '^Errors: '
    echo "Beef errors only in dependency files are shown ($dependency_errors) but BeefBuild hid the rest: own errors are not ruled out"
    own_errors="hidden"
elif [ "$own_errors" = "0" ] && [ -n "$errors" ]; then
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
