-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script.Parent.Parent
local _ = require(Parent.util.Types)
local GetExpectedPartSizeModule = require(Parent.util.getExpectedPartSize)

return function(List, Callback, p1)
	-- upvalues: GetExpectedPartSizeModule (copy)
	local T = {}
	
	for _, Value in List do
		local CallbackResult = Callback(Value)
		T[Value] = GetExpectedPartSizeModule(CallbackResult, p1) / GetExpectedPartSizeModule(CallbackResult, p1, true)
	end
	return T
end