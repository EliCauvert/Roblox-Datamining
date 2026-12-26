-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local GetFFlagEnableInAppBugReportingFunction = require(script:FindFirstAncestor("TnSScreenshot").Parent.SharedFlags).GetFFlagEnableInAppBugReporting

local function _()
	return game:GetEngineFeature("ReportAnythingScreenshot") and game:GetEngineFeature("ReportAnythingScreenshotUploadedSignal")
end

local Module = {}
Module.__index = Module
local List = {}
local List1 = {}
local Flag = false

local function v4(SafetyService)
	-- upvalues: List (copy), List1 (copy), Flag (ref)
	SafetyService.ScreenshotUploaded:Connect(function(Index, ScreenshotId)
		-- upvalues: List (upval)
		local Item: (any) -> () = List[Index]
		
		if Item then
			Item(ScreenshotId)
			table.remove(List, Index)
		end
	end)
	SafetyService.ScreenshotContentReady:Connect(function(Index, ContentId)
		-- upvalues: List1 (upval)
		local Item: (any) -> () = List1[Index]
		
		if Item then
			Item(ContentId)
			table.remove(List1, Index)
		end
	end)
	Flag = true
end

function Module:TakeScreenshotWithCallback(p1, p2, p3): boolean
	-- upvalues: GetFFlagEnableInAppBugReportingFunction (copy), List (copy), List1 (copy), Flag (ref), v4 (copy)
	if not game:GetEngineFeature("ReportAnythingScreenshot") or not game:GetEngineFeature("ReportAnythingScreenshotUploadedSignal") then
		return false
	end
	local SafetyService = game:GetService("SafetyService")
	local TakeScreenshotResult = SafetyService:TakeScreenshot({
		registerContent = if p2 == nil then 0 else 1,
		reason = GetFFlagEnableInAppBugReportingFunction() and p3 or "RAABTest"
	})
	List[TakeScreenshotResult] = p1
	List1[TakeScreenshotResult] = p2
	
	if not Flag then
		v4(SafetyService)
	end
	return true
end

return Module