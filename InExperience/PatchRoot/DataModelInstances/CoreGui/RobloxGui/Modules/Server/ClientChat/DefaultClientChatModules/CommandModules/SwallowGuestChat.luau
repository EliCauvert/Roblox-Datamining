-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local UtilModule = require(script.Parent:WaitForChild("Util"))
local RunService = game:GetService("RunService")
local ChatLocalizationModule = nil
pcall(function()
	-- upvalues: ChatLocalizationModule (ref)
	ChatLocalizationModule = require(game:GetService("Chat").ClientChatModules.ChatLocalization)
end)

if ChatLocalizationModule == nil then
	ChatLocalizationModule = {
		Get = function(_, _, p1)
			return p1
		end
	}
end
function ProcessMessage(_, p1, _): boolean
	-- upvalues: RunService (copy), UtilModule (copy), ChatLocalizationModule (ref)
	local LocalPlayer = game:GetService("Players").LocalPlayer
	
	if LocalPlayer and LocalPlayer.UserId < 0 and not RunService:IsStudio() then
		local CurrentChannel = p1:GetCurrentChannel()
		
		if CurrentChannel then
			UtilModule:SendSystemMessageToSelf(ChatLocalizationModule:Get("GameChat_SwallowGuestChat_Message", "Create a free account to get access to chat permissions!"), CurrentChannel, {})
		end
		return true
	else
		return false
	end
end

return {
	[UtilModule.KEY_COMMAND_PROCESSOR_TYPE] = UtilModule.COMPLETED_MESSAGE_PROCESSOR,
	[UtilModule.KEY_PROCESSOR_FUNCTION] = ProcessMessage
}