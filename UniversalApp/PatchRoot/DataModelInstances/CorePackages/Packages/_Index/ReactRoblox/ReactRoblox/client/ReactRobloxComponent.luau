local Object = require(script.Parent.Parent.Parent.LuauPolyfill).Object
local RobloxComponentPropsModule = require(script.Parent.roblox.RobloxComponentProps)
local _ = require(script.Parent["ReactRobloxHostTypes.roblox"])

return {
	setInitialProperties = RobloxComponentPropsModule.setInitialProperties,
	diffProperties = function(_, _, List1, List2, _, p1)
		-- upvalues: Object (copy)
		if p1 ~= nil and #p1 == 0 then
			return nil
		end
		local List = nil
		
		if p1 == nil then
			for i1, _ in List1 do
				if List2[i1] == nil then
					List = List or table.create(2)
					table.insert(List, i1)
					table.insert(List, Object.None)
				end
			end
			for i2, value in List2 do
				if value ~= (if List1 == nil then nil else List1[i2]) then
					List = List or table.create(2)
					table.insert(List, i2)
					table.insert(List, value)
				end
			end
			return List
		else
			for i = 1, #p1 do
				local v1 = p1[i]
				local Entry = List2[v1]
				
				if Entry ~= (if List1 == nil then nil else List1[v1]) then
					List = List or table.create(2)
					table.insert(List, v1)
					table.insert(List, if Entry == nil then Object.None else Entry)
				end
			end
			return List
		end
	end,
	updateProperties = RobloxComponentPropsModule.updateProperties,
	cleanupHostComponent = RobloxComponentPropsModule.cleanupHostComponent
}