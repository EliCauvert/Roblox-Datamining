local _ = script:FindFirstAncestor("RobloxAppHost").Parent

return {
	FFlagDebugEnableImpressionsVisualizer = game:DefineFastFlag("DebugEnableImpressionsVisualizer", false),
	FFlagDebugEnablePopForcePicker = game:DefineFastFlag("DebugEnablePopForcePicker", false),
	FFlagDebugForceEnableMoments = game:DefineFastFlag("DebugForceEnableMoments", false),
	FFlagDebugLuaArgCheck = game:DefineFastFlag("DebugLuaArgCheck", false),
	FFlagDebugPrintIntervalPerformanceTrackerResults = game:DefineFastFlag("DebugPrintIntervalPerformanceTrackerResults", false),
	FFlagDebugSquadLogsEnabled = game:DefineFastFlag("DebugSquadLogsEnabled", false),
	FFlagDebugTimeToInteractiveTracker = game:DefineFastFlag("DebugTimeToInteractiveTracker", false),
	FFlagDebugUnmuteLuaErrors = game:DefineFastFlag("DebugUnmuteLuaErrors", false),
	FFlagDebugVRModeInStudio = game:DefineFastFlag("DebugVRModeInStudio", false),
	FFlagDisableWebViewSupportInStudio = game:DefineFastFlag("DisableWebViewSupportInStudio", false),
	FStringDebugMomentsFeatureList = game:DefineFastString("DebugMomentsFeatureList", "")
}