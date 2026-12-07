local work_config = {}

--change this to false if not at work!
work_config.enabled = false and vim.fn.has("win32") == 1

return work_config
