-- windows specific settings

if vim.fn.has("win32") == 1 then
	vim.o.shell = "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe -NoLogo -ExecutionPolicy Unrestricted"
	vim.o.shellpipe = "> %s 2>&1"
	vim.cmd([[set ffs="unix,dos"]])
	vim.cmd([[set shellquote= shellxquote=]])
end
