local json = require("json")
local USER_CONFIG_FILE
if vim.fn.has("win32") == 1 then
	USER_CONFIG_FILE = vim.fn.stdpath("data") .. "\\user-config.json"
else
	USER_CONFIG_FILE = vim.fn.stdpath("data") .. "/user-config.json"
end
local config = {}
local mandatory_fields = { ["home_path"] = "", ["work"] = false }
local dirty_config = false

local function read_config()
	local file = io.open(USER_CONFIG_FILE, "r")
	if file then
		local config_json = file:read("*a")
		config = json.decode(config_json)
		file:close()
		return true
	end
	return false
end

local function write_config()
	local config_json = json.encode(config)
	local file = io.open(USER_CONFIG_FILE, "w")
	if file then
		file:write(config_json)
		file:close()
	end
end

local function prompt_input()
	for f, _ in pairs(mandatory_fields) do
		local resp
		if f == "home_path" then
			if type(config[f]) ~= "string" or not vim.fn.isdirectory(resp) then
				while type(resp) ~= "string" or not vim.fn.isdirectory(resp) do
					vim.notify("Please enter an existing directory (use double forward slashes on Windows)")
					resp = vim.fn.input(f .. ": ")
				end
				config[f] = resp
			end
		elseif f == "work" then
			if type(config[f]) ~= "boolean" then
				resp = vim.fn.inputlist({ "Is this a work computer?", "1. true", "2. false" })
				if resp == 1 then
					config[f] = true
				else
					config[f] = false
				end
			end
		end
	end
	dirty_config = true
end

local function verify_config()
	local verified = true
	for f, _ in pairs(mandatory_fields) do
		if f == "home_path" then
			if type(config[f]) ~= "string" then
				verified = false
			end
		elseif f == "work" then
			if type(config[f]) ~= "boolean" then
				verified = false
			end
		end
	end
	return verified
end

if read_config() then
	if not verify_config() then
		prompt_input()
	end
else
	prompt_input()
end

if config.environment then
	for k, v in pairs(config.environment) do
		vim.env[k] = v
	end
end

if config.opt then
	for k, v in pairs(config.opt) do
		vim.opt[k]:prepend(v)
	end
end

if config.cwd then
	vim.api.nvim_set_current_dir(config.cwd)
end

if dirty_config then
	write_config()
end

return config
