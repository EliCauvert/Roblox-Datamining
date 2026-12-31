local ExperienceLoadingScript = script:FindFirstAncestor("ExperienceLoadingScript")
local Parent = ExperienceLoadingScript.Parent
local ColorMode = require(Parent.Foundation).Enums.ColorMode
local Players = require(Parent.MockableProxyServices).Players
local ReplicatedFirst = require(Parent.MockableProxyServices).ReplicatedFirst
local RunService = require(Parent.MockableProxyServices).RunService
local VRService = require(Parent.MockableProxyServices).VRService
local SplashScreenManager = require(Parent.SplashScreenManager).SplashScreenManager
local IsVRAppBuildFunction = require(Parent.AppCommonLib).IsVRAppBuild
local LoadingScreenMilestonesModule = require(Parent.ProgressLoading.LoadingScreenMilestones)
local AbortReason = LoadingScreenMilestonesModule.AbortReason
local FFlagLoadingScreenMilestones = require(Parent.SharedFlags).FFlagLoadingScreenMilestones
local FFlagLoadingScreenControlMilestones = require(Parent.SharedFlags).FFlagLoadingScreenControlMilestones
local FFlagTiltLoadingScreenEnterExitHold = require(Parent.SharedFlags).FFlagTiltLoadingScreenEnterExitHold
local FFlagTiltLoadingScreenDismissOnLoaded = require(Parent.SharedFlags).FFlagTiltLoadingScreenDismissOnLoaded
local IsTiltLoadingScreenEnabledFunction = require(Parent.ProgressLoading).isTiltLoadingScreenEnabled
local FFlagLoadingScreenSharedUniverseId = require(Parent.SharedFlags).FFlagLoadingScreenSharedUniverseId
local FFlagLoadingScreenRatingBadge = require(Parent.SharedFlags).FFlagLoadingScreenRatingBadge
local CreateJoiningUniverseIdModule = require(Parent.ProgressLoading.createJoiningUniverseId)
local CreateRatingDisplayModule = require(Parent.ProgressLoading.createRatingDisplay)
local CreateRatingDisplayControllerModule = require(Parent.ProgressLoading.createRatingDisplayController)
local _ = require(Parent.ProgressLoading.RatingDisplayTypes)
local SignalsModule = require(Parent.Signals)
local FFlagGameJoinRatingDisplayControllerModule = require(Parent.ProgressLoading.FFlagGameJoinRatingDisplayController)
local FFlagExperienceGuidelinesRatingDisplayStoreModule = require(Parent.DataHydration.FFlagExperienceGuidelinesRatingDisplayStore)
local CoreGui = game:GetService("CoreGui")
local Game1 = require(Parent.MockableProxyServices).game
local WaitProxyFunction = require(Parent.MockableProxyServices).waitProxy
local SettingsProxyFunction = require(Parent.MockableProxyServices).settingsProxy
game:DefineFastInt("FPSAwareSplashScreenTimeout", 30)
local UIBloxModule = require(Parent.UIBlox)
UIBloxModule.init(require(Parent.CoreScriptsInitializer).UIBloxInGameConfig)
local Constants = UIBloxModule.App.Style.Constants
local UiModeStyleProvider = require(Parent.Style).UiModeStyleProvider
local CreateFunction = require(Parent.AppCommonLib).Create
local LoadingScreenModule = require(ExperienceLoadingScript.LoadingScreen)
local LoadingScreenReducerModule = require(ExperienceLoadingScript.Reducers.LoadingScreenReducer)
local LoggingProtocolModule = require(Parent.LoggingProtocol)
local ConstantsModule = require(Parent.ProgressLoading.Constants)
local T = if FFlagLoadingScreenRatingBadge then {} else nil

