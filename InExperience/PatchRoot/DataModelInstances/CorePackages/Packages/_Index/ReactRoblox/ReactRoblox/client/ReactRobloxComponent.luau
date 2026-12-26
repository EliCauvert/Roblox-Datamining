-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Object = require(script.Parent.Parent.Parent.LuauPolyfill).Object
local RobloxComponentPropsModule = require(script.Parent.roblox.RobloxComponentProps)
local _ = require(script.Parent["ReactRobloxHostTypes.roblox"])

return {
	setInitialProperties = RobloxComponentPropsModule.setInitialProperties,
	diffProperties = function(_, _, List1, List2, _)
		-- upvalues: Object (copy)
		local List = nil
		
		for i, Value in List1 do
			if List2[i] == nil then
				List = List or table.create(2)
				table.insert(List, i)
				table.insert(List, Object.None)
			end
		end
		for i, Value in List2 do
			if Value ~= (if List1 == nil then nil else List1[i]) then
				List = List or table.create(2)
				table.insert(List, i)
				table.insert(List, Value)
			end
		end
		return List
	end,
	updateProperties = RobloxComponentPropsModule.updateProperties,
	cleanupHostComponent = RobloxComponentPropsModule.cleanupHostComponent
}