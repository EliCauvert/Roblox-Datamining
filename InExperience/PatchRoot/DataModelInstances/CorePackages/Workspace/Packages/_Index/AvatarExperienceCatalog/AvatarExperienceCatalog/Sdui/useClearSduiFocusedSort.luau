-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local ReactModule = require(Parent.React)
local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch

return function(p1)
	-- upvalues: UseDispatchFunction (copy), ReactModule (copy)
	local UseDispatchResult = UseDispatchFunction()
	
	return ReactModule.useCallback(function(p2)
		-- upvalues: UseDispatchResult (copy), p1 (copy)
		if p2 then
			UseDispatchResult(p1.ClearWidgetInfo(nil, p2))
		end
	end, { UseDispatchResult, p1.ClearWidgetInfo })
end