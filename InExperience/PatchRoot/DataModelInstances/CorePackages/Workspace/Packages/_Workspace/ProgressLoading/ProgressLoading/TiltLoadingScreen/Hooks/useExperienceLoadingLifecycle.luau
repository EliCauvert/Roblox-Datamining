local ProgressLoading = script:FindFirstAncestor("ProgressLoading")
local Parent = ProgressLoading.Parent
local ReactModule = require(Parent.React)
local MotionModule = require(Parent.Motion)
local ShouldHoldForExitModule = require(script.Parent.Parent.shouldHoldForExit)
local FFlagLoadingScreenMilestones = require(Parent.SharedFlags).FFlagLoadingScreenMilestones
local FFlagTiltLoadingScreenDismissOnLoaded = require(Parent.SharedFlags).FFlagTiltLoadingScreenDismissOnLoaded
local FFlagLoadingScreenRatingBadge = require(Parent.SharedFlags).FFlagLoadingScreenRatingBadge
local FIntTiltLoadingScreenEnterExitHoldMsModule = require(ProgressLoading.Flags.FIntTiltLoadingScreenEnterExitHoldMs)
local Players = require(Parent.MockableProxyServices).Players
local ReplicatedFirst = require(Parent.MockableProxyServices).ReplicatedFirst
local Game = require(Parent.MockableProxyServices).game
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local _ = require(ProgressLoading.LoadingScreenMilestones.Types)
local _ = require(ProgressLoading.RatingDisplay.RatingDisplayTypes)
local ANIMATION = require(script.Parent.Parent.Constants).ANIMATION
local State = MotionModule.createState({ reveal = 1 }, {
	default = MotionModule.transition({ duration = ANIMATION.chromeFadeIn })
})
local State1 = MotionModule.createState({ reveal = 0 }, {
	default = MotionModule.transition({ duration = ANIMATION.closeDur })
})
local ConstantsModule = require(ProgressLoading.LoadingScreenMilestones.Constants)
local AbortReason = ConstantsModule.AbortReason
local Milestone = ConstantsModule.Milestone
local DismissSource = ConstantsModule.DismissSource

