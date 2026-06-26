local is_win = vim.fn.has("win32") == 1

-- Providers opcionais: desabilita avisos sem impacto no LSP nativo
vim.g.loaded_node_provider = 0
vim.g.loaded_python3_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0

if not is_win then
  return
end

-- Mason: LSPs e formatadores instalados via :Mason precisam estar no PATH
local mason_bin = vim.fs.joinpath(vim.fn.stdpath("data"), "mason", "bin")
if vim.fn.isdirectory(mason_bin) == 1 then
  vim.env.PATH = mason_bin .. ";" .. (vim.env.PATH or "")
end

-- JAVA_HOME para google-java-format (Mason) e JDTLS futuro
if (vim.env.JAVA_HOME == nil or vim.env.JAVA_HOME == "") and vim.fn.executable("java") == 1 then
  local java = vim.fn.exepath("java")
  if java ~= "" then
    vim.env.JAVA_HOME = vim.fn.fnamemodify(java, ":h:h")
  end
end

-- MSVC (cl.exe) para compilar parsers do Treesitter via :TSInstall
if vim.fn.executable("cl") ~= 1 then
  local pf86 = vim.env["ProgramFiles(x86)"] or "C:\\Program Files (x86)"
  local vswhere = vim.fs.joinpath(pf86, "Microsoft Visual Studio", "Installer", "vswhere.exe")
  if vim.fn.executable(vswhere) == 1 then
    local install = vim.fn.system({
      vswhere,
      "-latest",
      "-products",
      "*",
      "-requires",
      "Microsoft.VisualStudio.Component.VC.Tools.x86.x64",
      "-property",
      "installationPath",
    })
    install = vim.trim(install)
    if install ~= "" then
      local cl_dir = vim.fs.joinpath(install, "VC", "Tools", "MSVC")
      local versions = vim.fn.glob(cl_dir .. "/*", false, true)
      table.sort(versions)
      local latest = versions[#versions]
      if latest then
        local cl_bin = vim.fs.joinpath(latest, "bin", "Hostx64", "x64")
        if vim.fn.isdirectory(cl_bin) == 1 then
          vim.env.PATH = cl_bin .. ";" .. (vim.env.PATH or "")
        end
      end
    end
  end
end

-- Shell: PowerShell sem perfil (evita side-effects no primeiro dia)
vim.opt.shell = vim.fn.exepath("pwsh.exe") ~= "" and "pwsh.exe" or "powershell.exe"
vim.opt.shellcmdflag = "-NoLogo -NoProfile -Command"
vim.opt.shellredir = "2>&1 | Out-File -Encoding utf8 %s; exit $LastExitCode"
vim.opt.shellpipe = "2>&1 | Out-File -Encoding utf8 %s; exit $LastExitCode"
vim.opt.shellquote = ""
vim.opt.shellxquote = ""

-- Clipboard: Neovim 0.12 detecta OSC 52; só force se :checkhealth indicar falha
if vim.fn.has("clipboard") == 1 then
  vim.opt.clipboard = "unnamedplus"
end
