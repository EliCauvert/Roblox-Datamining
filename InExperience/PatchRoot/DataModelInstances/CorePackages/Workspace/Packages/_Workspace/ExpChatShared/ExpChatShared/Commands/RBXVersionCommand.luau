-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local VersionModule = require(script:FindFirstAncestor("ExpChatShared").Version)
local _ = require(script.Parent.types)

return {
	name = script.Name,
	alias = { "/version", "/v" },
	clientRun = function()
		-- upvalues: VersionModule (copy)
		return {
			key = "CoreScripts.TextChat.Version.Success",
			metadata = "Roblox.Version.Info.Success",
			args = {
				RBX_VERSION = string.format("%s (%s)", VersionModule[1], VersionModule[2])
			}
		}
	end
}