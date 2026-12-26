-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.8ms ]]

local ExperienceLoadingScript = script:FindFirstAncestor("ExperienceLoadingScript")
local Parent = ExperienceLoadingScript.Parent
local ExperienceService = game:GetService("ExperienceService")
local ReactModule = require(Parent.React)
local RoactUtilsModule = require(Parent.RoactUtils)
local UseSelectorFunction = RoactUtilsModule.Hooks.RoactRodux.useSelector
local UseDispatchFunction = RoactUtilsModule.Hooks.RoactRodux.useDispatch
local ResponsiveModule = require(Parent.Responsive)
local LoggingProtocolModule = require(Parent.LoggingProtocol)
local Game1 = require(Parent.MockableProxyServices).game
local GetGameProductInfoModule = require(ExperienceLoadingScript.Thunks.GetGameProductInfo)
local GetIsSubjectToChinaPoliciesModule = require(ExperienceLoadingScript.Thunks.GetIsSubjectToChinaPolicies)
local GetUniverseIdModule = require(ExperienceLoadingScript.Thunks.GetUniverseId)
local GetFFlagReportFirstExperienceCancelledModule = require(ExperienceLoadingScript.Flags.GetFFlagReportFirstExperienceCancelled)
local FFlagLoadingScreenControlMilestones = require(Parent.SharedFlags).FFlagLoadingScreenControlMilestones
local FFlagLoadingScreenRatingBadge = require(Parent.SharedFlags).FFlagLoadingScreenRatingBadge
local LoadingScreenMilestonesModule = require(Parent.ProgressLoading.LoadingScreenMilestones)
local QueueExperimentation = require(Parent.SocialExperiments).QueueExperimentation
local ProgressLoadingModule = require(Parent.ProgressLoading)
local LoadingScreenView = ProgressLoadingModule.LoadingScreenView
local PlaceLauncherState = ProgressLoadingModule.PlaceLauncherState
local CreateNetworking = ProgressLoadingModule.createNetworking

return function(p1)
	-- upvalues: UseSelectorFunction (copy), UseDispatchFunction (copy), ReactModule (copy), ResponsiveModule (copy), GetUniverseIdModule (copy), CreateNetworking (copy), GetGameProductInfoModule (copy), GetIsSubjectToChinaPoliciesModule (copy), FFlagLoadingScreenRatingBadge (copy), Game1 (copy), QueueExperimentation (copy), ExperienceService (copy), PlaceLauncherState (copy), LoadingScreenView (copy), FFlagLoadingScreenControlMilestones (copy), LoadingScreenMilestonesModule (copy), GetFFlagReportFirstExperienceCancelledModule (copy), LoggingProtocolModule (copy)
	local UseSelectorResult = UseSelectorFunction(function(p2)
		-- upvalues: p1 (copy)
		return p2.gameIds and p2.gameIds.placeId or p1.placeId
	end)
	local UseSelectorResult1 = UseSelectorFunction(function(p2)
		return p2.gameIds and p2.gameIds.universeId or 0
	end)
	local UseSelectorResult2 = UseSelectorFunction(function(p2)
		return p2.productInfo
	end)
	local UseSelectorResult3 = UseSelectorFunction(function(p2)
		return p2.isSubjectToChinaPolicies
	end)
	local UseDispatchResult = UseDispatchFunction()
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseRefResult = ReactModule.useRef(nil)
	UseRefResult.current = ResponsiveModule.usePreferredInput()
	ReactModule.useEffect(function()
		-- upvalues: UseDispatchResult (copy), GetUniverseIdModule (upval), CreateNetworking (upval), UseSelectorResult (copy), GetGameProductInfoModule (upval), GetIsSubjectToChinaPoliciesModule (upval)
		UseDispatchResult(GetUniverseIdModule(CreateNetworking, UseSelectorResult))
		UseDispatchResult(GetGameProductInfoModule(UseSelectorResult))
		UseDispatchResult(GetIsSubjectToChinaPoliciesModule())
	end, { UseSelectorResult, UseDispatchResult })
	local RatingDisplay = if FFlagLoadingScreenRatingBadge then p1.ratingDisplay else nil
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult2 (copy), Game1 (upval), RatingDisplay (copy)
		local function startFadeOut() --[[ Line: 66 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: UseStateResult2 (upval)
			UseStateResult2(true)
		end
		
		local LoadedConnection = Game1.Loaded:Connect(function()
			-- upvalues: RatingDisplay (upval), startFadeOut (copy), UseStateResult2 (upval)
			if RatingDisplay then
				RatingDisplay.requestDismiss(startFadeOut)
			else
				startFadeOut()
			end
		end)
		
		return function()
			-- upvalues: LoadedConnection (copy)
			LoadedConnection:Disconnect()
		end
	end, { RatingDisplay })
	ReactModule.useEffect(function()
		-- upvalues: QueueExperimentation (upval), ExperienceService (upval), UseSelectorResult (copy), PlaceLauncherState (upval)
		if not (QueueExperimentation.isInExperiment() and ExperienceService:GetFollowUserId() > 0 and UseSelectorResult > 0) then
			return
		elseif ExperienceService:GetPlaceJoinState() == PlaceLauncherState.Queued then
			QueueExperimentation.logExposure()
		else
			local PlaceJoinStateChangedConnection = ExperienceService.PlaceJoinStateChanged:Connect(function(Queued)
				-- upvalues: PlaceLauncherState (upval), QueueExperimentation (upval)
				if Queued == PlaceLauncherState.Queued then
					QueueExperimentation.logExposure()
				end
			end)
			
			return function()
				-- upvalues: PlaceJoinStateChangedConnection (copy)
				PlaceJoinStateChangedConnection:Disconnect()
			end
		end
	end, { UseSelectorResult })
	
	return ReactModule.createElement(LoadingScreenView, {
		manageRobloxGuiFocus = true,
		placeId = UseSelectorResult,
		universeId = UseSelectorResult1,
		productInfo = UseSelectorResult2,
		isSubjectToChinaPolicies = UseSelectorResult3,
		preferredInputRef = UseRefResult,
		shouldStartFadeOut = UseStateResult,
		milestones = if FFlagLoadingScreenControlMilestones then p1.milestones else nil,
		ratingDisplay = RatingDisplay,
		onCloseButtonActivated = function()
			-- upvalues: FFlagLoadingScreenControlMilestones (upval), p1 (copy), LoadingScreenMilestonesModule (upval), RatingDisplay (copy), GetFFlagReportFirstExperienceCancelledModule (upval), LoggingProtocolModule (upval), Game1 (upval)
			if FFlagLoadingScreenControlMilestones and p1.milestones then
				p1.milestones.abort(LoadingScreenMilestonesModule.AbortReason.Cancelled)
			end
			if RatingDisplay then
				RatingDisplay.controller.abort()
			end
			if GetFFlagReportFirstExperienceCancelledModule then
				LoggingProtocolModule.default:logEventOnce("first_experience_cancelled")
			end
			Game1:Shutdown()
		end,
		onGamepadCancel = function()
			-- upvalues: Game1 (upval), RatingDisplay (copy), UseStateResult (copy), FFlagLoadingScreenControlMilestones (upval), p1 (copy), LoadingScreenMilestonesModule (upval)
			if not Game1:IsLoaded() or RatingDisplay and not UseStateResult then
				if FFlagLoadingScreenControlMilestones and p1.milestones then
					p1.milestones.abort(LoadingScreenMilestonesModule.AbortReason.Cancelled)
				end
				if RatingDisplay then
					RatingDisplay.controller.abort()
				end
				Game1:Shutdown()
			end
		end
	})
end