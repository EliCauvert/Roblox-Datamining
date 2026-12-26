-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local CheckAndSendEventModule = require(script.Parent.Parent.Utils.checkAndSendEvent)

return function(p1, Field, State, Origin, p2, AssociatedText)
	-- upvalues: CheckAndSendEventModule (copy)
	local T = {}
	
	if Field then
		T.field = Field
	end
	if State then
		T.state = State
	end
	if Origin then
		T.origin = Origin
	end
	if p2 ~= nil then
		T.entered = tostring(p2)
	end
	if AssociatedText then
		T.associatedText = AssociatedText
	end
	CheckAndSendEventModule(p1, "authFormInteraction", T)
end