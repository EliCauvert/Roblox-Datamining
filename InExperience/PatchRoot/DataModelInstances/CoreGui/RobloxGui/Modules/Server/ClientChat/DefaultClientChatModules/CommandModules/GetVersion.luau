-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local UtilModule = require(script.Parent:WaitForChild("Util"))
local ChatConstantsModule = require(script.Parent.Parent:WaitForChild("ChatConstants"))

return {
	[UtilModule.KEY_COMMAND_PROCESSOR_TYPE] = UtilModule.COMPLETED_MESSAGE_PROCESSOR,
	[UtilModule.KEY_PROCESSOR_FUNCTION] = function(Text: string, p1, _): boolean
		-- upvalues: UtilModule (copy), ChatConstantsModule (copy)
		if string.sub(Text, 1, 8):lower() == "/version" or string.sub(Text, 1, 9):lower() == "/version " then
			UtilModule:SendSystemMessageToSelf(string.format("This experience is running chat version [%d.%d.%s].", ChatConstantsModule.MajorVersion, ChatConstantsModule.MinorVersion, ChatConstantsModule.BuildVersion), p1:GetCurrentChannel(), {})
			
			return true
		else
			return false
		end
	end
}