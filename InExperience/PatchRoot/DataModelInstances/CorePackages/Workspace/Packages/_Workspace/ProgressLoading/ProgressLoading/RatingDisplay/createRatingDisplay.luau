-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 9.3ms ]]

local ProgressLoading = script:FindFirstAncestor("ProgressLoading")
local Parent = ProgressLoading.Parent
local ReactModule = require(Parent.React)
local ReactRobloxModule = require(Parent.ReactRoblox)
local SignalsModule = require(Parent.Signals)
local ConstantsModule = require(ProgressLoading.Constants)
local FIntGameJoinRatingPresentTimeoutMsModule = require(ProgressLoading.Flags.FIntGameJoinRatingPresentTimeoutMs)
local LoadingScreenTelemetryModule = require(ProgressLoading.LoadingScreenTelemetry)
local _ = require(script.Parent.RatingBadgeView)
local RatingDisplayOverlayModule = require(script.Parent.RatingDisplayOverlay)
local _ = require(script.Parent.RatingDisplayTypes)
local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")
local Methods = {
	observeAbsoluteSize = function(Frame: Frame, Callback: (any) -> ())
		Callback(Frame.AbsoluteSize)
		local Connection = Frame:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
			-- upvalues: Callback (copy), Frame (copy)
			Callback(Frame.AbsoluteSize)
		end)
		
		return function()
			-- upvalues: Connection (copy)
			Connection:Disconnect()
		end
	end,
	onNextFrame = function(Callback)
		-- upvalues: RunService (copy)
		RunService.Heartbeat:Once(Callback)
	end,
	animate = function(LoadingScreenFadeOutSeconds, Callback)
		-- upvalues: RunService (copy)
		local Total = 0
		local Connection = nil
		Connection = RunService.Heartbeat:Connect(function(DeltaTime)
			-- upvalues: Total (ref), LoadingScreenFadeOutSeconds (copy), Connection (ref), Callback (copy)
			Total += DeltaTime
			local Smallest = math.min(Total / LoadingScreenFadeOutSeconds, 1)
			
			if Smallest >= 1 then
				Connection:Disconnect()
			end
			Callback(Smallest)
		end)
	end
}

local function measure(Frame: Frame)
	return {
		position = Frame.AbsolutePosition,
		size = Frame.AbsoluteSize
	}
end

local function isOverlayPhase(Phase): boolean --[[ Line: 70 | Recovered 1 call inlined by the compiler ]]
	return Phase == "WaitingForPresentation" or Phase == "Displaying"
end

