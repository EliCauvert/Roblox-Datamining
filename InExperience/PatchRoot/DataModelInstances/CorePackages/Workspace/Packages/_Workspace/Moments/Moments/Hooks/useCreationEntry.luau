-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local ReactModule = require(Parent.React)
local AppTabBarRoduxModule = require(Parent.AppTabBarRodux)
local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local MomentsCommonModule = require(Parent.MomentsCommon)
local SetTabBarVisibleFunction = AppTabBarRoduxModule.Actions.SetTabBarVisible
local Analytics = MomentsCommonModule.Analytics
local FunnelEventNames = Analytics.FunnelEventNames
local CreateGalleryCaptureSourceModule = require(Moments.Capture.createGalleryCaptureSource)
local IsStudioModule = require(Parent.MomentsCommon.isStudio)
local HasGalleryApiModule = require(Moments.Capture.hasGalleryApi)
local LogCreationEntryResolvedModule = require(Moments.Analytics.logCreationEntryResolved)
local FFlagMomentsCreationEntryOutcomeModule = require(Moments.Flags.FFlagMomentsCreationEntryOutcome)
local FFlagMomentsCreationGalleryExitAnalytics = MomentsCommonModule.Flags.FFlagMomentsCreationGalleryExitAnalytics

return function(p1)
	-- upvalues: ReactModule (copy), UseDispatchFunction (copy), IsStudioModule (copy), HasGalleryApiModule (copy), FFlagMomentsCreationEntryOutcomeModule (copy), Analytics (copy), FunnelEventNames (copy), LogCreationEntryResolvedModule (copy), CreateGalleryCaptureSourceModule (copy), FFlagMomentsCreationGalleryExitAnalytics (copy), SetTabBarVisibleFunction (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(false)
	local UseDispatchResult = UseDispatchFunction()
	local Enabled: boolean = p1 == nil or p1.manageTabBarVisibility ~= false
	local IsStudioModule1 = IsStudioModule()
	local HasGalleryApiModule1 = HasGalleryApiModule()
	local IsStudioModule1_1 = IsStudioModule1 or not HasGalleryApiModule1
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: FFlagMomentsCreationEntryOutcomeModule (upval), Analytics (upval), FunnelEventNames (upval), IsStudioModule1_1 (copy), UseStateResult2 (copy), LogCreationEntryResolvedModule (upval), UseRefResult1 (copy), UseRefResult (copy), CreateGalleryCaptureSourceModule (upval), UseStateResult2_1 (copy), FFlagMomentsCreationGalleryExitAnalytics (upval)
		local SessionId = if FFlagMomentsCreationEntryOutcomeModule then Analytics.SessionManager.getSessionId(FunnelEventNames.FunnelTypes.CreationFlow) else nil
		
		if IsStudioModule1_1 then
			UseStateResult2(true)
			
			if FFlagMomentsCreationEntryOutcomeModule then
				LogCreationEntryResolvedModule.log(LogCreationEntryResolvedModule.Outcome.GalleryUnavailable, SessionId)
			end
		elseif not UseRefResult1.current then
			UseRefResult1.current = true
			task.spawn(function()
				-- upvalues: UseRefResult (upval), CreateGalleryCaptureSourceModule (upval), UseRefResult1 (upval), UseStateResult2_1 (upval), UseStateResult2 (upval), FFlagMomentsCreationEntryOutcomeModule (upval), LogCreationEntryResolvedModule (upval), SessionId (copy), FFlagMomentsCreationGalleryExitAnalytics (upval)
				UseRefResult.current = CreateGalleryCaptureSourceModule(nil, function(p2, p3, p4, Total)
					-- upvalues: UseRefResult1 (upval), UseStateResult2_1 (upval), UseStateResult2 (upval), FFlagMomentsCreationEntryOutcomeModule (upval), LogCreationEntryResolvedModule (upval), SessionId (upval), FFlagMomentsCreationGalleryExitAnalytics (upval)
					UseRefResult1.current = false
					
					if p3 and #p2 == 0 then
						UseStateResult2_1(true)
					else
						UseStateResult2(true)
					end
					if FFlagMomentsCreationEntryOutcomeModule then
						LogCreationEntryResolvedModule.log(LogCreationEntryResolvedModule.resolveGalleryOutcome(p3, #p2, p4), SessionId, if FFlagMomentsCreationGalleryExitAnalytics and p3 and Total ~= nil then { eligible = #p2, total = Total } else nil)
					end
				end)
			end)
		else
			if FFlagMomentsCreationEntryOutcomeModule then
				LogCreationEntryResolvedModule.log(LogCreationEntryResolvedModule.Outcome.RequestInFlight, SessionId)
			end
		end
	end, { IsStudioModule1_1 })
	ReactModule.useEffect(function()
		-- upvalues: Enabled (copy), UseStateResult (copy), UseDispatchResult (copy), SetTabBarVisibleFunction (upval)
		if Enabled and UseStateResult then
			UseDispatchResult(SetTabBarVisibleFunction(false))
		end
		return function()
			-- upvalues: Enabled (upval), UseStateResult (upval), UseDispatchResult (upval), SetTabBarVisibleFunction (upval)
			if Enabled and UseStateResult then
				UseDispatchResult(SetTabBarVisibleFunction(true))
			end
		end
	end, { UseStateResult, UseDispatchResult, Enabled })
	
	return {
		isCreating = UseStateResult,
		showFtux = not IsStudioModule1_1 and UseStateResult1,
		captureSource = if IsStudioModule1_1 then nil else UseRefResult.current,
		onCreatePressed = UseResult,
		onExitCreation = ReactModule.useCallback(function()
			-- upvalues: UseRefResult (copy), UseStateResult2 (copy)
			UseRefResult.current = nil
			UseStateResult2(false)
		end, {}),
		onExitFtux = ReactModule.useCallback(function()
			-- upvalues: UseRefResult (copy), UseStateResult2_1 (copy)
			UseRefResult.current = nil
			UseStateResult2_1(false)
		end, {})
	}
end