local DiscoverySdui = script:FindFirstAncestor("DiscoverySdui")
local Parent = DiscoverySdui.Parent
local SduiActionTypeModule = require(Parent.SduiBuilder.Generated.SduiActionType)
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local CreateFunction = require(Parent.SduiPage.sduiLoadTimer).create
local GetSduiRouteInfoModule = require(Parent.SduiPage.getSduiRouteInfo)
local RefreshChartsSortDetailGenreModule = require(DiscoverySdui.Charts.refreshChartsSortDetailGenre)
local SduiErrorType = SduiErrorsModule.SduiErrorType

local function _(p1, Message, PropName)
	-- upvalues: SduiErrorType (copy), SduiActionTypeModule (copy)
	p1.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
		name = SduiActionTypeModule.RefreshChartsSortDetail,
		message = Message,
		propName = PropName
	}, p1.appPage)
end

return {
	handle = function(p1, _, p2, _, _)
		-- upvalues: SduiErrorType (copy), SduiActionTypeModule (copy), GetSduiRouteInfoModule (copy), CreateFunction (copy), RefreshChartsSortDetailGenreModule (copy)
		local ConfigKey = p2.configKey
		
		if typeof(ConfigKey) ~= "string" or ConfigKey == "" then
			ConfigKey = p1.configKey
		end
		if typeof(ConfigKey) ~= "string" or ConfigKey == "" then
			p2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				propName = "configKey",
				name = SduiActionTypeModule.RefreshChartsSortDetail,
				message = `Invalid or missing configKey: {ConfigKey}`
			}, p2.appPage)
			
			return nil
		end
		local SelectedOption = p1.selectedOption
		
		if typeof(SelectedOption) ~= "string" or SelectedOption == "" then
			p2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				propName = "selectedOption",
				name = SduiActionTypeModule.RefreshChartsSortDetail,
				message = `Invalid or missing selectedOption: {SelectedOption}`
			}, p2.appPage)
			
			return nil
		end
		local SduiRouteInfoModule = GetSduiRouteInfoModule(p2)
		
		if SduiRouteInfoModule == nil then
			return nil
		end
		local CreateResult = CreateFunction(SduiRouteInfoModule.route.surfaceKey, p2)
		CreateResult.start("refresh")
		local RefreshChartsSortDetailGenreModuleResult = RefreshChartsSortDetailGenreModule({
			configKey = ConfigKey,
			selectedGenre = SelectedOption,
			loadTimer = CreateResult
		})
		
		if RefreshChartsSortDetailGenreModuleResult then
			RefreshChartsSortDetailGenreModuleResult:finally(function()
				-- upvalues: CreateResult (copy)
				CreateResult.logRefreshComplete()
			end):catch(function() end)
			
			return RefreshChartsSortDetailGenreModuleResult
		else
			return nil
		end
	end
}