local function GenerateDevGUIBlackoutCurtain()
	-- upvalues: CreateFunction (copy), CoreGui (copy)
	local Parent = CreateFunction("ScreenGui")({
		Name = "DevGUIBlackoutCurtain",
		DisplayOrder = 8,
		IgnoreGuiInset = true
	})
	CreateFunction("Frame")({
		Name = "BlackFrame",
		BackgroundTransparency = 0,
		Active = true,
		BackgroundColor3 = Color3.fromRGB(0, 0, 0),
		Size = UDim2.fromScale(10, 10),
		Position = UDim2.fromOffset(0, 0),
		Parent = Parent
	})
	Parent.Parent = CoreGui
	
	return Parent
end

local function mountTiltLoadingScreen(PlaceId, Callback, StartResult, GetJoiningUniverseId, p1)
	-- upvalues: Parent (copy), CoreGui (copy), FFlagLoadingScreenMilestones (copy), AbortReason (copy), FFlagLoadingScreenRatingBadge (copy), Game1 (copy), LoggingProtocolModule (copy), FFlagTiltLoadingScreenDismissOnLoaded (copy)
	local RobloxLoadingGUI = Instance.new("Folder")
	RobloxLoadingGUI.Name = "RobloxLoadingGUI"
	RobloxLoadingGUI.Parent = CoreGui
	local Root = require(Parent.ReactRoblox).createRoot(RobloxLoadingGUI)
	local Flag = false
	
	local function unmount()
		-- upvalues: FFlagLoadingScreenMilestones (upval), StartResult (copy), AbortReason (upval), Root (copy), RobloxLoadingGUI (copy)
		if FFlagLoadingScreenMilestones and StartResult then
			StartResult.abort(AbortReason.Unmounted)
		end
		Root:unmount()
		RobloxLoadingGUI:Destroy()
	end
	
	Root:render(require(Parent.React).createElement(require(Parent.ProgressLoading).TiltLoadingScreen, {
		milestones = if FFlagLoadingScreenMilestones then StartResult else nil,
		placeId = PlaceId,
		getJoiningUniverseId = GetJoiningUniverseId,
		ratingDisplay = if FFlagLoadingScreenRatingBadge then p1 else nil,
		onCancel = function(p2, p3)
			-- upvalues: FFlagLoadingScreenRatingBadge (upval), p1 (copy), Flag (ref), Game1 (upval), FFlagLoadingScreenMilestones (upval), StartResult (copy), AbortReason (upval), LoggingProtocolModule (upval)
			local Inverted: boolean = FFlagLoadingScreenRatingBadge and (p1 ~= nil and not p1.controller.getCanDismiss(false))
			
			if Flag or p3 and Game1:IsLoaded() and not Inverted then return end
			Flag = true
			
			if FFlagLoadingScreenMilestones and StartResult then
				StartResult.abort(AbortReason.Cancelled)
			end
			if FFlagLoadingScreenRatingBadge and p1 then
				p1.controller.abort()
			end
			if p2 then
				LoggingProtocolModule.default:logEventOnce("first_experience_cancelled")
			end
			Game1:Shutdown()
		end,
		onDismissComplete = function()
			-- upvalues: FFlagTiltLoadingScreenDismissOnLoaded (upval), Callback (copy), FFlagLoadingScreenMilestones (upval), StartResult (copy), AbortReason (upval), Root (copy), RobloxLoadingGUI (copy), LoggingProtocolModule (upval)
			if FFlagTiltLoadingScreenDismissOnLoaded then
				Callback()
				
				return
			end
			if FFlagLoadingScreenMilestones and StartResult then
				StartResult.complete()
			end
			if FFlagLoadingScreenMilestones and StartResult then
				StartResult.abort(AbortReason.Unmounted)
			end
			Root:unmount()
			RobloxLoadingGUI:Destroy()
			Callback()
			LoggingProtocolModule.default:logEventOnce("first_experience_interactive")
		end
	}))
	
	return unmount
end

local _ = nil

