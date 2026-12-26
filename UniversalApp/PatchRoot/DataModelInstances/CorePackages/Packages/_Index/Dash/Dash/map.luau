-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script.Parent
local _ = require(Parent.Types)
local AssertEqualModule = require(Parent.assertEqual)

return function(List, Callback)
	-- upvalues: AssertEqualModule (copy)
	local T = {}
	
	for i, Value in List do
		local CallbackResult = Callback(Value, i)
		AssertEqualModule(CallbackResult == nil, false, "Returned nil from a Dash.map handler")
		T[i] = CallbackResult
	end
	return T
end