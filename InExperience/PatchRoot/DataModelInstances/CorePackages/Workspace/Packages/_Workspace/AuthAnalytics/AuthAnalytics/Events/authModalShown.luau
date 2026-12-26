-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script.Parent.Parent
local Logging = require(Parent.Parent.AppCommonLib).Logging
local CheckAndSendEventModule = require(Parent.Utils.checkAndSendEvent)

return function(p1, State, Field, Origin, AssociatedText, p2)
	-- upvalues: Logging (copy), CheckAndSendEventModule (copy)
	local T = {}
	
	if State then
		T.state = State
	end
	if Field then
		T.field = Field
	end
	if Origin then
		T.origin = Origin
	end
	if AssociatedText then
		T.associatedText = AssociatedText
	end
	if p2 ~= nil then
		if type(p2) ~= "string" then
			Logging.warn("Failure logging authModalShown: Expected errorCode to be a string but got " .. type(p2))
		end
		T.errorCode = tostring(p2)
	end
	CheckAndSendEventModule(p1, "authModalShown", T)
end