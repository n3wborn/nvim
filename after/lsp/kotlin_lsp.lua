-- https://github.com/Kotlin/kotlin-lsp
-- Standalone archive extracted to ~/.local/share/kotlin-lsp/current, bin/intellij-server linked into ~/.local/bin

---@type vim.lsp.Config
return {
    -- The server deletes the init scripts it is given after the Gradle import: pass a fresh copy.
    cmd = {
        'sh',
        '-c',
        'f=$(mktemp --suffix=.init.gradle) && cp "$1" "$f"'
            .. ' && IJ_JAVA_OPTIONS="-Dcom.jetbrains.ls.imports.gradle.init.scripts=$f" exec intellij-server --stdio',
        'kotlin_lsp',
        vim.fn.stdpath('config') .. '/after/lsp/kotlin_lsp.init.gradle',
    },
    filetypes = { 'kotlin' },
    root_markers = {
        'settings.gradle',
        'settings.gradle.kts',
        'pom.xml',
        'build.gradle',
        'build.gradle.kts',
        'workspace.json',
    },
}
