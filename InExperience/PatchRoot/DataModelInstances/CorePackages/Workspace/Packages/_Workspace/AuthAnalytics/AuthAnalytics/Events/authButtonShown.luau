-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local CheckAndSendEventModule = require(script.Parent.Parent.Utils.checkAndSendEvent)

return function(p1, Btn, State, Origin)
	-- upvalues: CheckAndSendEventModule (copy)
	local Data = { btn = Btn }
	
	if State then
		Data.state = State
	end
	if Origin then
		Data.origin = Origin
	end
	CheckAndSendEventModule(p1, "authButtonShown", Data)
end