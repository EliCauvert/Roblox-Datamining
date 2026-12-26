-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ReactModule = require(Parent.React)
local ReactIsModule = require(Parent.ReactIs)
local _ = require(Foundation.Components.Types)

return function(List, Callback)
	-- upvalues: ReactIsModule (copy), ReactModule (copy)
	local T = {}
	local Tbl = {}
	local Flag = false
	
	for i, Value in List do
		if ReactIsModule.isBinding(Value) then
			T[i] = Value
			Flag = true
		else
			Tbl[i] = Value
		end
	end
	if Flag then
		return ReactModule.joinBindings(T):map(function(List)
			-- upvalues: Tbl (copy), Callback (copy)
			local Copy = table.clone(Tbl)
			
			for i, Value in List do
				Copy[i] = Value
			end
			return Callback(Copy)
		end)
	else
		return Callback(Tbl)
	end
end