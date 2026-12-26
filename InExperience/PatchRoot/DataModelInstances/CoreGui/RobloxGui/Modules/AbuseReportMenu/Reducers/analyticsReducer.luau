-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
local _ = require(AbuseReportMenu.Components.Types)
local ConstantsModule = require(AbuseReportMenu.Components.Constants)
local CryoModule = require(game:GetService("CorePackages").Packages.Cryo)
local AnalyticsActions = ConstantsModule.AnalyticsActions
local Data = {
	typeofabuseSelection = CryoModule.None,
	reasonSelection = CryoModule.None
}

return function(Tbl, p1)
	-- upvalues: AnalyticsActions (copy), ConstantsModule (copy), CryoModule (copy), Data (copy)
	local Copy = table.clone(Tbl)
	local Type = p1.type
	
	if Type == AnalyticsActions.Reset then
		local MenuEverShown = Copy.menuEverShown
		Copy = ConstantsModule.AnalyticsInitialState
		Copy.menuEverShown = MenuEverShown
		
		return Copy
	end
	if Type == AnalyticsActions.SetMenuOpenedTimestamp then
		Copy.menuEverShown = true
		Copy.menuOpenedUnixTimestampMilliseconds = p1.timestamp
		
		return Copy
	end
	if Type == AnalyticsActions.IncrementExperiencePersonChanged then
		Copy.experiencePersonChangeCount += 1
		
		return Copy
	end
	if Type == AnalyticsActions.IncrementTypeofabuseChanged then
		Copy.typeofabuseChangeCount += 1
		
		return Copy
	end
	if Type == AnalyticsActions.IncrementPersonChanged then
		Copy.personChangeCount += 1
		
		return Copy
	end
	if Type == AnalyticsActions.IncrementReasonChanged then
		Copy.reasonChangeCount += 1
		
		return Copy
	end
	if Type == AnalyticsActions.IncrementCaptureScene then
		Copy.captureSceneCount += 1
		
		return Copy
	end
	if Type == AnalyticsActions.SetViewportInformation then
		Copy.viewportSizeX = p1.viewportSizeX
		Copy.viewportSizeY = p1.viewportSizeY
		Copy.isPortraitMode = p1.viewportSizeX < p1.viewportSizeY
		
		return Copy
	end
	if Type == AnalyticsActions.SetMemoryRequirementMet then
		Copy.memoryRequirementMet = p1.memoryRequirementMet
		
		return Copy
	end
	if Type == AnalyticsActions.SetSubmissionCompleted then
		Copy.isSubmissionCompleted = true
		
		return Copy
	end
	if Type == AnalyticsActions.SetTypeOfAbuseSelection then
		Copy.typeofabuseSelection = p1.selection
		
		return Copy
	end
	if Type == AnalyticsActions.SetPreselectedAbuseSelection then
		Copy.preselectedAbuseSelection = p1.selection
		
		return Copy
	end
	if Type == AnalyticsActions.SetReasonSelection then
		Copy.reasonSelection = p1.selection
		
		return Copy
	end
	if Type == AnalyticsActions.SetCommentAdded then
		Copy.commentAdded = p1.commentAdded
		
		return Copy
	end
	if Type == AnalyticsActions.SwitchToExperienceInitialSelections then
		Copy = CryoModule.Dictionary.join(Copy, Data, ConstantsModule.AnalyticsExpeirenceInitialSelections)
		
		return Copy
	end
	if Type == AnalyticsActions.SwitchToPersonInitialSelections then
		Copy = CryoModule.Dictionary.join(Copy, Data, ConstantsModule.AnalyticsPersonInitialSelections)
	end
	return Copy
end