-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local UtilModule = require(script.Parent:WaitForChild("Util"))

function ProcessMessage(Text: string, p1, _): boolean
	if string.sub(Text, 1, 4):lower() ~= "/cls" and string.sub(Text, 1, 6):lower() ~= "/clear" then
		return false
	end
	local CurrentChannel = p1:GetCurrentChannel()
	
	if CurrentChannel then
		CurrentChannel:ClearMessageLog()
	end
	return true
end

return {
	[UtilModule.KEY_COMMAND_PROCESSOR_TYPE] = UtilModule.COMPLETED_MESSAGE_PROCESSOR,
	[UtilModule.KEY_PROCESSOR_FUNCTION] = ProcessMessage
}