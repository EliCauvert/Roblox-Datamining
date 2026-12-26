-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local CheckAndSendEventModule = require(script.Parent.Parent.Utils.checkAndSendEvent)
local ClientErrorAdditionalArgs = game:DefineFastFlag("ClientErrorAdditionalArgs", false)

return function(p1, State, Url, Origin)
	-- upvalues: ClientErrorAdditionalArgs (copy), CheckAndSendEventModule (copy)
	local T = {}
	
	if State then
		T.state = State
	end
	if ClientErrorAdditionalArgs and Url then
		T.url = Url
	end
	if ClientErrorAdditionalArgs and Origin then
		T.origin = Origin
	end
	CheckAndSendEventModule(p1, "authClientError", T)
end