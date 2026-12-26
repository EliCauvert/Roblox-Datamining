-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local TextChatService = game:GetService("TextChatService")
local ExpChatShared = script:FindFirstAncestor("ExpChatShared")
local Online = require(ExpChatShared.Logger):new("ExpChat/GlobalCommand/Online")
local _ = require(script.Parent.types)
local FFlagExpChatUseUpdatedUserCountStringsModule = require(ExpChatShared.Flags.FFlagExpChatUseUpdatedUserCountStrings)

return {
	name = script.Name,
	alias = { "/online" },
	clientRun = function(_, UserId, _, _)
		-- upvalues: TextChatService (copy), Online (copy), FFlagExpChatUseUpdatedUserCountStringsModule (copy)
		local Success, Result = pcall(function()
			-- upvalues: TextChatService (upval), UserId (copy)
			return TextChatService:GetChatableUserCountAsync(UserId, "global")
		end)
		
		if Success then
			return {
				metadata = "Roblox.GlobalOnline.Info",
				key = if FFlagExpChatUseUpdatedUserCountStringsModule then if Result == 1 then "CoreScripts.TextChat.Online.Success.Singular3" else "CoreScripts.TextChat.Online.Success.Plural2" elseif Result == 1 then "CoreScripts.TextChat.Online.Success.Singular" else "CoreScripts.TextChat.Online.Success.Plural",
				args = { RBX_COUNT = Result }
			}
		else
			Online:warning("GetChatableUserCountAsync ({}) failed: {}", "global", (tostring(Result)))
			
			return nil
		end
	end
}