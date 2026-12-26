-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local CentralOverlayType = require(Parent.RobloxAppEnums).CentralOverlayType
local SetCentralOverlayFunction = require(Parent.CentralOverlay).Actions.SetCentralOverlay
local _ = require(GenericAbuseReporting.Bedui.Provider.AbuseReportBeduiTypes)
local _ = require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.AbuseSheetFlowTypes)
local _ = require(GenericAbuseReporting.Enums.AbuseVector)

return function(p1)
	-- upvalues: SetCentralOverlayFunction (copy), CentralOverlayType (copy)
	return function(p2)
		-- upvalues: SetCentralOverlayFunction (upval), CentralOverlayType (upval), p1 (copy)
		p2:dispatch(SetCentralOverlayFunction(CentralOverlayType.DynamicAbuseReport, p1))
	end
end