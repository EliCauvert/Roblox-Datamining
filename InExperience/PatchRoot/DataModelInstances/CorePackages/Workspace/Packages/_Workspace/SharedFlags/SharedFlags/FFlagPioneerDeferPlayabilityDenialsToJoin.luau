-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local FFlagPioneerLeaveLogsOutModule = require(script.Parent.FFlagPioneerLeaveLogsOut)
local FFlagPioneerLeaveOnInExpFaeDownAgeModule = require(script.Parent.FFlagPioneerLeaveOnInExpFaeDownAge)
local FFlagPioneerBlockedViewForIneligibleUsersModule = require(script.Parent.FFlagPioneerBlockedViewForIneligibleUsers)
local FFlagEnablePioneerAgeRestrictedInterstitialModule = require(script.Parent.FFlagEnablePioneerAgeRestrictedInterstitial)
local FFlagPioneerPreLaunchPlayabilityCheckModule = require(script.Parent.FFlagPioneerPreLaunchPlayabilityCheck)
local FFlagPioneerRejoinAfterLeaveModule = require(script.Parent.FFlagPioneerRejoinAfterLeave)
local GetFFlagInExperienceContainerScreenSizeReducerModule = require(script.Parent.GetFFlagInExperienceContainerScreenSizeReducer)
local GetFFlagMoveAmpUpsellOffNavigateDownModule = require(script.Parent.GetFFlagMoveAmpUpsellOffNavigateDown)

return game:DefineFastFlag("PioneerDeferPlayabilityDenialsToJoin", false) and (FFlagPioneerPreLaunchPlayabilityCheckModule and (FFlagPioneerRejoinAfterLeaveModule and (FFlagPioneerLeaveLogsOutModule and (FFlagPioneerLeaveOnInExpFaeDownAgeModule and (FFlagPioneerBlockedViewForIneligibleUsersModule and (FFlagEnablePioneerAgeRestrictedInterstitialModule and (GetFFlagInExperienceContainerScreenSizeReducerModule() and GetFFlagMoveAmpUpsellOffNavigateDownModule())))))))