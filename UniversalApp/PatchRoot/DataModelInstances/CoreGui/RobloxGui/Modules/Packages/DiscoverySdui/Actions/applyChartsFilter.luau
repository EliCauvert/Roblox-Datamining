local DiscoverySdui = script:FindFirstAncestor("DiscoverySdui")
local Parent = DiscoverySdui.Parent
local SduiActionTypeModule = require(Parent.SduiBuilder.Generated.SduiActionType)
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local GetSduiClientPageScopeModule = require(Parent.SduiBuilder.getSduiClientPageScope)
local CreateFunction = require(Parent.SduiPage.sduiLoadTimer).create
local RefreshSduiPageFromApiModule = require(Parent.SduiPage.refreshSduiPageFromApi)
local ChartsScopeFieldsModule = require(DiscoverySdui.Charts.chartsScopeFields)
local SduiErrorType = SduiErrorsModule.SduiErrorType
local FilterSelections = ChartsScopeFieldsModule.FilterSelections

return {
	handle = function(p1, _, p2, _, _)
		-- upvalues: SduiErrorType (copy), SduiActionTypeModule (copy), GetSduiClientPageScopeModule (copy), FilterSelections (copy), CreateFunction (copy), RefreshSduiPageFromApiModule (copy)
		local ConfigKey = p2.configKey
		
		if ConfigKey == nil then
			p2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				message = "Missing sduiContext.configKey; filter selections cannot be persisted in client page scope",
				name = SduiActionTypeModule.ApplyChartsFilter
			}, p2.appPage)
			
			return nil
		else
			GetSduiClientPageScopeModule(ConfigKey).set(FilterSelections, p1.filterSelections)
			local CreateResult = CreateFunction(ConfigKey, p2)
			CreateResult.start("filter_refetch")
			
			return RefreshSduiPageFromApiModule({
				cause = "refresh",
				configKey = ConfigKey,
				loadTimer = CreateResult
			}):finally(function()
				-- upvalues: CreateResult (copy)
				CreateResult.logRefreshComplete()
			end)
		end
	end
}