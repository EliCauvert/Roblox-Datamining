-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local GenericChallenges = script:FindFirstAncestor("GenericChallenges")
local Parent = GenericChallenges.Parent
local HttpService = game:GetService("HttpService")
local ReactModule = require(Parent.React)
local RoCaptchaChallengeViewModule = require(script.Parent.RoCaptchaChallengeView)
local RoCaptchaChallengeEventModule = require(script.Parent.RoCaptchaChallengeEvent)
local RoCaptchaChallengeContextModule = require(script.Parent.RoCaptchaChallengeContext)
local _ = require(GenericChallenges.Types.ChallengeMetadata)
local ExperienceService = require(Parent.ExperienceService).ExperienceService
local Default = require(Parent.LoggingProtocol).default

return function(p1)
	-- upvalues: ExperienceService (copy), Default (copy), ReactModule (copy), RoCaptchaChallengeEventModule (copy), RoCaptchaChallengeContextModule (copy), HttpService (copy), RoCaptchaChallengeViewModule (copy)
	local ExperienceService1 = p1.experienceService or ExperienceService
	local DesiredPlaceId = p1.desiredPlaceId or game.PlaceId
	local Logging = p1.logging or Default
	local ChallengeId = p1.challengeId
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: p1 (copy)
		local ChallengeMetadata = p1.challengeMetadata
		
		return if ChallengeMetadata then tonumber(ChallengeMetadata.challengePlaceId) else nil
	end, { p1.challengeMetadata })
	local UseRefResult = ReactModule.useRef(p1.onChallengeFailed)
	UseRefResult.current = p1.onChallengeFailed
	local UseRefResult1 = ReactModule.useRef(p1.onChallengeAbandoned)
	UseRefResult1.current = p1.onChallengeAbandoned
	local UseRefResult2 = ReactModule.useRef(p1.onChallengeLoaded)
	UseRefResult2.current = p1.onChallengeLoaded
	local UseResult = ReactModule.useCallback(function(Context)
		-- upvalues: Logging (copy), RoCaptchaChallengeEventModule (upval), ChallengeId (copy), UseMemoResult (copy)
		Logging:logRobloxTelemetryEvent(RoCaptchaChallengeEventModule, {}, {
			context = Context,
			challengeId = ChallengeId,
			challengePlaceId = UseMemoResult
		})
	end, { Logging, ChallengeId, UseMemoResult })
	ReactModule.useEffect(function()
		-- upvalues: UseResult (copy), RoCaptchaChallengeContextModule (upval), UseMemoResult (copy), UseRefResult2 (copy), UseRefResult (copy)
		UseResult(RoCaptchaChallengeContextModule.ChallengeInitialized)
		
		if UseMemoResult == nil then
			UseResult(RoCaptchaChallengeContextModule.ChallengeInvalidated)
			
			if UseRefResult2.current then
				UseRefResult2.current(false)
			end
			if UseRefResult.current then
				UseRefResult.current()
			end
		else
			UseResult(RoCaptchaChallengeContextModule.ChallengeDisplayed)
			
			if UseRefResult2.current then
				UseRefResult2.current(true)
			end
		end
	end, { UseResult, UseMemoResult })
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseResult (copy), RoCaptchaChallengeContextModule (upval), ExperienceService1 (copy), UseMemoResult (copy), HttpService (upval), ChallengeId (copy), DesiredPlaceId (copy)
		UseResult(RoCaptchaChallengeContextModule.ChallengeLaunched)
		ExperienceService1:LaunchExperience({
			placeId = UseMemoResult,
			launchData = HttpService:JSONEncode({
				challengeId = ChallengeId,
				desiredPlaceId = DesiredPlaceId
			})
		}, "RoCaptchaChallenge")
	end, {
		UseResult,
		ExperienceService1,
		ChallengeId,
		UseMemoResult,
		DesiredPlaceId
	})
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: UseResult (copy), RoCaptchaChallengeContextModule (upval), UseRefResult1 (copy)
		UseResult(RoCaptchaChallengeContextModule.ChallengeAbandoned)
		
		if UseRefResult1.current then
			UseRefResult1.current()
		end
	end, { UseResult })
	
	if UseMemoResult == nil then
		return nil
	else
		return ReactModule.createElement(RoCaptchaChallengeViewModule, {
			onJoin = UseResult1,
			onAbandon = UseResult2,
			waitForFrame = p1.waitForFrame
		})
	end
end