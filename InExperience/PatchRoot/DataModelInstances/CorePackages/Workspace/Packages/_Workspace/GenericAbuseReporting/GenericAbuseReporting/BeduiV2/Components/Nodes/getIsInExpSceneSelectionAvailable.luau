local ExperienceStateCaptureService = game:GetService("ExperienceStateCaptureService")
local IXPService = game:GetService("IXPService")
local Parent = script:FindFirstAncestor("GenericAbuseReporting").Parent
local AppCommonLibModule = require(Parent.AppCommonLib)
local SharedFlagsModule = require(Parent.SharedFlags)
local FStringReportMenuIXPLayer = SharedFlagsModule.FStringReportMenuIXPLayer
local FStringSelectInSceneIXPField = SharedFlagsModule.FStringSelectInSceneIXPField
local FFlagAbuseReportHideSceneSelectionInVR = SharedFlagsModule.FFlagAbuseReportHideSceneSelectionInVR

local function _()
	-- upvalues: IXPService (copy), FStringReportMenuIXPLayer (copy), FStringSelectInSceneIXPField (copy)
	local Success, Result = pcall(function()
		-- upvalues: IXPService (upval), FStringReportMenuIXPLayer (upval)
		return IXPService:GetUserLayerVariables(FStringReportMenuIXPLayer)
	end)
	
	if Success and Result and Result[FStringSelectInSceneIXPField] ~= nil then
		IXPService:LogUserLayerExposure(FStringReportMenuIXPLayer)
		
		return Result[FStringSelectInSceneIXPField]
	else
		return false
	end
end

return function()
	-- upvalues: FFlagAbuseReportHideSceneSelectionInVR (copy), AppCommonLibModule (copy), ExperienceStateCaptureService (copy), IXPService (copy), FStringReportMenuIXPLayer (copy), FStringSelectInSceneIXPField (copy)
	if FFlagAbuseReportHideSceneSelectionInVR and AppCommonLibModule.isSpatial() then
		return false
	elseif not game:GetEngineFeature("SafetyServiceCaptureModeReportProp") then
		return false
	elseif not game:GetEngineFeature("CaptureModeEnabled") then
		return false
	elseif not game:GetEngineFeature("ExperienceStateCaptureHiddenSelection") then
		return false
	elseif game:GetEngineFeature("ExperienceStateCaptureMinMemEnabled") and not ExperienceStateCaptureService:CanEnterCaptureMode() then
		return false
	else
		local Success, Result = pcall(function()
			-- upvalues: IXPService (upval), FStringReportMenuIXPLayer (upval)
			return IXPService:GetUserLayerVariables(FStringReportMenuIXPLayer)
		end)
		
		if Success and Result and Result[FStringSelectInSceneIXPField] ~= nil then
			IXPService:LogUserLayerExposure(FStringReportMenuIXPLayer)
			
			return Result[FStringSelectInSceneIXPField]
		else
			return false
		end
	end
end