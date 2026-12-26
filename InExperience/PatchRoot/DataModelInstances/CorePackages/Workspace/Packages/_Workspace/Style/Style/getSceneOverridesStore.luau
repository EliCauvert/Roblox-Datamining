-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local SceneOverrides = nil
local List = {}
local Methods = {
	getSceneOverrides = function()
		-- upvalues: SceneOverrides (ref)
		return SceneOverrides
	end,
	setSceneOverrides = function(Value)
		-- upvalues: SceneOverrides (ref), List (copy)
		SceneOverrides = Value
		
		for _, Value1 in List do
			Value1(Value)
		end
	end,
	subscribe = function(Value)
		-- upvalues: List (copy)
		table.insert(List, Value)
		
		return function()
			-- upvalues: List (upval), Value (copy)
			local FoundIndex: number? = table.find(List, Value)
			
			if FoundIndex then
				table.remove(List, FoundIndex)
			end
		end
	end
}

return function()
	-- upvalues: Methods (copy)
	return Methods
end