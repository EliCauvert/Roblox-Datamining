-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.0ms ]]

local TiltLoadingScreen = script:FindFirstAncestor("TiltLoadingScreen")
local Parent = TiltLoadingScreen.Parent
local Parent1 = Parent.Parent
local ReactModule = require(Parent1.React)
local FFlagLoadingScreenSharedUniverseId = require(Parent1.SharedFlags).FFlagLoadingScreenSharedUniverseId
local SignalsReactModule = require(Parent1.SignalsReact)
local ConstantsModule = require(TiltLoadingScreen.Constants)
local FFlagTiltLoadingScreenCompactLandscapeKeyartModule = require(Parent.Flags.FFlagTiltLoadingScreenCompactLandscapeKeyart)
local CreateTiltLoadingScreenModelModule = require(TiltLoadingScreen.Models.createTiltLoadingScreenModel)
local LoadingScreenTelemetryModule = require(Parent.LoadingScreenTelemetry)
local _ = require(TiltLoadingScreen.Types)

return function(p1, Vector, p2, GetJoiningUniverseId)
	-- upvalues: ReactModule (copy), CreateTiltLoadingScreenModelModule (copy), FFlagLoadingScreenSharedUniverseId (copy), SignalsReactModule (copy), LoadingScreenTelemetryModule (copy), ConstantsModule (copy), FFlagTiltLoadingScreenCompactLandscapeKeyartModule (copy)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: CreateTiltLoadingScreenModelModule (upval), p1 (copy), FFlagLoadingScreenSharedUniverseId (upval), GetJoiningUniverseId (copy), p2 (copy)
		return CreateTiltLoadingScreenModelModule(p1, if FFlagLoadingScreenSharedUniverseId and GetJoiningUniverseId then { getJoiningUniverseId = GetJoiningUniverseId } else nil, p2)
	end, { p1, p2, GetJoiningUniverseId })
	local UseSignalStateResult = SignalsReactModule.useSignalState(UseMemoResult.getAssetInfo)
	local UseSignalStateResult1: number = SignalsReactModule.useSignalState(UseMemoResult.getUniverseId)
	local UseSignalStateResult2 = SignalsReactModule.useSignalState(UseMemoResult.getFollowUserId)
	local UseSignalStateResult3 = SignalsReactModule.useSignalState(UseMemoResult.getIsAutoTranslated)
	local UseSignalStateResult4 = SignalsReactModule.useSignalState(UseMemoResult.getIsSubjectToChinaPolicies)
	local UseSignalStateResult5 = SignalsReactModule.useSignalState(UseMemoResult.getJoinState)
	local UseSignalStateResult6 = SignalsReactModule.useSignalState(UseMemoResult.getQueuePosition)
	local UseSignalStateResult7 = SignalsReactModule.useSignalState(UseMemoResult.getQueueTreatment)
	local UseSignalStateResult8 = SignalsReactModule.useSignalState(UseMemoResult.getServerStatusText)
	local UseRefResult = ReactModule.useRef(UseSignalStateResult3)
	local UseRefResult1 = ReactModule.useRef(false)
	ReactModule.useEffect(function()
		-- upvalues: UseMemoResult (copy)
		UseMemoResult.start()
		
		return UseMemoResult.destroy
	end, { UseMemoResult })
	UseRefResult.current = UseSignalStateResult3
	UseRefResult1.current = not (UseSignalStateResult1 <= 0)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult1 (copy), UseRefResult (copy), LoadingScreenTelemetryModule (upval)
		return function()
			-- upvalues: UseRefResult1 (upval), UseRefResult (upval), LoadingScreenTelemetryModule (upval)
			if UseRefResult1.current and UseRefResult.current == nil then
				LoadingScreenTelemetryModule.countPlayerLocalizationChoiceNotReady()
			end
		end
	end, {})
	local UseResult = ReactModule.useCallback(function(p3)
		-- upvalues: UseMemoResult (copy)
		UseMemoResult.logQueuedStateButtonClick("JoinNewServer", p3)
		UseMemoResult.launchExperience()
	end, { UseMemoResult })
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseMemoResult (copy)
		UseMemoResult.launchExperience()
	end, { UseMemoResult })
	local UseResult2 = ReactModule.useCallback(function(p3)
		-- upvalues: UseMemoResult (copy)
		UseMemoResult.logQueuedStateButtonClick("JoinTheLine", p3)
	end, { UseMemoResult })
	local UseResult3 = ReactModule.useCallback(function()
		-- upvalues: UseMemoResult (copy)
		UseMemoResult.showConnectionHealth()
	end, { UseMemoResult })
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: UseSignalStateResult (copy)
		return if UseSignalStateResult then {
			name = UseSignalStateResult.name or "",
			creator = UseSignalStateResult.creatorName or "",
			verified = UseSignalStateResult.creatorHasVerifiedBadge == true
		} else nil
	end, { UseSignalStateResult })
	local IsSmallestBelow = math.min(Vector.X, Vector.Y) <= ConstantsModule.MOBILE_BREAKPOINT
	
	return {
		isMobile = IsSmallestBelow,
		isCompactKeyart = FFlagTiltLoadingScreenCompactLandscapeKeyartModule and (IsSmallestBelow and Vector.Y < Vector.X),
		gameData = UseMemoResult1,
		thumbnailUrl = if UseSignalStateResult1 > 0 then string.format("rbxthumb://type=GameIcon&id=%d&w=256&h=256", UseSignalStateResult1) else "",
		isAutoTranslated = UseSignalStateResult3,
		statusPanel = {
			status = UseSignalStateResult5,
			statusText = UseSignalStateResult8,
			queuePosition = UseSignalStateResult6,
			queueTreatment = UseSignalStateResult7,
			followUserId = UseSignalStateResult2,
			isSubjectToChinaPolicies = UseSignalStateResult4,
			onAutoJoinNewServer = UseResult1,
			onJoinNewServer = UseResult,
			onJoinTheLine = UseResult2,
			onShowConnectionHealth = UseResult3
		}
	}
end