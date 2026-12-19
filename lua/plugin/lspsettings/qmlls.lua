local function qt_paths()
  -- Use the same Qt kit as CXX-Qt when the project selects one with QMAKE.
  local qmake = vim.env.QMAKE or (vim.fn.executable("qmake6") == 1 and "qmake6" or "qmake")
  local paths = {}
  if vim.fn.executable(qmake) == 1 then
    local result = vim.system({ qmake, "-query", "QT_HOST_BINS", "QT_INSTALL_QML" }, { text = true }):wait(3000)
    if result.code == 0 then
      for key, path in result.stdout:gmatch("([%u_]+):([^\r\n]+)") do
        paths[key] = path
      end
    end
  end
  return paths
end

-- With explicit import paths, qmlls no longer treats build directories as import
-- paths. CXX-Qt exports its qmldir and .qmltypes files directly under that tree.
local function build_imports(root)
  local dirs = vim.env.QMLLS_BUILD_DIRS
  if (not dirs or dirs == "") and root then
    local ini = io.open(vim.fs.joinpath(root, ".qmlls.ini"))
    if ini then
      local section = "General"
      for line in ini:lines() do
        section = line:match("^%s*%[([^%]]+)%]%s*$") or section
        dirs = section == "General" and line:match("^%s*buildDir%s*=%s*(.-)%s*$") or nil
        if dirs then
          dirs = dirs:gsub('^"(.*)"$', "%1"):gsub("\\\\", "\\")
          break
        end
      end
      ini:close()
    end
  end
  return vim.split(dirs or "", vim.fn.has("win32") == 1 and ";" or ":", { plain = true, trimempty = true })
end

local root_markers = { ".qmlls.ini", "Cargo.toml", "CMakeLists.txt", ".git" }
return {
  root_markers = root_markers,
  cmd = function(dispatchers, config)
    local root = (config and config.root_dir) or vim.fs.root(0, root_markers)
    local paths = qt_paths()
    local cmd = { "qmlls", "-E" } -- Honor QML_IMPORT_PATH as well as .qmlls.ini.
    local kit_server = paths.QT_HOST_BINS and vim.fs.joinpath(paths.QT_HOST_BINS, "qmlls")
    if kit_server and vim.fn.executable(kit_server) == 1 then
      cmd[1] = kit_server
    end
    -- Mason's standalone qmlls doesn't bundle the kit's QtQuick and QtQml modules.
    if paths.QT_INSTALL_QML and vim.fn.isdirectory(paths.QT_INSTALL_QML) == 1 then
      vim.list_extend(cmd, { "-I", paths.QT_INSTALL_QML })
    end
    for _, dir in ipairs(build_imports(root)) do
      vim.list_extend(cmd, { "-I", dir })
    end
    return vim.lsp.rpc.start(cmd, dispatchers, { cwd = root, env = config and config.cmd_env })
  end,
}
