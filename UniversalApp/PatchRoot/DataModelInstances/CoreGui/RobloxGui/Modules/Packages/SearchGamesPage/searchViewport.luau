local Parent = script:FindFirstAncestor("SearchGamesPage").Parent
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local GetSduiClientPageScopeModule = require(Parent.SduiBuilder.getSduiClientPageScope)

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

return function(p1, p2)
	-- upvalues: GetSduiClientPageScopeModule (copy), sample (copy)
	local SduiClientPageScopeModule = GetSduiClientPageScopeModule(p1)
	local SearchViewportWidth = SduiClientPageScopeModule.get("searchViewportWidth")
	local SearchViewportHeight = SduiClientPageScopeModule.get("searchViewportHeight")
	
	if typeof(SearchViewportWidth) == "number" and typeof(SearchViewportHeight) == "number" then
		return Vector2.new(SearchViewportWidth, SearchViewportHeight)
	end
	if p2 then
		return nil
	end
	local SampleResult = sample()
	
	if SampleResult ~= nil then
		SduiClientPageScopeModule.set("searchViewportWidth", SampleResult.X)
		SduiClientPageScopeModule.set("searchViewportHeight", SampleResult.Y)
	end
	return SampleResult
end