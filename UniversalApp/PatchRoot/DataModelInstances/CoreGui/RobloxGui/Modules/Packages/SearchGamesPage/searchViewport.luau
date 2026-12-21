local Parent = script:FindFirstAncestor("SearchGamesPage").Parent
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local SearchGamesPageViewports = require(Parent.Host.HostScope).declare("SearchGamesPage.viewports", function()
	return {}
end)

local function sample(): Vector2?
	-- upvalues: GetRuntimeHostFunction (copy)
	local DisplayStore = GetRuntimeHostFunction().getDisplayStore()
	local ViewportSize = DisplayStore.getViewportSize(false)
	
	if ViewportSize.X <= 1 or ViewportSize.Y <= 1 then
		return nil
	else
		local PlatformScale: number = DisplayStore.getPlatformScale(false)
		
		return Vector2.new(DisplayStore.getDesignSpaceViewportWidth(false), if PlatformScale > 0 then ViewportSize.Y / PlatformScale else ViewportSize.Y)
	end
end

return function(Key, p1)
	-- upvalues: SearchGamesPageViewports (copy), sample (copy)
	local GetResult = SearchGamesPageViewports.get()
	local GetResultEntry = GetResult[Key]
	
	if GetResultEntry == nil and not p1 then
		GetResultEntry = sample()
		
		if GetResultEntry ~= nil then
			table.clear(GetResult)
			GetResult[Key] = GetResultEntry
		end
	end
	return GetResultEntry
end