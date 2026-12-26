-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local ReactModule = require(Parent.React)
local _ = require(Parent.AvatarExperienceUIKit.RecycledFeedTypes)
local _ = require(script.Parent.Parent.WidgetListInfoViewModel)
local _ = require(script.Parent.useCatalogViewRecyclerViewModel)

return function(p1, Callback)
	-- upvalues: ReactModule (copy)
	local UseRefResult = ReactModule.useRef(nil)
	
	return ReactModule.useCallback(function(p2)
		-- upvalues: p1 (copy), UseRefResult (copy), Callback (copy)
		local Current = p1.current
		
		if Current then
			UseRefResult.current = Current:captureScrollAnchorSnapshot()
		end
		Callback(p2)
	end, { p1, Callback }), (ReactModule.useCallback(function()
		-- upvalues: UseRefResult (copy), p1 (copy)
		local Current = UseRefResult.current
		local Current1 = p1.current
		
		if Current == nil or Current1 == nil then
			return false
		else
			return Current1:restoreScrollAnchorSnapshot(Current)
		end
	end, { p1 }))
end