return function(p1, p2, Current, Current1)
	-- upvalues: FFlagLoadingScreenMilestones (copy), ReactModule (copy), FFlagLoadingScreenRatingBadge (copy), ReplicatedFirst (copy), MotionModule (copy), State (copy), Milestone (copy), State1 (copy), FFlagTiltLoadingScreenDismissOnLoaded (copy), UserGameSettings (copy), ANIMATION (copy), ShouldHoldForExitModule (copy), FIntTiltLoadingScreenEnterExitHoldMsModule (copy), Players (copy), DismissSource (copy), Game (copy), AbortReason (copy)
	local UseRefResult = if FFlagLoadingScreenMilestones then ReactModule.useRef(p2) else nil
	local UseRefResult1 = if FFlagLoadingScreenRatingBadge then ReactModule.useRef(Current1) else nil
	
	if UseRefResult1 then
		UseRefResult1.current = Current1
	end
	local UseStateResult, UseStateResult2 = ReactModule.useState(function(): boolean
		-- upvalues: p1 (copy), ReplicatedFirst (upval)
		return not p1 or not ReplicatedFirst:IsDefaultLoadingGuiRemoved()
	end)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
	local UseMotionResult, UseMotionResult2 = MotionModule.useMotion(State)
	local UseRefResult2 = ReactModule.useRef(UseMotionResult.reveal)
	local UseRefResult3 = ReactModule.useRef(UseMotionResult2)
	UseRefResult3.current = UseMotionResult2
	local UseRefResult4 = ReactModule.useRef(Current)
	UseRefResult4.current = Current
	local UseRefResult5 = ReactModule.useRef(nil)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseRefResult5 (copy)
		if UseRefResult5.current then
			UseRefResult5.current()
		end
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseRefResult (copy), FFlagLoadingScreenMilestones (upval), Milestone (upval), UseStateResult (copy), FFlagLoadingScreenRatingBadge (upval), UseStateResult2_1 (copy), UseRefResult3 (copy), State1 (upval), FFlagTiltLoadingScreenDismissOnLoaded (upval), ReplicatedFirst (upval), UseStateResult2 (copy), UseRefResult4 (copy), UserGameSettings (upval), ANIMATION (upval), UseRefResult1 (copy), UseRefResult5 (copy), ShouldHoldForExitModule (upval), FIntTiltLoadingScreenEnterExitHoldMsModule (upval), Players (upval), DismissSource (upval), Game (upval), AbortReason (upval)
		if not p1 then return end
		local Current = if UseRefResult then UseRefResult.current else nil
		
		if FFlagLoadingScreenMilestones and Current then
			Current.record(Milestone.ScreenVisible)
		end
		local List = {}
		local Flag = false
		local Flag1 = false
		local DelayedThread = nil
		local SpawnedThread = nil
		local DelayedThread1 = nil
		local Flag2 = false
		local Flag3 = false
		
		local function startDismiss()
			-- upvalues: FFlagLoadingScreenRatingBadge (upval), Flag1 (ref), Flag (ref), FFlagLoadingScreenMilestones (upval), Current (copy), Milestone (upval), UseStateResult2_1 (upval), DelayedThread (ref), UseRefResult3 (upval), State1 (upval), FFlagTiltLoadingScreenDismissOnLoaded (upval), ReplicatedFirst (upval), UseStateResult2 (upval), UseRefResult4 (upval), UserGameSettings (upval), ANIMATION (upval)
			if FFlagLoadingScreenRatingBadge and (Flag1 or Flag) then return end
			if FFlagLoadingScreenMilestones and Current then
				Current.record(Milestone.DismissStarted)
			end
			Flag = true
			UseStateResult2_1(true)
			
			local function fadeChrome()
				-- upvalues: DelayedThread (upval), Flag1 (upval), UseRefResult3 (upval), State1 (upval), FFlagLoadingScreenMilestones (upval), Current (upval), Milestone (upval), FFlagTiltLoadingScreenDismissOnLoaded (upval), ReplicatedFirst (upval), UseStateResult2 (upval), UseRefResult4 (upval)
				DelayedThread = nil
				
				if not Flag1 then
					UseRefResult3.current(State1, {
						onAnimationComplete = function(Enabled)
							-- upvalues: Flag1 (upval), FFlagLoadingScreenMilestones (upval), Current (upval), Milestone (upval), FFlagTiltLoadingScreenDismissOnLoaded (upval), ReplicatedFirst (upval), UseStateResult2 (upval), UseRefResult4 (upval)
							if Enabled ~= true or Flag1 then return end
							if FFlagLoadingScreenMilestones and Current then
								Current.record(Milestone.ScreenHidden)
							end
							if not FFlagTiltLoadingScreenDismissOnLoaded then
								ReplicatedFirst:SetDefaultLoadingGuiRemoved()
							end
							UseStateResult2(false)
							
							if UseRefResult4.current then
								UseRefResult4.current()
							end
						end
					})
					
					return
				end
			end
			
			if UserGameSettings.ReducedMotion then
				fadeChrome()
				
				return
			else
				DelayedThread = task.delay(ANIMATION.closeDur, fadeChrome)
			end
		end
		
		local function _()
			-- upvalues: UseRefResult1 (upval), FFlagLoadingScreenRatingBadge (upval), UseStateResult (copy), startDismiss (copy)
			local Current = if UseRefResult1 then UseRefResult1.current else nil
			
			if FFlagLoadingScreenRatingBadge and UseStateResult and Current then
				Current.requestDismiss(startDismiss)
				
				return
			else
				startDismiss()
			end
		end
		
		function UseRefResult5.current()
			-- upvalues: Flag1 (ref), Flag (ref), ShouldHoldForExitModule (upval), UserGameSettings (upval), Flag2 (ref), Flag3 (ref), UseRefResult1 (upval), FFlagLoadingScreenRatingBadge (upval), UseStateResult (copy), startDismiss (copy), DelayedThread1 (ref), FIntTiltLoadingScreenEnterExitHoldMsModule (upval), FFlagLoadingScreenMilestones (upval), Current (copy), Milestone (upval)
			if Flag1 or Flag then return end
			if ShouldHoldForExitModule(UserGameSettings.ReducedMotion) then
				DelayedThread1 = task.delay(FIntTiltLoadingScreenEnterExitHoldMsModule / 1000, function()
					-- upvalues: DelayedThread1 (upval), Flag1 (upval), Flag (upval), Flag2 (upval), FFlagLoadingScreenMilestones (upval), Current (upval), Milestone (upval), Flag3 (upval), UseRefResult1 (upval), FFlagLoadingScreenRatingBadge (upval), UseStateResult (upval), startDismiss (upval)
					DelayedThread1 = nil
					
					if Flag1 or Flag then return end
					Flag2 = true
					
					if FFlagLoadingScreenMilestones and Current then
						Current.record(Milestone.DismissGateReleased)
					end
					if Flag3 then
						local Current1 = if UseRefResult1 then UseRefResult1.current else nil
						
						if FFlagLoadingScreenRatingBadge and UseStateResult and Current1 then
							Current1.requestDismiss(startDismiss)
							
							return
						end
						startDismiss()
					end
				end)
				
				return
			end
			Flag2 = true
			
			if Flag3 then
				local Current1 = if UseRefResult1 then UseRefResult1.current else nil
				
				if FFlagLoadingScreenRatingBadge and UseStateResult and Current1 then
					Current1.requestDismiss(startDismiss)
					
					return
				end
				startDismiss()
			end
		end
		
		local _ = function()
			-- upvalues: Flag (ref), ShouldHoldForExitModule (upval), UserGameSettings (upval), UseRefResult1 (upval), FFlagLoadingScreenRatingBadge (upval), UseStateResult (copy), startDismiss (copy), Flag2 (ref), Flag3 (ref)
			if Flag then return end
			if not ShouldHoldForExitModule(UserGameSettings.ReducedMotion) then
				local Current = if UseRefResult1 then UseRefResult1.current else nil
				
				if FFlagLoadingScreenRatingBadge and UseStateResult and Current then
					Current.requestDismiss(startDismiss)
					
					return
				else
					startDismiss()
					
					return
				end
			elseif not Flag2 then
				Flag3 = true
				
				return
			else
				local Current = if UseRefResult1 then UseRefResult1.current else nil
				
				if FFlagLoadingScreenRatingBadge and UseStateResult and Current then
					Current.requestDismiss(startDismiss)
					
					return
				else
					startDismiss()
				end
			end
		end
		
		local _ = function()
			-- upvalues: SpawnedThread (ref), Players (upval), Flag1 (ref), FFlagLoadingScreenMilestones (upval), Current (copy), DismissSource (upval), Flag (ref), ShouldHoldForExitModule (upval), UserGameSettings (upval), UseRefResult1 (upval), FFlagLoadingScreenRatingBadge (upval), UseStateResult (copy), startDismiss (copy), Flag2 (ref), Flag3 (ref)
			if not SpawnedThread then
				SpawnedThread = task.spawn(function()
					-- upvalues: Players (upval), SpawnedThread (upval), Flag1 (upval), FFlagLoadingScreenMilestones (upval), Current (upval), DismissSource (upval), Flag (upval), ShouldHoldForExitModule (upval), UserGameSettings (upval), UseRefResult1 (upval), FFlagLoadingScreenRatingBadge (upval), UseStateResult (upval), startDismiss (upval), Flag2 (upval), Flag3 (upval)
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
					SpawnedThread = nil
					
					if Flag1 then return end
					if FFlagLoadingScreenMilestones and Current then
						Current.dismissRequested(DismissSource.NormalReady)
					end
					if Flag then return end
					if not ShouldHoldForExitModule(UserGameSettings.ReducedMotion) then
						local Current = if UseRefResult1 then UseRefResult1.current else nil
						
						if FFlagLoadingScreenRatingBadge and UseStateResult and Current then
							Current.requestDismiss(startDismiss)
							
							return
						else
							startDismiss()
							
							return
						end
					elseif not Flag2 then
						Flag3 = true
						
						return
					else
						local Current = if UseRefResult1 then UseRefResult1.current else nil
						
						if FFlagLoadingScreenRatingBadge and UseStateResult and Current then
							Current.requestDismiss(startDismiss)
							
							return
						else
							startDismiss()
						end
					end
				end)
				
				return
			end
		end
		
		local function handleFinishedReplicating()
			-- upvalues: Game (upval), SpawnedThread (ref), Players (upval), Flag1 (ref), FFlagLoadingScreenMilestones (upval), Current (copy), DismissSource (upval), Flag (ref), ShouldHoldForExitModule (upval), UserGameSettings (upval), UseRefResult1 (upval), FFlagLoadingScreenRatingBadge (upval), UseStateResult (copy), startDismiss (copy), Flag2 (ref), Flag3 (ref), List (copy)
			if not Game:IsLoaded() then
				local Connection = nil
				Connection = Game.Loaded:Connect(function()
					-- upvalues: Connection (ref), SpawnedThread (upval), Players (upval), Flag1 (upval), FFlagLoadingScreenMilestones (upval), Current (upval), DismissSource (upval), Flag (upval), ShouldHoldForExitModule (upval), UserGameSettings (upval), UseRefResult1 (upval), FFlagLoadingScreenRatingBadge (upval), UseStateResult (upval), startDismiss (upval), Flag2 (upval), Flag3 (upval)
					Connection:Disconnect()
					
					if not SpawnedThread then
						SpawnedThread = task.spawn(function()
							-- upvalues: Players (upval), SpawnedThread (upval), Flag1 (upval), FFlagLoadingScreenMilestones (upval), Current (upval), DismissSource (upval), Flag (upval), ShouldHoldForExitModule (upval), UserGameSettings (upval), UseRefResult1 (upval), FFlagLoadingScreenRatingBadge (upval), UseStateResult (upval), startDismiss (upval), Flag2 (upval), Flag3 (upval)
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
							SpawnedThread = nil
							
							if Flag1 then return end
							if FFlagLoadingScreenMilestones and Current then
								Current.dismissRequested(DismissSource.NormalReady)
							end
							if Flag then return end
							if not ShouldHoldForExitModule(UserGameSettings.ReducedMotion) then
								local Current = if UseRefResult1 then UseRefResult1.current else nil
								
								if FFlagLoadingScreenRatingBadge and UseStateResult and Current then
									Current.requestDismiss(startDismiss)
									
									return
								else
									startDismiss()
									
									return
								end
							elseif not Flag2 then
								Flag3 = true
								
								return
							else
								local Current = if UseRefResult1 then UseRefResult1.current else nil
								
								if FFlagLoadingScreenRatingBadge and UseStateResult and Current then
									Current.requestDismiss(startDismiss)
									
									return
								else
									startDismiss()
								end
							end
						end)
						
						return
					end
				end)
				table.insert(List, Connection)
				
				return
			end
			if not SpawnedThread then
				SpawnedThread = task.spawn(function()
					-- upvalues: Players (upval), SpawnedThread (upval), Flag1 (upval), FFlagLoadingScreenMilestones (upval), Current (upval), DismissSource (upval), Flag (upval), ShouldHoldForExitModule (upval), UserGameSettings (upval), UseRefResult1 (upval), FFlagLoadingScreenRatingBadge (upval), UseStateResult (upval), startDismiss (upval), Flag2 (upval), Flag3 (upval)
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
					SpawnedThread = nil
					
					if Flag1 then return end
					if FFlagLoadingScreenMilestones and Current then
						Current.dismissRequested(DismissSource.NormalReady)
					end
					if Flag then return end
					if not ShouldHoldForExitModule(UserGameSettings.ReducedMotion) then
						local Current = if UseRefResult1 then UseRefResult1.current else nil
						
						if FFlagLoadingScreenRatingBadge and UseStateResult and Current then
							Current.requestDismiss(startDismiss)
							
							return
						else
							startDismiss()
							
							return
						end
					elseif not Flag2 then
						Flag3 = true
						
						return
					else
						local Current = if UseRefResult1 then UseRefResult1.current else nil
						
						if FFlagLoadingScreenRatingBadge and UseStateResult and Current then
							Current.requestDismiss(startDismiss)
							
							return
						else
							startDismiss()
						end
					end
				end)
				
				return
			end
		end
		
		local function dismissOnLoaded()
			-- upvalues: FFlagLoadingScreenMilestones (upval), Current (copy), DismissSource (upval), Flag (ref), ShouldHoldForExitModule (upval), UserGameSettings (upval), UseRefResult1 (upval), FFlagLoadingScreenRatingBadge (upval), UseStateResult (copy), startDismiss (copy), Flag2 (ref), Flag3 (ref)
			if FFlagLoadingScreenMilestones and Current then
				Current.dismissRequested(DismissSource.NormalReady)
			end
			if Flag then return end
			if not ShouldHoldForExitModule(UserGameSettings.ReducedMotion) then
				local Current1 = if UseRefResult1 then UseRefResult1.current else nil
				
				if FFlagLoadingScreenRatingBadge and UseStateResult and Current1 then
					Current1.requestDismiss(startDismiss)
					
					return
				else
					startDismiss()
					
					return
				end
			elseif not Flag2 then
				Flag3 = true
				
				return
			else
				local Current2 = if UseRefResult1 then UseRefResult1.current else nil
				
				if FFlagLoadingScreenRatingBadge and UseStateResult and Current2 then
					Current2.requestDismiss(startDismiss)
					
					return
				else
					startDismiss()
				end
			end
		end
		
		if FFlagTiltLoadingScreenDismissOnLoaded then
			table.insert(List, Game.Loaded:Connect(dismissOnLoaded))
		else
			table.insert(List, ReplicatedFirst.FinishedReplicating:Connect(handleFinishedReplicating))
		end
		table.insert(List, ReplicatedFirst.RemoveDefaultLoadingGuiSignal:Connect(function()
			-- upvalues: FFlagLoadingScreenMilestones (upval), Current (copy), DismissSource (upval), Flag (ref), ShouldHoldForExitModule (upval), UserGameSettings (upval), UseRefResult1 (upval), FFlagLoadingScreenRatingBadge (upval), UseStateResult (copy), startDismiss (copy), Flag2 (ref), Flag3 (ref)
			if FFlagLoadingScreenMilestones and Current then
				Current.dismissRequested(DismissSource.DeveloperOverride)
			end
			if Flag then return end
			if not ShouldHoldForExitModule(UserGameSettings.ReducedMotion) then
				local Current1 = if UseRefResult1 then UseRefResult1.current else nil
				
				if FFlagLoadingScreenRatingBadge and UseStateResult and Current1 then
					Current1.requestDismiss(startDismiss)
					
					return
				else
					startDismiss()
					
					return
				end
			elseif not Flag2 then
				Flag3 = true
				
				return
			else
				local Current2 = if UseRefResult1 then UseRefResult1.current else nil
				
				if FFlagLoadingScreenRatingBadge and UseStateResult and Current2 then
					Current2.requestDismiss(startDismiss)
					
					return
				else
					startDismiss()
				end
			end
		end))
		
		if FFlagTiltLoadingScreenDismissOnLoaded then
			if Game:IsLoaded() then
				if FFlagLoadingScreenMilestones and Current then
					Current.dismissRequested(DismissSource.NormalReady)
				end
				if not Flag then
					if ShouldHoldForExitModule(UserGameSettings.ReducedMotion) then
						if Flag2 then
							local Current2 = if UseRefResult1 then UseRefResult1.current else nil
							
							if FFlagLoadingScreenRatingBadge and UseStateResult and Current2 then
								Current2.requestDismiss(startDismiss)
							else
								startDismiss()
							end
						else
							Flag3 = true
						end
					else
						local Current1 = if UseRefResult1 then UseRefResult1.current else nil
						
						if FFlagLoadingScreenRatingBadge and UseStateResult and Current1 then
							Current1.requestDismiss(startDismiss)
						else
							startDismiss()
						end
					end
				end
			end
		elseif ReplicatedFirst:IsFinishedReplicating() then
			if Game:IsLoaded() then
				if not SpawnedThread then
					SpawnedThread = task.spawn(function()
						-- upvalues: Players (upval), SpawnedThread (ref), Flag1 (ref), FFlagLoadingScreenMilestones (upval), Current (copy), DismissSource (upval), Flag (ref), ShouldHoldForExitModule (upval), UserGameSettings (upval), UseRefResult1 (upval), FFlagLoadingScreenRatingBadge (upval), UseStateResult (copy), startDismiss (copy), Flag2 (ref), Flag3 (ref)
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
						SpawnedThread = nil
						
						if Flag1 then return end
						if FFlagLoadingScreenMilestones and Current then
							Current.dismissRequested(DismissSource.NormalReady)
						end
						if Flag then return end
						if not ShouldHoldForExitModule(UserGameSettings.ReducedMotion) then
							local Current = if UseRefResult1 then UseRefResult1.current else nil
							
							if FFlagLoadingScreenRatingBadge and UseStateResult and Current then
								Current.requestDismiss(startDismiss)
								
								return
							else
								startDismiss()
								
								return
							end
						elseif not Flag2 then
							Flag3 = true
							
							return
						else
							local Current = if UseRefResult1 then UseRefResult1.current else nil
							
							if FFlagLoadingScreenRatingBadge and UseStateResult and Current then
								Current.requestDismiss(startDismiss)
								
								return
							else
								startDismiss()
							end
						end
					end)
				end
			else
				local LoadedConnection = nil
				LoadedConnection = Game.Loaded:Connect(function()
					-- upvalues: LoadedConnection (ref), SpawnedThread (ref), Players (upval), Flag1 (ref), FFlagLoadingScreenMilestones (upval), Current (copy), DismissSource (upval), Flag (ref), ShouldHoldForExitModule (upval), UserGameSettings (upval), UseRefResult1 (upval), FFlagLoadingScreenRatingBadge (upval), UseStateResult (copy), startDismiss (copy), Flag2 (ref), Flag3 (ref)
					LoadedConnection:Disconnect()
					
					if not SpawnedThread then
						SpawnedThread = task.spawn(function()
							-- upvalues: Players (upval), SpawnedThread (upval), Flag1 (upval), FFlagLoadingScreenMilestones (upval), Current (upval), DismissSource (upval), Flag (upval), ShouldHoldForExitModule (upval), UserGameSettings (upval), UseRefResult1 (upval), FFlagLoadingScreenRatingBadge (upval), UseStateResult (upval), startDismiss (upval), Flag2 (upval), Flag3 (upval)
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
							SpawnedThread = nil
							
							if Flag1 then return end
							if FFlagLoadingScreenMilestones and Current then
								Current.dismissRequested(DismissSource.NormalReady)
							end
							if Flag then return end
							if not ShouldHoldForExitModule(UserGameSettings.ReducedMotion) then
								local Current = if UseRefResult1 then UseRefResult1.current else nil
								
								if FFlagLoadingScreenRatingBadge and UseStateResult and Current then
									Current.requestDismiss(startDismiss)
									
									return
								else
									startDismiss()
									
									return
								end
							elseif not Flag2 then
								Flag3 = true
								
								return
							else
								local Current = if UseRefResult1 then UseRefResult1.current else nil
								
								if FFlagLoadingScreenRatingBadge and UseStateResult and Current then
									Current.requestDismiss(startDismiss)
									
									return
								else
									startDismiss()
								end
							end
						end)
						
						return
					end
				end)
				table.insert(List, LoadedConnection)
			end
		end
		if ReplicatedFirst:IsDefaultLoadingGuiRemoved() then
			if FFlagLoadingScreenMilestones and Current then
				Current.dismissRequested(DismissSource.DeveloperOverride)
			end
			if not Flag then
				if ShouldHoldForExitModule(UserGameSettings.ReducedMotion) then
					if Flag2 then
						local Current4 = if UseRefResult1 then UseRefResult1.current else nil
						
						if FFlagLoadingScreenRatingBadge and (UseStateResult and Current4) then
							Current4.requestDismiss(startDismiss)
						else
							startDismiss()
						end
					else
						Flag3 = true
					end
				else
					local Current3 = if UseRefResult1 then UseRefResult1.current else nil
					
					if FFlagLoadingScreenRatingBadge and (UseStateResult and Current3) then
						Current3.requestDismiss(startDismiss)
					else
						startDismiss()
					end
				end
			end
		end
		return function()
			-- upvalues: Flag1 (ref), FFlagLoadingScreenMilestones (upval), Current (copy), AbortReason (upval), UseRefResult5 (upval), DelayedThread1 (ref), DelayedThread (ref), SpawnedThread (ref), List (copy)
			Flag1 = true
			
			if FFlagLoadingScreenMilestones and Current then
				Current.abort(AbortReason.Unmounted)
			end
			UseRefResult5.current = nil
			
			if DelayedThread1 then
				task.cancel(DelayedThread1)
			end
			if DelayedThread then
				task.cancel(DelayedThread)
			end
			if SpawnedThread and coroutine.status(SpawnedThread) ~= "dead" then
				task.cancel(SpawnedThread)
			end
			for _, Connection in List do
				Connection:Disconnect()
			end
		end
	end, { p1 })
	
	return {
		isVisible = UseStateResult,
		isDismissing = UseStateResult1,
		chromeReveal = UseRefResult2.current,
		onEnterComplete = UseResult,
		milestones = if UseRefResult then UseRefResult.current else nil
	}
end