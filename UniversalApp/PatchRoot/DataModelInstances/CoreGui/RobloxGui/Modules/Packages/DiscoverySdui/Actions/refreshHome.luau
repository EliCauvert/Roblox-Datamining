local Parent = script:FindFirstAncestor("DiscoverySdui").Parent
local SduiActionTypeModule = require(Parent.SduiBuilder.Generated.SduiActionType)
local CreateFunction = require(Parent.SduiPage.sduiLoadTimer).create
local RefreshSduiPageFromApiModule = require(Parent.SduiPage.refreshSduiPageFromApi)
local SduiErrorType = require(Parent.SduiBuilder.SduiErrors).SduiErrorType

return {
	handle = function(p1, _, p2, _, _)
		-- upvalues: SduiErrorType (copy), SduiActionTypeModule (copy), CreateFunction (copy), RefreshSduiPageFromApiModule (copy)
		local RequestIntent = p1.requestIntent
		local RequestIntent1 = nil
		
		if RequestIntent ~= nil then
			if typeof(RequestIntent) == "string" and RequestIntent ~= "" then
				RequestIntent1 = RequestIntent
			else
				p2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
					propName = "requestIntent",
					name = SduiActionTypeModule.RefreshHome,
					message = `Invalid requestIntent: {RequestIntent}`
				}, p2.appPage)
			end
		end
		local Home = CreateFunction("Home", p2)
		Home.start("refresh")
		
		return RefreshSduiPageFromApiModule({
			configKey = "Home",
			cause = "refresh",
			loadTimer = Home,
			input = if RequestIntent1 then { requestIntent = RequestIntent1 } else nil
		}):finally(function()
			-- upvalues: Home (copy)
			Home.logRefreshComplete()
		end):catch(function() end)
	end
}