local function v36(PlaceId, p1, p2, Enabled)
	-- upvalues: FFlagLoadingScreenSharedUniverseId (copy), VRService (copy), IsVRAppBuildFunction (copy), CreateJoiningUniverseIdModule (copy), FFlagGameJoinRatingDisplayControllerModule (copy), FFlagExperienceGuidelinesRatingDisplayStoreModule (copy), CreateRatingDisplayControllerModule (copy), FFlagLoadingScreenRatingBadge (copy), CreateRatingDisplayModule (copy), ConstantsModule (copy), T (copy), SignalsModule (copy), GenerateDevGUIBlackoutCurtain (copy), Parent (copy), LoadingScreenReducerModule (copy), LoadingScreenModule (copy), FFlagLoadingScreenControlMilestones (copy), UiModeStyleProvider (copy), ColorMode (copy), Constants (copy), CoreGui (copy), RunService (copy), FFlagTiltLoadingScreenDismissOnLoaded (copy), WaitProxyFunction (copy), LoadingScreenMilestonesModule (copy), SplashScreenManager (copy), ExperienceLoadingScript (copy), Players (copy), Game1 (copy), IsTiltLoadingScreenEnabledFunction (copy), ReplicatedFirst (copy), LoggingProtocolModule (copy), FFlagLoadingScreenMilestones (copy), FFlagTiltLoadingScreenEnterExitHold (copy), mountTiltLoadingScreen (copy), AbortReason (copy), v36 (ref), SettingsProxyFunction (copy)
	local JoiningUniverseIdModule = if FFlagLoadingScreenSharedUniverseId and not VRService.VREnabled and not IsVRAppBuildFunction() then CreateJoiningUniverseIdModule(PlaceId, p2) else nil
	local Controller = nil
	
	local function _()
		-- upvalues: Controller (ref), JoiningUniverseIdModule (ref)
		if Controller then
			Controller.destroy()
			Controller = nil
		end
		if JoiningUniverseIdModule then
			JoiningUniverseIdModule.destroy()
			JoiningUniverseIdModule = nil
		end
	end
	
	if FFlagGameJoinRatingDisplayControllerModule and FFlagExperienceGuidelinesRatingDisplayStoreModule and JoiningUniverseIdModule then
		Controller = CreateRatingDisplayControllerModule({
			showedMaturityRating = Enabled == true,
			getUniverseId = JoiningUniverseIdModule.getUniverseId
		})
	end
	local RatingDisplayModule = if FFlagLoadingScreenRatingBadge and Controller then CreateRatingDisplayModule({
		controller = Controller,
		displayOrder = ConstantsModule.RATING_DISPLAY_ORDER
	}) else nil
	local Effect: (() -> ())? = nil
	
	local function destroyRatingDisplay(p3)
		-- upvalues: RatingDisplayModule (ref), Controller (ref), T (upval), Effect (ref), JoiningUniverseIdModule (ref), SignalsModule (upval)
		local RatingDisplay = RatingDisplayModule
		RatingDisplayModule = nil
		
		if not RatingDisplay then return end
		Controller = nil
		local v1 = nil
		
		local function destroy()
			-- upvalues: T (upval), destroy (copy), Effect (upval), p3 (copy), RatingDisplay (copy), v1 (ref)
			if T then
				T[destroy] = nil
			end
			if Effect then
				Effect()
				Effect = nil
			end
			if p3 then
				RatingDisplay.controller.abort()
			else
				RatingDisplay.controller.destroy()
			end
			RatingDisplay.destroy()
			
			if v1 then
				v1.destroy()
			end
		end
		
		local function _(p4): boolean
			return p4 == "WaitingForPresentation" or p4 == "Displaying"
		end
		
		if not p3 then
			local Phase = RatingDisplay.controller.getPhase(false)
			
			if Phase == "WaitingForPresentation" or Phase == "Displaying" then
				v1 = JoiningUniverseIdModule
				JoiningUniverseIdModule = nil
				
				if T then
					T[destroy] = true
				end
				Effect = SignalsModule.createEffect(function(p4)
					-- upvalues: RatingDisplay (copy), destroy (copy)
					local Phase = RatingDisplay.controller.getPhase(p4)
					
					if Phase ~= "WaitingForPresentation" and Phase ~= "Displaying" then
						task.spawn(destroy)
					end
				end)
				
				return
			end
		end
		destroy()
	end
	
	local Flag = true
	local Flag1 = false
	local Flag2 = false
	local Callback1 = nil
	local v1 = nil
	local Callback: (() -> ())? = nil
	local Flag3 = false
	local StartResult = nil
	local DevGUIBlackoutCurtain = GenerateDevGUIBlackoutCurtain()
	local RoactModule = nil
	
	local _ = function()
		-- upvalues: DevGUIBlackoutCurtain (ref)
		if DevGUIBlackoutCurtain then
			DevGUIBlackoutCurtain.Enabled = false
			DevGUIBlackoutCurtain:Destroy()
			DevGUIBlackoutCurtain = nil
		end
	end
	
	local function v58(PlaceId)
		-- upvalues: RoactModule (ref), Parent (upval), LoadingScreenReducerModule (upval), LoadingScreenModule (upval), FFlagLoadingScreenControlMilestones (upval), StartResult (ref), RatingDisplayModule (ref), UiModeStyleProvider (upval), ColorMode (upval), Constants (upval), CoreGui (upval), RunService (upval), DevGUIBlackoutCurtain (ref)
		RoactModule = require(Parent.Roact)
		local RoduxModule = require(Parent.Rodux)
		local RobloxLoadingGUI = RoactModule.mount(RoactModule.createElement("Folder", nil, (RoactModule.createElement(require(Parent.RoactRodux).StoreProvider, {
			store = RoduxModule.Store.new(LoadingScreenReducerModule, {}, { RoduxModule.thunkMiddleware })
		}, {
			RoactModule.createElement(UiModeStyleProvider, {
				style = {
					themeName = ColorMode.Dark,
					fontName = Constants.FontName.Gotham
				}
			}, {
				loadingScreenUI = RoactModule.createElement(LoadingScreenModule, {
					placeId = PlaceId,
					milestones = if FFlagLoadingScreenControlMilestones then StartResult else nil,
					ratingDisplay = RatingDisplayModule
				})
			})
		}))), CoreGui, "RobloxLoadingGUI")
		RunService.Heartbeat:Wait()
		DevGUIBlackoutCurtain.Enabled = false
		
		return RobloxLoadingGUI
	end
	
	local function v59()
		-- upvalues: FFlagTiltLoadingScreenDismissOnLoaded (upval), Callback (ref), RoactModule (ref), WaitProxyFunction (upval), v1 (ref), FFlagLoadingScreenControlMilestones (upval), StartResult (ref), LoadingScreenMilestonesModule (upval)
		if FFlagTiltLoadingScreenDismissOnLoaded and Callback then
			Callback()
			Callback = nil
			
			return
		end
		if RoactModule then
			WaitProxyFunction(0.6)
			
			if v1 ~= nil then
				if FFlagLoadingScreenControlMilestones and StartResult then
					StartResult.record(LoadingScreenMilestonesModule.Milestone.ScreenHidden)
					StartResult.complete()
				end
				RoactModule.unmount(v1)
				v1 = nil
			end
		end
	end
	
	local function v60(p3: number)
		-- upvalues: Flag (ref), v59 (copy), SplashScreenManager (upval), Callback1 (ref), DevGUIBlackoutCurtain (ref), ExperienceLoadingScript (upval)
		Flag = false
		v59()
		SplashScreenManager.initialize(p3 / 2, game:GetFastInt("FPSAwareSplashScreenTimeout"), p3)
		SplashScreenManager.addStatusChangeListener(function(p4)
			-- upvalues: Flag (upval), Callback1 (upval)
			Flag = p4
			
			if Flag and Callback1 then
				Callback1()
			end
		end)
		DevGUIBlackoutCurtain.Enabled = true
		require(ExperienceLoadingScript.LoadingScreen3D).Parent = DevGUIBlackoutCurtain
	end
	
	local _ = function()
		-- upvalues: Players (upval)
		if Players.CharacterAutoLoads then
			local LocalPlayer = Players.LocalPlayer
			
			if not LocalPlayer then
				Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
				LocalPlayer = Players.LocalPlayer
			end
			if not LocalPlayer.Character then
				LocalPlayer.CharacterAdded:Wait()
			end
		end
	end
	
	local function Callback2()
		-- upvalues: Game1 (upval), FFlagLoadingScreenControlMilestones (upval), StartResult (ref), LoadingScreenMilestonesModule (upval), FFlagLoadingScreenRatingBadge (upval), RatingDisplayModule (ref), Players (upval), Flag1 (ref), Callback1 (ref)
		if Game1:IsLoaded() then
			if FFlagLoadingScreenControlMilestones and StartResult then
				StartResult.dismissRequested(LoadingScreenMilestonesModule.DismissSource.NormalReady)
			end
			if FFlagLoadingScreenRatingBadge and RatingDisplayModule then
				RatingDisplayModule.controller.setLoadingReady()
			end
			if Players.CharacterAutoLoads then
				local LocalPlayer = Players.LocalPlayer
				
				if not LocalPlayer then
					Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
					LocalPlayer = Players.LocalPlayer
				end
				if not LocalPlayer.Character then
					LocalPlayer.CharacterAdded:Wait()
				end
			end
			Flag1 = true
			
			if Callback1 then
				Callback1()
				
				return
			end
		else
			local Connection = nil
			Connection = Game1.Loaded:Connect(function()
				-- upvalues: Connection (ref), FFlagLoadingScreenControlMilestones (upval), StartResult (upval), LoadingScreenMilestonesModule (upval), FFlagLoadingScreenRatingBadge (upval), RatingDisplayModule (upval), Players (upval), Flag1 (upval), Callback1 (upval)
				Connection:Disconnect()
				Connection = nil
				
				if FFlagLoadingScreenControlMilestones and StartResult then
					StartResult.dismissRequested(LoadingScreenMilestonesModule.DismissSource.NormalReady)
				end
				if FFlagLoadingScreenRatingBadge and RatingDisplayModule then
					RatingDisplayModule.controller.setLoadingReady()
				end
				if Players.CharacterAutoLoads then
					local LocalPlayer = Players.LocalPlayer
					
					if not LocalPlayer then
						Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
						LocalPlayer = Players.LocalPlayer
					end
					if not LocalPlayer.Character then
						LocalPlayer.CharacterAdded:Wait()
					end
				end
				Flag1 = true
				
				if Callback1 then
					Callback1()
				end
			end)
		end
	end
	
	if VRService.VREnabled or IsVRAppBuildFunction() then
		v60(p1)
	elseif IsTiltLoadingScreenEnabledFunction() then
		if ReplicatedFirst:IsDefaultLoadingGuiRemoved() then
			if FFlagLoadingScreenRatingBadge then
				local RatingDisplay = RatingDisplayModule
				RatingDisplayModule = nil
				
				if RatingDisplay then
					Controller = nil
					local v2 = nil
					local v3 = true
					
					local function destroy()
						-- upvalues: T (upval), destroy (copy), Effect (ref), v3 (copy), RatingDisplay (copy), v2 (ref)
						if T then
							T[destroy] = nil
						end
						if Effect then
							Effect()
							Effect = nil
						end
						if v3 then
							RatingDisplay.controller.abort()
						else
							RatingDisplay.controller.destroy()
						end
						RatingDisplay.destroy()
						
						if v2 then
							v2.destroy()
						end
					end
					
					local _ = function(p3): boolean
						return p3 == "WaitingForPresentation" or p3 == "Displaying"
					end
					
					destroy()
				end
			end
			if FFlagLoadingScreenSharedUniverseId then
				if Controller then
					Controller.destroy()
					Controller = nil
				end
				if JoiningUniverseIdModule then
					JoiningUniverseIdModule.destroy()
					JoiningUniverseIdModule = nil
				end
			end
			if DevGUIBlackoutCurtain then
				DevGUIBlackoutCurtain.Enabled = false
				DevGUIBlackoutCurtain:Destroy()
				DevGUIBlackoutCurtain = nil
			end
			ReplicatedFirst:SetDefaultLoadingGuiRemoved()
			LoggingProtocolModule.default:logEventOnce("first_experience_interactive")
			
			return
		else
			local Connection = nil
			local Flag5 = true
			
			local _ = function()
				-- upvalues: Flag5 (ref), Connection (ref), DevGUIBlackoutCurtain (ref)
				Flag5 = false
				
				if Connection then
					Connection:Disconnect()
					Connection = nil
				end
				if DevGUIBlackoutCurtain then
					DevGUIBlackoutCurtain.Enabled = false
					DevGUIBlackoutCurtain:Destroy()
					DevGUIBlackoutCurtain = nil
				end
			end
			
			local StartResult1 = if FFlagLoadingScreenMilestones then LoadingScreenMilestonesModule.start({
				page = LoadingScreenMilestonesModule.Page.TiltLoadingScreen,
				holdEnabled = FFlagTiltLoadingScreenEnterExitHold,
				reducedMotion = UserSettings():GetService("UserGameSettings").ReducedMotion
			}) else nil
			local MountTiltLoadingScreenResult = mountTiltLoadingScreen(PlaceId, function()
				-- upvalues: FFlagTiltLoadingScreenDismissOnLoaded (upval), Flag3 (ref), Callback1 (ref), Flag5 (ref), Connection (ref), DevGUIBlackoutCurtain (ref), FFlagLoadingScreenRatingBadge (upval), destroyRatingDisplay (copy)
				if FFlagTiltLoadingScreenDismissOnLoaded then
					Flag3 = true
					
					if Callback1 then
						Callback1()
						
						return
					end
				else
					Flag5 = false
					
					if Connection then
						Connection:Disconnect()
						Connection = nil
					end
					if DevGUIBlackoutCurtain then
						DevGUIBlackoutCurtain.Enabled = false
						DevGUIBlackoutCurtain:Destroy()
						DevGUIBlackoutCurtain = nil
					end
					if FFlagLoadingScreenRatingBadge then
						destroyRatingDisplay(false)
					end
				end
			end, StartResult1, if FFlagLoadingScreenSharedUniverseId and JoiningUniverseIdModule then JoiningUniverseIdModule.getUniverseId else nil, if FFlagLoadingScreenRatingBadge then RatingDisplayModule else nil)
			
			if FFlagTiltLoadingScreenDismissOnLoaded then
				Callback = function()
					-- upvalues: FFlagLoadingScreenMilestones (upval), StartResult1 (ref), MountTiltLoadingScreenResult (copy), Flag5 (ref), Connection (ref), DevGUIBlackoutCurtain (ref)
					if FFlagLoadingScreenMilestones and StartResult1 then
						StartResult1.complete()
					end
					MountTiltLoadingScreenResult()
					Flag5 = false
					
					if Connection then
						Connection:Disconnect()
						Connection = nil
					end
					if DevGUIBlackoutCurtain then
						DevGUIBlackoutCurtain.Enabled = false
						DevGUIBlackoutCurtain:Destroy()
						DevGUIBlackoutCurtain = nil
					end
				end
			end
			local function transitionToVR()
				-- upvalues: Flag5 (ref), FFlagLoadingScreenMilestones (upval), StartResult1 (ref), AbortReason (upval), FFlagLoadingScreenRatingBadge (upval), RatingDisplayModule (ref), Controller (ref), T (upval), Effect (ref), Connection (ref), DevGUIBlackoutCurtain (ref), MountTiltLoadingScreenResult (copy), FFlagLoadingScreenSharedUniverseId (upval), JoiningUniverseIdModule (ref), FFlagTiltLoadingScreenDismissOnLoaded (upval), Callback (ref), Callback1 (ref), v36 (upval), PlaceId (copy), p1 (copy)
				if not Flag5 then return end
				if FFlagLoadingScreenMilestones and StartResult1 then
					StartResult1.abort(AbortReason.VRHandoff)
				end
				if FFlagLoadingScreenRatingBadge then
					local RatingDisplay = RatingDisplayModule
					RatingDisplayModule = nil
					
					if RatingDisplay then
						Controller = nil
						local v4 = nil
						local v5 = true
						
						local function destroy()
							-- upvalues: T (upval), destroy (copy), Effect (upval), v5 (copy), RatingDisplay (copy), v4 (ref)
							if T then
								T[destroy] = nil
							end
							if Effect then
								Effect()
								Effect = nil
							end
							if v5 then
								RatingDisplay.controller.abort()
							else
								RatingDisplay.controller.destroy()
							end
							RatingDisplay.destroy()
							
							if v4 then
								v4.destroy()
							end
						end
						
						local function _(p3): boolean
							return p3 == "WaitingForPresentation" or p3 == "Displaying"
						end
						
						destroy()
					end
				end
				Flag5 = false
				
				if Connection then
					Connection:Disconnect()
					Connection = nil
				end
				if DevGUIBlackoutCurtain then
					DevGUIBlackoutCurtain.Enabled = false
					DevGUIBlackoutCurtain:Destroy()
					DevGUIBlackoutCurtain = nil
				end
				MountTiltLoadingScreenResult()
				
				if FFlagLoadingScreenSharedUniverseId then
					if Controller then
						Controller.destroy()
						Controller = nil
					end
					if JoiningUniverseIdModule then
						JoiningUniverseIdModule.destroy()
						JoiningUniverseIdModule = nil
					end
				end
				if FFlagTiltLoadingScreenDismissOnLoaded then
					Callback = nil
					Callback1 = nil
				end
				v36(PlaceId, p1)
			end
			
			Connection = VRService:GetPropertyChangedSignal("VREnabled"):Connect(function()
				-- upvalues: VRService (upval), transitionToVR (copy)
				if VRService.VREnabled then
					transitionToVR()
				end
			end)
			
			if VRService.VREnabled then
				transitionToVR()
			end
			if Flag5 then
				RunService.Heartbeat:Wait()
				
				if Flag5 then
					DevGUIBlackoutCurtain.Enabled = false
				end
			end
			if not FFlagTiltLoadingScreenDismissOnLoaded or not Flag5 then return end
		end
	else
		VRService:GetPropertyChangedSignal("VREnabled"):Connect(function()
			-- upvalues: VRService (upval), FFlagLoadingScreenControlMilestones (upval), StartResult (ref), AbortReason (upval), FFlagLoadingScreenRatingBadge (upval), RatingDisplayModule (ref), Controller (ref), T (upval), Effect (ref), v60 (copy), p1 (copy)
			if VRService.VREnabled then
				if FFlagLoadingScreenControlMilestones and StartResult then
					StartResult.abort(AbortReason.VRHandoff)
				end
				if FFlagLoadingScreenRatingBadge then
					local RatingDisplay = RatingDisplayModule
					RatingDisplayModule = nil
					
					if RatingDisplay then
						Controller = nil
						local v4 = nil
						local v5 = true
						
						local function destroy()
							-- upvalues: T (upval), destroy (copy), Effect (upval), v5 (copy), RatingDisplay (copy), v4 (ref)
							if T then
								T[destroy] = nil
							end
							if Effect then
								Effect()
								Effect = nil
							end
							if v5 then
								RatingDisplay.controller.abort()
							else
								RatingDisplay.controller.destroy()
							end
							RatingDisplay.destroy()
							
							if v4 then
								v4.destroy()
							end
						end
						
						local function _(p3): boolean
							return p3 == "WaitingForPresentation" or p3 == "Displaying"
						end
						
						destroy()
					end
				end
				v60(p1)
			end
		end)
		
		if FFlagLoadingScreenControlMilestones and not ReplicatedFirst:IsDefaultLoadingGuiRemoved() then
			StartResult = LoadingScreenMilestonesModule.start({
				holdEnabled = false,
				page = LoadingScreenMilestonesModule.Page.LoadingScreenView,
				reducedMotion = UserSettings():GetService("UserGameSettings").ReducedMotion
			})
		end
		v1 = v58(PlaceId)
	end
	local Flag4 = false
	
	local function allowRatingDismiss()
		-- upvalues: RatingDisplayModule (ref), Flag4 (ref), Callback1 (ref)
		if RatingDisplayModule then
			Flag4 = true
			task.spawn(function()
				-- upvalues: Callback1 (upval)
				if Callback1 then
					Callback1()
				end
			end)
			
			return
		end
	end
	
	Callback1 = function()
		-- upvalues: VRService (upval), Flag (ref), SettingsProxyFunction (upval), FFlagLoadingScreenSharedUniverseId (upval), Controller (ref), JoiningUniverseIdModule (ref), DevGUIBlackoutCurtain (ref), ReplicatedFirst (upval), LoggingProtocolModule (upval), Flag1 (ref), Flag2 (ref), FFlagTiltLoadingScreenDismissOnLoaded (upval), Callback (ref), Flag3 (ref), FFlagLoadingScreenRatingBadge (upval), RatingDisplayModule (ref), v1 (ref), Flag4 (ref), allowRatingDismiss (copy), v59 (copy), destroyRatingDisplay (copy)
		if VRService.VREnabled then
			if Flag or SettingsProxyFunction().Rendering.QualityLevel ~= Enum.QualityLevel.Automatic then
				if FFlagLoadingScreenSharedUniverseId then
					if Controller then
						Controller.destroy()
						Controller = nil
					end
					if JoiningUniverseIdModule then
						JoiningUniverseIdModule.destroy()
						JoiningUniverseIdModule = nil
					end
				end
				if DevGUIBlackoutCurtain then
					DevGUIBlackoutCurtain.Enabled = false
					DevGUIBlackoutCurtain:Destroy()
					DevGUIBlackoutCurtain = nil
				end
				ReplicatedFirst:SetDefaultLoadingGuiRemoved()
				LoggingProtocolModule.default:logEventOnce("first_experience_interactive")
				
				return
			end
		elseif Flag1 or Flag2 then
			if FFlagTiltLoadingScreenDismissOnLoaded and Callback and not Flag3 then return end
			if FFlagLoadingScreenRatingBadge and RatingDisplayModule and v1 and not Flag4 then
				RatingDisplayModule.requestDismiss(allowRatingDismiss)
				
				return
			end
			v59()
			
			if FFlagLoadingScreenRatingBadge then
				destroyRatingDisplay(false)
			end
			if FFlagLoadingScreenSharedUniverseId then
				if Controller then
					Controller.destroy()
					Controller = nil
				end
				if JoiningUniverseIdModule then
					JoiningUniverseIdModule.destroy()
					JoiningUniverseIdModule = nil
				end
			end
			if DevGUIBlackoutCurtain then
				DevGUIBlackoutCurtain.Enabled = false
				DevGUIBlackoutCurtain:Destroy()
				DevGUIBlackoutCurtain = nil
			end
			ReplicatedFirst:SetDefaultLoadingGuiRemoved()
			LoggingProtocolModule.default:logEventOnce("first_experience_interactive")
		end
	end
	
	ReplicatedFirst.FinishedReplicating:Connect(Callback2)
	
	if ReplicatedFirst:IsFinishedReplicating() then
		Callback2()
	end
	ReplicatedFirst.RemoveDefaultLoadingGuiSignal:Connect(function()
		-- upvalues: FFlagLoadingScreenControlMilestones (upval), StartResult (ref), LoadingScreenMilestonesModule (upval), Flag2 (ref), Callback1 (ref)
		if FFlagLoadingScreenControlMilestones and StartResult then
			StartResult.dismissRequested(LoadingScreenMilestonesModule.DismissSource.DeveloperOverride)
		end
		Flag2 = true
		
		if Callback1 then
			Callback1()
		end
	end)
	
	if ReplicatedFirst:IsDefaultLoadingGuiRemoved() then
		if FFlagLoadingScreenControlMilestones and StartResult then
			StartResult.dismissRequested(LoadingScreenMilestonesModule.DismissSource.DeveloperOverride)
		end
		Flag2 = true
		
		if Callback1 then
			Callback1()
		end
	end
end

return v36