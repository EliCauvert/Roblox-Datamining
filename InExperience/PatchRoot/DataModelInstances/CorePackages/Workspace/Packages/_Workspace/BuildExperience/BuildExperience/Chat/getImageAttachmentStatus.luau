-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local _ = require(script.Parent.chatTypes)
local Config = {
	uploading = "Loading",
	uploaded = "Ready",
	failed = "Error"
}

return function(p1)
	-- upvalues: Config (copy)
	return if p1.uploadStatus == nil then "Ready" else Config[p1.uploadStatus]
end