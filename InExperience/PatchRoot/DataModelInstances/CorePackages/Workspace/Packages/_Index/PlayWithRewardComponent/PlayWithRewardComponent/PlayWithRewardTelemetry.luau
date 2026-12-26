-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.0ms ]]

local TelemetryService = game:GetService("TelemetryService")
local FFlagSduiPlayWithRewardRefactor = require(script:FindFirstAncestor("PlayWithRewardComponent").Parent.SharedFlags).FFlagSduiPlayWithRewardRefactor
local StandardizedFields = {
	Enum.TelemetryStandardizedField.AddOsInfo,
	Enum.TelemetryStandardizedField.AddSessionInfo
}
local StandardizedFields1 = { Enum.TelemetryStandardizedField.AddOsInfo }
local Data = {
	eventName = "PlayWithRewardAdRequested",
	description = "        This is fired when a Play with Reward ad is requested.\n    ",
	backends = { "EventIngest", "Points" },
	throttlingPercentage = game:DefineFastInt("PlayWithRewardAdRequestedTelemetryThrottleHundredthsPercent", 0),
	lastUpdated = { 26, 9, 28 }
}
local Data1 = {
	eventName = "PlayWithRewardAdReceived",
	description = "        This is fired when a Play with Reward ad is received.\n    ",
	backends = { "EventIngest", "Points" },
	throttlingPercentage = game:DefineFastInt("PlayWithRewardAdReceivedTelemetryThrottleHundredthsPercent", 0),
	lastUpdated = { 26, 9, 30 }
}
local Data2 = {
	eventName = "PlayWithRewardBannerShown",
	description = "        This is fired when a Play with Reward banner is shown on an EDP.\n    ",
	backends = { "EventIngest", "Points" },
	throttlingPercentage = game:DefineFastInt("PlayWithRewardBannerShownTelemetryThrottleHundredthsPercent", 0),
	lastUpdated = { 26, 4, 27 }
}
local Data3 = {
	eventName = "PlayWithRewardButtonClicked",
	description = "        This is fired when a Play with Reward button is clicked on an EDP.\n    ",
	backends = { "EventIngest", "Points" },
	throttlingPercentage = game:DefineFastInt("PlayWithRewardButtonClickedTelemetryThrottleHundredthsPercent", 0),
	lastUpdated = { 25, 9, 24 }
}
local Data4 = {
	eventName = "PlayWithRewardAdPlaybackAttempted",
	description = "        This is fired when a Play with Reward ad starts playing.\n    ",
	backends = { "EventIngest", "Points" },
	throttlingPercentage = game:DefineFastInt("PlayWithRewardAdPlaybackAttemptedTelemetryThrottleHundredthsPercent", 0),
	lastUpdated = { 25, 9, 24 }
}
local Data5 = {
	eventName = "PlayWithRewardAdPlaybackStopped",
	description = "        This is fired when a Play with Reward ad stops playing.\n    ",
	backends = { "EventIngest", "Points" },
	throttlingPercentage = game:DefineFastInt("PlayWithRewardAdPlaybackStoppedTelemetryThrottleHundredthsPercent", 0),
	lastUpdated = { 25, 9, 24 }
}
local Data6 = {
	eventName = "PlayWithRewardGameJoinInitiated",
	description = "        This is fired when a Play with Reward game join is initiated from an EDP.\n    ",
	backends = { "EventIngest", "Points" },
	throttlingPercentage = game:DefineFastInt("PlayWithRewardGameJoinInitiatedTelemetryThrottleHundredthsPercent", 0),
	lastUpdated = { 25, 9, 24 }
}
local Data7 = {
	eventName = "PlayWithRewardBlackoutCurtain",
	description = "        This is fired when the Play with Reward blackout curtain state changes (shown or hidden).\n    ",
	backends = { "EventIngest", "Points" },
	throttlingPercentage = game:DefineFastInt("PlayWithRewardBlackoutCurtainTelemetryThrottleHundredthsPercent", 0),
	lastUpdated = { 26, 4, 3 }
}
local Data8 = {
	eventName = "PlayWithRewardShimmerShown",
	description = "        This is fired when the Play with Reward shimmer is shown.\n    ",
	backends = { "EventIngest", "Points" },
	throttlingPercentage = game:DefineFastInt("PlayWithRewardShimmerShownTelemetryThrottleHundredthsPercent", 0),
	lastUpdated = { 26, 4, 28 }
}
local Data9 = {
	eventName = "PlayWithRewardCoachmark",
	description = "        This is fired when a Play with Reward coachmark is shown or dismissed on an EDP.\n    ",
	backends = { "EventIngest", "Points" },
	throttlingPercentage = game:DefineFastInt("PlayWithRewardCoachmarkTelemetryThrottleHundredthsPercent", 0),
	lastUpdated = { 26, 4, 21 }
}
local Config = {
	eventName = "PlayWithRewardAdRequestedCounter",
	description = "\t        Counter for PlayWithRewardAdRequested events.\n\t    ",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 25, 9, 24 }
}
local Config1 = {
	eventName = "PlayWithRewardAdReceivedCounter",
	description = "\t        Counter for PlayWithRewardAdReceived events with status.\n\t    ",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 25, 9, 24 }
}
local Config2 = {
	eventName = "PlayWithRewardBannerShownCounter",
	description = "\t        Counter for PlayWithRewardBannerShown events.\n\t    ",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 26, 4, 27 }
}
local Config3 = {
	eventName = "PlayWithRewardButtonClickedCounter",
	description = "\t        Counter for PlayWithRewardButtonClicked events.\n\t    ",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 25, 9, 24 }
}
local Config4 = {
	eventName = "PlayWithRewardAdPlaybackAttemptedCounter",
	description = "\t        Counter for PlayWithRewardAdPlaybackAttempted events.\n\t    ",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 25, 9, 24 }
}
local Config5 = {
	eventName = "PlayWithRewardAdPlaybackStoppedCounter",
	description = "\t        Counter for PlayWithRewardAdPlaybackStopped events with status.\n\t    ",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 25, 9, 24 }
}
local Config6 = {
	eventName = "PlayWithRewardGameJoinInitiatedCounter",
	description = "\t        Counter for PlayWithRewardGameJoinInitiated events.\n\t    ",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 25, 9, 24 }
}
local Config7 = {
	eventName = "PlayWithRewardCoachmarkCounter",
	description = "\t        Counter for PlayWithRewardCoachmark events, split by action.\n\t    ",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 26, 4, 21 }
}
local Config8 = {
	eventName = "PlayWithRewardAdReceivedSuccessfully",
	description = "\t        Stats for successful PlayWithRewardAdReceived events.\n\t    ",
	backends = { "RobloxTelemetryStat" },
	lastUpdated = { 25, 9, 24 }
}