return function(p1, p2)
	-- upvalues: Methods (copy), CoreGui (copy), SignalsModule (copy), ReactRobloxModule (copy), ReactModule (copy), RatingDisplayOverlayModule (copy), FIntGameJoinRatingPresentTimeoutMsModule (copy), LoadingScreenTelemetryModule (copy), ConstantsModule (copy), isOverlayPhase (copy)
	local Controller = p1.controller
	local p3 = p2 or Methods
	local RatingDisplay = Instance.new("ScreenGui")
	RatingDisplay.Name = "RatingDisplay"
	RatingDisplay.DisplayOrder = p1.displayOrder
	RatingDisplay.IgnoreGuiInset = true
	RatingDisplay.OnTopOfCoreBlur = true
	RatingDisplay.ScreenInsets = Enum.ScreenInsets.None
	RatingDisplay.Parent = p1.parent or CoreGui
	local Signal, Signal2 = SignalsModule.createSignal(false)
	local ObserveAbsoluteSizeResult = p3.observeAbsoluteSize(RatingDisplay, function(Vector)
		-- upvalues: Signal2 (copy)
		Signal2(Vector.X <= 600 or Vector.Y <= 600)
	end)
	local Card, Card2 = SignalsModule.createSignal("Card")
	local T = {}
	local Keys = {}
	local Effect: (() -> ())? = nil
	local Flag = false
	local Flag1 = false
	local v1 = nil
	local Connections = {}
	local Signal1, Signal2_1 = SignalsModule.createSignal(false)
	local Holder = nil
	local Callback: (() -> ())? = nil
	local DelayedThread = nil
	local Signal3, Signal2_2 = SignalsModule.createSignal(0)
	local Flag2 = false
	local Count = 0
	local Flag3 = false
	
	local function placeHolder()
		-- upvalues: Holder (ref), Flag (ref), v1 (ref), RatingDisplay (copy), Signal1 (copy)
		local Holder1 = Holder
		
		if Flag or not Holder1 then return end
		if v1 then
			local _Instance = v1.instance
			local Data = {
				position = _Instance.AbsolutePosition,
				size = _Instance.AbsoluteSize
			}
			local NewPosition = Data.position - RatingDisplay.AbsolutePosition + Data.size / 2
			Holder1.Position = UDim2.fromOffset(NewPosition.X, NewPosition.Y)
		end
		Holder1.Visible = v1 ~= nil or Signal1(false)
	end
	
	local function disconnectSlot() --[[ Line: 129 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: Connections (copy)
		for _, Connection in Connections do
			Connection:Disconnect()
		end
		table.clear(Connections)
	end
	
	local function setHolder(Value)
		-- upvalues: Holder (ref), placeHolder (copy)
		Holder = Value
		placeHolder()
	end
	
	local function mountOverlay()
		-- upvalues: Flag1 (ref), Flag (ref), Callback (ref), Controller (copy), Signal2_2 (copy), ReactRobloxModule (upval), RatingDisplay (copy), ReactModule (upval), RatingDisplayOverlayModule (upval), Card (copy), Signal (copy), Signal1 (copy), Signal3 (copy), setHolder (copy), DelayedThread (ref), FIntGameJoinRatingPresentTimeoutMsModule (upval), LoadingScreenTelemetryModule (upval), isOverlayPhase (upval)
		Flag1 = false
		
		if not Flag and not Callback then
			local Phase = Controller.getPhase(false)
			
			if isOverlayPhase(Phase) then
				Signal2_2(0)
				local Root = ReactRobloxModule.createRoot(RatingDisplay)
				Root:render(ReactModule.createElement(RatingDisplayOverlayModule, {
					controller = Controller,
					getVariant = Card,
					getCompact = Signal,
					getCarried = Signal1,
					getFade = Signal3,
					holderRef = setHolder
				}))
				
				Callback = function()
					-- upvalues: Root (copy)
					Root:unmount()
				end
				
				DelayedThread = task.delay(FIntGameJoinRatingPresentTimeoutMsModule / 1000, function()
					-- upvalues: DelayedThread (upval), Controller (upval), LoadingScreenTelemetryModule (upval)
					DelayedThread = nil
					
					if Controller.getPhase(false) == "WaitingForPresentation" then
						LoadingScreenTelemetryModule.countRatingBadgePresentTimedOut()
						Controller.reportPresented()
					end
				end)
			end
		end
	end
	
	local function unmount() --[[ Line: 170 | Recovered 5 calls inlined by the compiler ]]
		-- upvalues: DelayedThread (ref), Count (ref), Flag2 (ref), Callback (ref)
		if DelayedThread then
			task.cancel(DelayedThread)
			DelayedThread = nil
		end
		Count += 1
		Flag2 = false
		
		if Callback then
			Callback()
			Callback = nil
		end
	end
	
	local function finishDestroy() --[[ Line: 183 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: DelayedThread (ref), Count (ref), Flag2 (ref), Callback (ref), ObserveAbsoluteSizeResult (copy), RatingDisplay (copy), unmount (copy)
		unmount()
		ObserveAbsoluteSizeResult()
		RatingDisplay:Destroy()
	end
	
	local function shouldFadeOut(): boolean --[[ Line: 190 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Callback (ref), Flag3 (ref), Signal1 (copy), Controller (copy)
		return Callback ~= nil and (if Flag3 then Controller.getPhase(false) == "Complete" else Signal1(false) and Controller.getPhase(false) == "Complete")
	end
	
	local function fadeOut()
		-- upvalues: Flag2 (ref), Count (ref), p3 (copy), ConstantsModule (upval), Signal2_2 (copy), Flag (ref), DelayedThread (ref), Callback (ref), ObserveAbsoluteSizeResult (copy), RatingDisplay (copy), unmount (copy), finishDestroy (copy)
		if not Flag2 then
			Flag2 = true
			local Count1 = Count
			p3.animate(ConstantsModule.LOADING_SCREEN_FADE_OUT_SECONDS, function(A: number)
				-- upvalues: Count1 (copy), Count (upval), Signal2_2 (upval), Flag2 (upval), Flag (upval), DelayedThread (upval), Callback (upval), ObserveAbsoluteSizeResult (upval), RatingDisplay (upval), unmount (upval), finishDestroy (upval)
				if Count1 ~= Count then return end
				Signal2_2(A)
				
				if A < 1 then return end
				Flag2 = false
				
				if Flag then
					finishDestroy()
				else
					unmount()
				end
			end)
		end
	end
	
	local Effect1 = SignalsModule.createEffect(function(p4)
		-- upvalues: Controller (copy), Callback (ref), Flag1 (ref), p3 (copy), mountOverlay (copy), Flag3 (ref), Signal1 (copy), Flag2 (ref), Count (ref), ConstantsModule (upval), Signal2_2 (copy), Flag (ref), DelayedThread (ref), ObserveAbsoluteSizeResult (copy), RatingDisplay (copy), v1 (ref), unmount (copy)
		local Phase = Controller.getPhase(p4)
		
		if Phase ~= "WaitingForPresentation" and Phase ~= "Displaying" then
			if Callback == nil or not (if Flag3 then Controller.getPhase(false) == "Complete" else Signal1(false) and Controller.getPhase(false) == "Complete") then
				if Phase ~= "Complete" or not v1 then
					unmount()
				end
			elseif not Flag2 then
				Flag2 = true
				local Count1: number = Count
				p3.animate(ConstantsModule.LOADING_SCREEN_FADE_OUT_SECONDS, function(A: number)
					-- upvalues: Count1 (copy), Count (upval), Signal2_2 (upval), Flag2 (upval), Flag (upval), DelayedThread (upval), Callback (upval), ObserveAbsoluteSizeResult (upval), RatingDisplay (upval)
					if Count1 ~= Count then return end
					Signal2_2(A)
					
					if A < 1 then return end
					Flag2 = false
					
					if Flag then
						finishDestroy()
					else
						unmount()
					end
				end)
			else
				return
			end
		elseif not Callback and not Flag1 then
			Flag1 = true
			p3.onNextFrame(mountOverlay)
		end
	end)
	
	local function flushPending()
		-- upvalues: Effect (ref), Keys (ref), Flag (ref), Flag3 (ref), Callback (ref), Signal1 (copy), Controller (copy), Flag2 (ref), Count (ref), p3 (copy), ConstantsModule (upval), Signal2_2 (copy), DelayedThread (ref), ObserveAbsoluteSizeResult (copy), RatingDisplay (copy), shouldFadeOut (copy)
		if Effect then
			Effect()
			Effect = nil
		end
		local Keys1 = Keys
		Keys = {}
		
		for _, Value in Keys1 do
			Value()
		end
		if #Keys1 > 0 and not Flag then
			Flag3 = true
			
			if shouldFadeOut() then
				if Flag2 then return end
				Flag2 = true
				local Count1 = Count
				p3.animate(ConstantsModule.LOADING_SCREEN_FADE_OUT_SECONDS, function(A: number)
					-- upvalues: Count1 (copy), Count (upval), Signal2_2 (upval), Flag2 (upval), Flag (upval), DelayedThread (upval), Callback (upval), ObserveAbsoluteSizeResult (upval), RatingDisplay (upval)
					if Count1 ~= Count then return end
					Signal2_2(A)
					
					if A < 1 then return end
					Flag2 = false
					
					if Flag then
						finishDestroy()
					else
						unmount()
					end
				end)
			end
		end
	end
	
	return {
		controller = Controller,
		requestDismiss = function(Key)
			-- upvalues: T (copy), Controller (copy), Keys (ref), Flag (ref), flushPending (copy), Effect (ref), SignalsModule (upval)
			if T[Key] then return end
			T[Key] = true
			Controller.setLoadingReady()
			table.insert(Keys, Key)
			
			if Flag or Controller.getCanDismiss(false) then
				flushPending()
				
				return
			end
			if not Effect then
				Effect = SignalsModule.createEffect(function(p4)
					-- upvalues: Controller (upval), flushPending (upval)
					if Controller.getCanDismiss(p4) then
						task.spawn(flushPending)
					end
				end)
			end
		end,
		registerSlot = function(p4)
			-- upvalues: Connections (copy), v1 (ref), Controller (copy), Signal2_1 (copy), Card2 (copy), placeHolder (copy), disconnectSlot (copy)
			disconnectSlot()
			if v1 and not p4 and Controller.getRemainingMs() > 0 then
				Signal2_1(true)
			end
			v1 = p4
			
			if p4 then
				Signal2_1(false)
				Card2(p4.variant)
				
				for _, PropertyName in { "AbsolutePosition", "AbsoluteSize" } do
					table.insert(Connections, p4.instance:GetPropertyChangedSignal(PropertyName):Connect(placeHolder))
				end
			end
			placeHolder()
		end,
		getCompact = Signal,
		destroy = function()
			-- upvalues: Flag (ref), Connections (copy), flushPending (copy), Effect1 (copy), Flag2 (ref), Callback (ref), Flag3 (ref), Signal1 (copy), Controller (copy), Count (ref), p3 (copy), ConstantsModule (upval), Signal2_2 (copy), DelayedThread (ref), ObserveAbsoluteSizeResult (copy), RatingDisplay (copy), disconnectSlot (copy), unmount (copy), finishDestroy (copy)
			if Flag then return end
			Flag = true
			disconnectSlot()
			flushPending()
			Effect1()
			
			if not Flag2 and (Callback == nil or not (if Flag3 then Controller.getPhase(false) == "Complete" else Signal1(false) and Controller.getPhase(false) == "Complete")) then
				finishDestroy()
			elseif not Flag2 then
				Flag2 = true
				local Count1: number = Count
				p3.animate(ConstantsModule.LOADING_SCREEN_FADE_OUT_SECONDS, function(A: number)
					-- upvalues: Count1 (copy), Count (upval), Signal2_2 (upval), Flag2 (upval), Flag (upval), DelayedThread (upval), Callback (upval), ObserveAbsoluteSizeResult (upval), RatingDisplay (upval)
					if Count1 ~= Count then return end
					Signal2_2(A)
					
					if A < 1 then return end
					Flag2 = false
					
					if Flag then
						finishDestroy()
					else
						unmount()
					end
				end)
			end
		end
	}
end