# asdf environment variables.
# asdf reads these from the environment, not from asdf/asdfrc. That file is
# key-value config and holds a different kind of setting.
#
# Keep this file to plain exports. The chezmoi install script sources it with
# bash, so zsh-only syntax such as setopt would break that script.

# asdf
export ASDF_CONFIG_FILE=${XDG_CONFIG_HOME}/asdf/asdfrc
export ASDF_DATA_DIR=${XDG_DATA_HOME}/asdf

# asdf-nodejs: default npm packages
export ASDF_NPM_DEFAULT_PACKAGES_FILE=${XDG_CONFIG_HOME}/asdf/default-npm-packages

# asdf-python: default pip packages
export ASDF_PYTHON_DEFAULT_PACKAGES_FILE=${XDG_CONFIG_HOME}/asdf/default-python-packages

# asdf-ruby: default gem packages
export ASDF_GEM_DEFAULT_PACKAGES_FILE=${XDG_CONFIG_HOME}/asdf/default-gems

# asdf-rust: default cargo crates
# asdf-rust appends /.default-cargo-crates to this value, so it names the
# directory, not the file.
export ASDF_CRATE_DEFAULT_PACKAGES_FILE=${XDG_CONFIG_HOME}/asdf

# Where npm, pip and bundler keep their caches and config.
# `asdf install` runs these tools to install the default packages above, and it
# does not load the rest of the zsh config. They belong here so the install
# script and the interactive shell agree. Without them npm falls back to ~/.npm
# and pip to ~/Library/Caches/pip.
export NPM_CONFIG_USERCONFIG=${XDG_CONFIG_HOME}/npm/config
export NPM_CONFIG_CACHE=${XDG_CACHE_HOME}/npm
export PIP_CACHE_DIR=${XDG_CACHE_HOME}/pip
export BUNDLE_USER_CONFIG=${XDG_CONFIG_HOME}/bundle
export BUNDLE_USER_CACHE=${XDG_CACHE_HOME}/bundle
export BUNDLE_USER_PLUGIN=${XDG_DATA_HOME}/bundle

# Compiler
# asdf install postgres needs pkg-config and icu4c. curl is here too, so keep
# both in one assignment: a second `export` would drop the first one.
# `opt/icu4c` is the unversioned symlink, so a new major version needs no edit
# here. It only affects new builds: Homebrew now keeps icu4c@NN side by side,
# and an installed postgres stays linked to the versioned keg it was built
# against (check with `otool -L $(asdf where postgres)/bin/postgres`). Keep
# that keg installed on request, so `brew autoremove` leaves it alone, until
# postgres is rebuilt. Rebuilding means `asdf uninstall postgres`, which
# deletes its data directory too, so run pg_dumpall first.
#
# openssl is the other way round. Homebrew ships @3 and @4 side by side because
# their binary layouts differ, so a library built against @3 cannot load @4.
# The two asdf builds pick differently. python-build tries a fixed list that
# starts with openssl@3 and leaves out @4, so python links to @3. ruby-build
# takes the highest installed openssl@* within the range the Ruby version
# allows (4.0 allows up to 4.x), so ruby links to @4 when @4 is installed;
# curl and other formulae pull @4 in, though the Brewfile does not name it.
# Python is why the Brewfile names @3 and not the `openssl` alias: that alias
# moves to @4 one day, and python would then find no @3. Keep the number.
#
# Without Homebrew (Debian) these would point at /opt/icu4c and the like, so
# they are left unset there.
if [ -n "$HOMEBREW_PREFIX" ]; then
  export LDFLAGS="-L${HOMEBREW_PREFIX}/opt/icu4c/lib -L${HOMEBREW_PREFIX}/opt/curl/lib"
  export CPPFLAGS="-I${HOMEBREW_PREFIX}/opt/icu4c/include -I${HOMEBREW_PREFIX}/opt/curl/include"
  export PKG_CONFIG_PATH="${HOMEBREW_PREFIX}/opt/icu4c/lib/pkgconfig:${HOMEBREW_PREFIX}/opt/curl/lib/pkgconfig"
fi
