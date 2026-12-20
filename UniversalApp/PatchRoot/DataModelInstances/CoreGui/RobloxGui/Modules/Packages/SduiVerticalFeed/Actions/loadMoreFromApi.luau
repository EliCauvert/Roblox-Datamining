local Parent = script:FindFirstAncestor("SduiVerticalFeed").Parent
local SduiActionTypeModule = require(Parent.SduiBuilder.Generated.SduiActionType)
local GetSduiPageAnalyticsFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiPageAnalytics
local GetSduiRouteInfoModule = require(Parent.SduiPage.getSduiRouteInfo)
local CanLoadMoreFromApiModule = require(Parent.SduiPage.List.canLoadMoreFromApi)
local CreateFunction = require(Parent.SduiPage.sduiLoadTimer).create
local LoadMoreSduiPageFromApiModule = require(Parent.SduiPage.loadMoreSduiPageFromApi)
local PageResourcesModule = require(Parent.SduiPage.pageResources)
local SduiErrorType = require(Parent.SduiBuilder.SduiErrors).SduiErrorType

local function resolveConfigKey(ConfigKey, p1)
	-- upvalues: GetSduiRouteInfoModule (copy), PageResourcesModule (copy)
	local SduiRouteInfoModule = GetSduiRouteInfoModule(p1)
	local ConfigKey1 = if SduiRouteInfoModule then SduiRouteInfoModule.route.configKey else nil
	
	return if typeof(ConfigKey1) == "string" and ConfigKey1 ~= "" and string.sub(ConfigKey1, 1, #ConfigKey) == ConfigKey and PageResourcesModule.find(ConfigKey1) ~= nil and (ConfigKey1 == ConfigKey or string.sub(ConfigKey1, #ConfigKey + 1, #ConfigKey + 1) == "?") then ConfigKey1 else ConfigKey
end

return {
	handle = function(p1, _, p2, _, _)
		-- upvalues: SduiErrorType (copy), SduiActionTypeModule (copy), resolveConfigKey (copy), GetSduiPageAnalyticsFunction (copy), CreateFunction (copy), CanLoadMoreFromApiModule (copy), LoadMoreSduiPageFromApiModule (copy)
		local ConfigKey = p1.configKey
		
		if typeof(ConfigKey) ~= "string" then
			p2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				propName = "configKey",
				name = SduiActionTypeModule.LoadMoreFromApi,
				message = `Invalid or missing configKey: {ConfigKey}`
			}, p2.appPage)
			
			return
		end
		local ResolveConfigKeyResult = resolveConfigKey(ConfigKey, p2)
		local SurfaceKey = p1.surfaceKey
		
		if typeof(SurfaceKey) ~= "string" then
			p2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				propName = "surfaceKey",
				name = SduiActionTypeModule.LoadMoreFromApi,
				message = `Invalid or missing surfaceKey: {SurfaceKey}`
			}, p2.appPage)
			
			return
		end
		GetSduiPageAnalyticsFunction().sendLoadMoreEvent(SurfaceKey)
		local CreateResult = CreateFunction(SurfaceKey, p2)
		
		if CanLoadMoreFromApiModule({ configKey = ResolveConfigKeyResult }) then
			CreateResult.start("loadMore")
			LoadMoreSduiPageFromApiModule({
				configKey = ResolveConfigKeyResult,
				loadTimer = CreateResult
			}):finally(function()
				-- upvalues: CreateResult (copy)
				CreateResult.logRefreshComplete()
			end)
			
			return
		else
			LoadMoreSduiPageFromApiModule({
				configKey = ResolveConfigKeyResult,
				loadTimer = CreateResult
			})
		end
	end
}