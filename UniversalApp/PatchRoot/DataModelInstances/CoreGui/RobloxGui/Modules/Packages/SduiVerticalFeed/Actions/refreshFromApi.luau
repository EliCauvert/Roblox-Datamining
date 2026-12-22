local Parent = script:FindFirstAncestor("SduiVerticalFeed").Parent
local SduiActionTypeModule = require(Parent.SduiBuilder.Generated.SduiActionType)
local CreateFunction = require(Parent.SduiPage.sduiLoadTimer).create
local RefreshSduiPageFromApiModule = require(Parent.SduiPage.refreshSduiPageFromApi)
local SduiErrorType = require(Parent.SduiBuilder.SduiErrors).SduiErrorType

local function _(p1, Message, PropName)
	-- upvalues: SduiErrorType (copy), SduiActionTypeModule (copy)
	p1.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
		name = SduiActionTypeModule.RefreshFromApi,
		message = Message,
		propName = PropName
	}, p1.appPage)
end

return {
	handle = function(p1, _, p2, _, _)
		-- upvalues: SduiErrorType (copy), SduiActionTypeModule (copy), CreateFunction (copy), RefreshSduiPageFromApiModule (copy)
		local ConfigKey = p1.configKey
		
		if typeof(ConfigKey) ~= "string" then
			p2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				propName = "configKey",
				name = SduiActionTypeModule.RefreshFromApi,
				message = `Invalid or missing configKey: {ConfigKey}`
			}, p2.appPage)
			
			return nil
		end
		local SurfaceKey = p1.surfaceKey
		
		if typeof(SurfaceKey) == "string" then
			local CreateResult = CreateFunction(SurfaceKey, p2)
			CreateResult.start("refresh")
			
			return RefreshSduiPageFromApiModule({ configKey = ConfigKey, loadTimer = CreateResult }):finally(function()
				-- upvalues: CreateResult (copy)
				CreateResult.logRefreshComplete()
			end)
		else
			p2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				propName = "surfaceKey",
				name = SduiActionTypeModule.RefreshFromApi,
				message = `Invalid or missing surfaceKey: {SurfaceKey}`
			}, p2.appPage)
			
			return nil
		end
	end
}