local function getCoachmarkCustomFields(Action, PlayWithRewardFlowId, UniverseId, ProductId)
	return {
		action = Action,
		playWithRewardFlowId = PlayWithRewardFlowId,
		universeId = UniverseId,
		productId = ProductId
	}
end

return {
	logPlayWithRewardAdRequested = function(PlayWithRewardFlowId, UniverseId, p1)
		-- upvalues: FFlagSduiPlayWithRewardRefactor (copy), TelemetryService (copy), Data (copy), StandardizedFields (copy), Config (copy), StandardizedFields1 (copy)
		TelemetryService:LogEvent(Data, {
			standardizedFields = StandardizedFields,
			customFields = {
				playWithRewardFlowId = PlayWithRewardFlowId,
				universeId = UniverseId,
				experimentUiVariant = if FFlagSduiPlayWithRewardRefactor then p1 else nil
			}
		})
		TelemetryService:LogCounter(Config, {
			standardizedFields = StandardizedFields1,
			customFields = {}
		}, 1)
	end,
	logPlayWithRewardAdReceived = function(PlayWithRewardFlowId, UniverseId, IsSuccessful, AdAvailabilityResult, FetchLatencyMs, ProductId, p1)
		-- upvalues: FFlagSduiPlayWithRewardRefactor (copy), TelemetryService (copy), Data1 (copy), StandardizedFields (copy), Config1 (copy), StandardizedFields1 (copy), Config8 (copy)
		TelemetryService:LogEvent(Data1, {
			standardizedFields = StandardizedFields,
			customFields = {
				playWithRewardFlowId = PlayWithRewardFlowId,
				universeId = UniverseId,
				isSuccessful = IsSuccessful,
				adAvailabilityResult = AdAvailabilityResult,
				fetchLatencyMs = FetchLatencyMs,
				productId = ProductId,
				experimentUiVariant = if FFlagSduiPlayWithRewardRefactor then p1 else nil
			}
		})
		TelemetryService:LogCounter(Config1, {
			standardizedFields = StandardizedFields1,
			customFields = {
				isSuccessful = IsSuccessful,
				adAvailabilityResult = AdAvailabilityResult
			}
		}, 1)
		
		if IsSuccessful then
			TelemetryService:LogStat(Config8, {
				standardizedFields = StandardizedFields1,
				customFields = { adAvailabilityResult = AdAvailabilityResult }
			}, FetchLatencyMs)
		end
	end,
	logPlayWithRewardBannerShown = function(PlayWithRewardFlowId, UniverseId, ShowState, ProductId, ExperimentUiVariant)
		-- upvalues: TelemetryService (copy), Data2 (copy), StandardizedFields (copy), Config2 (copy), StandardizedFields1 (copy)
		TelemetryService:LogEvent(Data2, {
			standardizedFields = StandardizedFields,
			customFields = {
				playWithRewardFlowId = PlayWithRewardFlowId,
				universeId = UniverseId,
				showState = ShowState,
				productId = ProductId,
				experimentUiVariant = ExperimentUiVariant
			}
		})
		TelemetryService:LogCounter(Config2, {
			standardizedFields = StandardizedFields1,
			customFields = {}
		}, 1)
	end,
	logPlayWithRewardButtonClicked = function(PlayWithRewardFlowId, UniverseId, ProductId)
		-- upvalues: TelemetryService (copy), Data3 (copy), StandardizedFields (copy), Config3 (copy), StandardizedFields1 (copy)
		TelemetryService:LogEvent(Data3, {
			standardizedFields = StandardizedFields,
			customFields = {
				playWithRewardFlowId = PlayWithRewardFlowId,
				universeId = UniverseId,
				productId = ProductId
			}
		})
		TelemetryService:LogCounter(Config3, {
			standardizedFields = StandardizedFields1,
			customFields = {}
		}, 1)
	end,
	logPlayWithRewardAdPlaybackAttempted = function(PlayWithRewardFlowId, UniverseId, ProductId)
		-- upvalues: TelemetryService (copy), Data4 (copy), StandardizedFields (copy), Config4 (copy), StandardizedFields1 (copy)
		TelemetryService:LogEvent(Data4, {
			standardizedFields = StandardizedFields,
			customFields = {
				playWithRewardFlowId = PlayWithRewardFlowId,
				universeId = UniverseId,
				productId = ProductId
			}
		})
		TelemetryService:LogCounter(Config4, {
			standardizedFields = StandardizedFields1,
			customFields = {}
		}, 1)
	end,
	logPlayWithRewardAdPlaybackStopped = function(PlayWithRewardFlowId, UniverseId, AdPlaybackStatus, ProductId)
		-- upvalues: TelemetryService (copy), Data5 (copy), StandardizedFields (copy), Config5 (copy), StandardizedFields1 (copy)
		TelemetryService:LogEvent(Data5, {
			standardizedFields = StandardizedFields,
			customFields = {
				playWithRewardFlowId = PlayWithRewardFlowId,
				universeId = UniverseId,
				adPlaybackStatus = AdPlaybackStatus,
				productId = ProductId
			}
		})
		TelemetryService:LogCounter(Config5, {
			standardizedFields = StandardizedFields1,
			customFields = { adPlaybackStatus = AdPlaybackStatus }
		}, 1)
	end,
	logPlayWithRewardGameJoinInitiated = function(PlayWithRewardFlowId, UniverseId, ProductId)
		-- upvalues: TelemetryService (copy), Data6 (copy), StandardizedFields (copy), Config6 (copy), StandardizedFields1 (copy)
		TelemetryService:LogEvent(Data6, {
			standardizedFields = StandardizedFields,
			customFields = {
				playWithRewardFlowId = PlayWithRewardFlowId,
				universeId = UniverseId,
				productId = ProductId
			}
		})
		TelemetryService:LogCounter(Config6, {
			standardizedFields = StandardizedFields1,
			customFields = {}
		}, 1)
	end,
	logPlayWithRewardBlackoutCurtainAction = function(PlayWithRewardFlowId, UniverseId, Action, ProductId)
		-- upvalues: TelemetryService (copy), Data7 (copy), StandardizedFields (copy)
		TelemetryService:LogEvent(Data7, {
			standardizedFields = StandardizedFields,
			customFields = {
				playWithRewardFlowId = PlayWithRewardFlowId,
				universeId = UniverseId,
				action = Action,
				productId = ProductId
			}
		})
	end,
	logPlayWithRewardShimmerShown = function(PlayWithRewardFlowId, UniverseId)
		-- upvalues: TelemetryService (copy), Data8 (copy), StandardizedFields (copy)
		TelemetryService:LogEvent(Data8, {
			standardizedFields = StandardizedFields,
			customFields = {
				playWithRewardFlowId = PlayWithRewardFlowId,
				universeId = UniverseId
			}
		})
	end,
	logPlayWithRewardCoachmark = function(Action, PlayWithRewardFlowId, UniverseId, ProductId)
		-- upvalues: TelemetryService (copy), Data9 (copy), StandardizedFields (copy), Config7 (copy), StandardizedFields1 (copy)
		TelemetryService:LogEvent(Data9, {
			standardizedFields = StandardizedFields,
			customFields = {
				action = Action,
				playWithRewardFlowId = PlayWithRewardFlowId,
				universeId = UniverseId,
				productId = ProductId
			}
		})
		TelemetryService:LogCounter(Config7, {
			standardizedFields = StandardizedFields1,
			customFields = { action = Action }
		}, 1)
	end
}