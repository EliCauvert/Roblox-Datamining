local _ = script:FindFirstAncestor("SduiPage").Parent
local Frozen = table.freeze({})

local function _(p1, p2)
	if typeof(p1) == "string" then
		return p1
	end
	local Parameter = p1.parameter or p1.field
	
	if Parameter ~= nil then
		local v1 = p2[Parameter]
		
		if v1 ~= nil then
			return v1
		end
	end
	return p1.default
end

return function(p1, p2, p3)
	-- upvalues: Frozen (copy)
	local P3 = p2 or Frozen
	local SurfaceKey = nil
	
	if p1.appPage == nil then
		SurfaceKey = p1.surfaceKey
	else
		local AppPage = p1.appPage
		repeat
			if typeof(AppPage) == "string" then
				SurfaceKey = AppPage
				break
			end
			local Parameter = AppPage.parameter or AppPage.field
			
			if Parameter ~= nil then
				local Entry = P3[Parameter]
				
				if Entry ~= nil then
					SurfaceKey = Entry
					break
				end
			end
			SurfaceKey = AppPage.default
		until true
		if not SurfaceKey then
			SurfaceKey = p1.surfaceKey
		end
	end
	local P4 = p3 or SurfaceKey
	local Defaults = {}
	
	if p1.localAnalyticsData ~= nil then
		for i, value in p1.localAnalyticsData do
			local Default = nil
			if typeof(value) == "string" then
				Default = value
			else
				local Parameter = value.parameter or value.field
				local NoParameter = Parameter == nil
				local Entry = nil
				
				if not NoParameter then
					Entry = P3[Parameter]
					NoParameter = Entry == nil
				end
				if NoParameter then
					Default = value.default
				else
					Default = Entry
				end
			end
			Defaults[i] = Default
		end
	end
	Defaults.configKey = P4
	Defaults.appPage = SurfaceKey
	
	return table.freeze({
		appPage = SurfaceKey,
		routeName = p1.routeName or SurfaceKey,
		configKey = P4,
		surfaceKey = p1.surfaceKey,
		localAnalyticsData = table.freeze(Defaults)
	})
end