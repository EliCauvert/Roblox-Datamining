local ProgressLoading = script:FindFirstAncestor("ProgressLoading")
local Parent = ProgressLoading.Parent
local ReactModule = require(Parent.React)
local ReactRobloxModule = require(Parent.ReactRoblox)
local _ = require(Parent.Foundation)
local SignalsModule = require(Parent.Signals)
local ConstantsModule = require(ProgressLoading.Constants)
local FIntGameJoinRatingPresentTimeoutMsModule = require(ProgressLoading.Flags.FIntGameJoinRatingPresentTimeoutMs)
local LoadingScreenTelemetryModule = require(ProgressLoading.LoadingScreenTelemetry)
local RatingDisplayOverlayModule = require(script.Parent.RatingDisplayOverlay)
local _ = require(script.Parent.RatingDisplayTypes)
local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")
local config = {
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
	animate = function(LOADINGSCREENFADEOUTSECONDS, Callback)
		-- upvalues: RunService (copy)
		local Total = 0
		local Connection = nil
		Connection = RunService.Heartbeat:Connect(function(DeltaTime)
			-- upvalues: Total (ref), LOADINGSCREENFADEOUTSECONDS (copy), Connection (ref), Callback (copy)
			Total += DeltaTime
			local Smallest = math.min(Total / LOADINGSCREENFADEOUTSECONDS, 1)
			
			if Smallest >= 1 then
				Connection:Disconnect()
			end
			Callback(Smallest)
		end)
	end
}

local function _(Frame: Frame)
	return {
		position = Frame.AbsolutePosition,
		size = Frame.AbsoluteSize
	}
end

local _ = function(p1): boolean
	return p1 == "WaitingForPresentation" or p1 == "Displaying"
end

return function(p1, p2)
	-- upvalues: config (copy), CoreGui (copy), SignalsModule (copy), ReactRobloxModule (copy), ReactModule (copy), RatingDisplayOverlayModule (copy), FIntGameJoinRatingPresentTimeoutMsModule (copy), LoadingScreenTelemetryModule (copy), ConstantsModule (copy)
	local Controller = p1.controller
	local P7 = p2 or config
	local RatingDisplay = Instance.new("ScreenGui")
	RatingDisplay.Name = "RatingDisplay"
	RatingDisplay.DisplayOrder = p1.displayOrder
	RatingDisplay.IgnoreGuiInset = true
	RatingDisplay.OnTopOfCoreBlur = true
	RatingDisplay.ScreenInsets = Enum.ScreenInsets.None
	RatingDisplay.Parent = p1.parent or CoreGui
	local Signal, Signal2 = SignalsModule.createSignal(false)
	local ObserveAbsoluteSizeResult = P7.observeAbsoluteSize(RatingDisplay, function(Vector)
		-- upvalues: Signal2 (copy)
		Signal2(Vector.X <= 600 or Vector.Y <= 600)
	end)
	local Signal1, Signal2_1 = SignalsModule.createSignal(nil)
	local t = {}
	local Keys = {}
	local Effect: (() -> ())? = nil
	local Flag = false
	local Flag1 = false
	local v1 = nil
	local Tbl = {}
	local Signal3, Signal2_2 = SignalsModule.createSignal(false)
	local Holder = nil
	local Callback: (() -> ())? = nil
	local DelayedThread = nil
	local Signal4, Signal2_3 = SignalsModule.createSignal(0)
	local Flag2 = false
	local Count = 0
	local Flag3 = false
	
	local function placeHolder()
		-- upvalues: Holder (ref), Flag (ref), v1 (ref), RatingDisplay (copy), Signal3 (copy)
		local Holder1 = Holder
		
		if Flag or not Holder1 then return end
		if v1 then
			local _Instance = v1.instance
			local config = {
				position = _Instance.AbsolutePosition,
				size = _Instance.AbsoluteSize
			}
			local NewPosition = config.position - RatingDisplay.AbsolutePosition + config.size / 2
			Holder1.Position = UDim2.fromOffset(NewPosition.X, NewPosition.Y)
		end
		Holder1.Visible = v1 ~= nil or Signal3(false)
	end
	
	local function _()
		-- upvalues: Tbl (copy)
		for _, Connection in Tbl do
			Connection:Disconnect()
		end
		table.clear(Tbl)
	end
	
	local function setHolder(Value)
		-- upvalues: Holder (ref), placeHolder (copy)
		Holder = Value
		placeHolder()
	end
	
	local function mountOverlay()
		-- upvalues: Flag1 (ref), Flag (ref), Callback (ref), Controller (copy), Signal2_3 (copy), ReactRobloxModule (upval), RatingDisplay (copy), ReactModule (upval), RatingDisplayOverlayModule (upval), Signal1 (copy), Signal (copy), Signal3 (copy), Signal4 (copy), setHolder (copy), DelayedThread (ref), FIntGameJoinRatingPresentTimeoutMsModule (upval), LoadingScreenTelemetryModule (upval)
		Flag1 = false
		
		if not Flag and not Callback then
			local Phase = Controller.getPhase(false)
			
			if Phase == "WaitingForPresentation" or Phase == "Displaying" then
				Signal2_3(0)
				local Root = ReactRobloxModule.createRoot(RatingDisplay)
				Root:render(ReactModule.createElement(RatingDisplayOverlayModule, {
					controller = Controller,
					getBackdropOverlay = Signal1,
					getCompact = Signal,
					getCarried = Signal3,
					getFade = Signal4,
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
				
				return
			end
		end
	end
	
	local _ = function()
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
	
	local _ = function()
		-- upvalues: DelayedThread (ref), Count (ref), Flag2 (ref), Callback (ref), ObserveAbsoluteSizeResult (copy), RatingDisplay (copy)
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
		ObserveAbsoluteSizeResult()
		RatingDisplay:Destroy()
	end
	
	local _ = function(): boolean
		-- upvalues: Callback (ref), Flag3 (ref), Signal3 (copy), Controller (copy)
		return Callback ~= nil and (if Flag3 then Controller.getPhase(false) == "Complete" else Signal3(false) and Controller.getPhase(false) == "Complete")
	end
	
	local _ = function()
		-- upvalues: Flag2 (ref), Count (ref), P7 (copy), ConstantsModule (upval), Signal2_3 (copy), Flag (ref), DelayedThread (ref), Callback (ref), ObserveAbsoluteSizeResult (copy), RatingDisplay (copy)
		if not Flag2 then
			Flag2 = true
			local Count1 = Count
			P7.animate(ConstantsModule.LOADING_SCREEN_FADE_OUT_SECONDS, function(p3: number)
				-- upvalues: Count1 (copy), Count (upval), Signal2_3 (upval), Flag2 (upval), Flag (upval), DelayedThread (upval), Callback (upval), ObserveAbsoluteSizeResult (upval), RatingDisplay (upval)
				if Count1 ~= Count then return end
				Signal2_3(p3)
				
				if p3 < 1 then return end
				Flag2 = false
				
				if Flag then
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
					ObserveAbsoluteSizeResult()
					RatingDisplay:Destroy()
					
					return
				else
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
			end)
			
			return
		end
	end
	
	local Effect1 = SignalsModule.createEffect(function(p3)
		-- upvalues: Controller (copy), Callback (ref), Flag1 (ref), P7 (copy), mountOverlay (copy), Flag3 (ref), Signal3 (copy), Flag2 (ref), Count (ref), ConstantsModule (upval), Signal2_3 (copy), Flag (ref), DelayedThread (ref), ObserveAbsoluteSizeResult (copy), RatingDisplay (copy), v1 (ref)
		local Phase = Controller.getPhase(p3)
		
		if Phase ~= "WaitingForPresentation" and Phase ~= "Displaying" then
			if Callback == nil or not (if Flag3 then Controller.getPhase(false) == "Complete" else Signal3(false) and Controller.getPhase(false) == "Complete") then
				if Phase ~= "Complete" or not v1 then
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
			elseif not Flag2 then
				Flag2 = true
				local Count1: number = Count
				P7.animate(ConstantsModule.LOADING_SCREEN_FADE_OUT_SECONDS, function(p4: number)
					-- upvalues: Count1 (copy), Count (upval), Signal2_3 (upval), Flag2 (upval), Flag (upval), DelayedThread (upval), Callback (upval), ObserveAbsoluteSizeResult (upval), RatingDisplay (upval)
					if Count1 ~= Count then return end
					Signal2_3(p4)
					
					if p4 < 1 then return end
					Flag2 = false
					
					if Flag then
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
						ObserveAbsoluteSizeResult()
						RatingDisplay:Destroy()
						
						return
					else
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
				end)
				
				return
			else
				return
			end
		elseif not Callback and not Flag1 then
			Flag1 = true
			P7.onNextFrame(mountOverlay)
			
			return
		end
	end)
	
	local function flushPending()
		-- upvalues: Effect (ref), Keys (ref), Flag (ref), Flag3 (ref), Callback (ref), Signal3 (copy), Controller (copy), Flag2 (ref), Count (ref), P7 (copy), ConstantsModule (upval), Signal2_3 (copy), DelayedThread (ref), ObserveAbsoluteSizeResult (copy), RatingDisplay (copy)
		if Effect then
			Effect()
			Effect = nil
		end
		local Keys1 = Keys
		Keys = {}
		
		for _, value in Keys1 do
			value()
		end
		if #Keys1 > 0 and not Flag then
			Flag3 = true
			
			if Callback ~= nil and (if Flag3 then Controller.getPhase(false) == "Complete" else Signal3(false) and Controller.getPhase(false) == "Complete") then
				if Flag2 then return end
				Flag2 = true
				local Count1 = Count
				P7.animate(ConstantsModule.LOADING_SCREEN_FADE_OUT_SECONDS, function(p3: number)
					-- upvalues: Count1 (copy), Count (upval), Signal2_3 (upval), Flag2 (upval), Flag (upval), DelayedThread (upval), Callback (upval), ObserveAbsoluteSizeResult (upval), RatingDisplay (upval)
					if Count1 ~= Count then return end
					Signal2_3(p3)
					
					if p3 < 1 then return end
					Flag2 = false
					
					if Flag then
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
						ObserveAbsoluteSizeResult()
						RatingDisplay:Destroy()
						
						return
					else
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
				end)
			end
		end
	end
	
	return {
		controller = Controller,
		requestDismiss = function(Key)
			-- upvalues: t (copy), Controller (copy), Keys (ref), Flag (ref), flushPending (copy), Effect (ref), SignalsModule (upval)
			if t[Key] then return end
			t[Key] = true
			Controller.setLoadingReady()
			table.insert(Keys, Key)
			
			if Flag or Controller.getCanDismiss(false) then
				flushPending()
				
				return
			end
			if not Effect then
				Effect = SignalsModule.createEffect(function(p3)
					-- upvalues: Controller (upval), flushPending (upval)
					if Controller.getCanDismiss(p3) then
						task.spawn(flushPending)
					end
				end)
			end
		end,
		registerSlot = function(p3)
			-- upvalues: Tbl (copy), v1 (ref), Controller (copy), Signal2_2 (copy), Signal2_1 (copy), placeHolder (copy)
			for _, Connection in Tbl do
				Connection:Disconnect()
			end
			table.clear(Tbl)
			
			if v1 and not p3 and Controller.getRemainingMs() > 0 then
				Signal2_2(true)
			end
			v1 = p3
			
			if p3 then
				Signal2_2(false)
				Signal2_1(p3.backdropOverlay)
				
				for _, PropertyName in { "AbsolutePosition", "AbsoluteSize" } do
					table.insert(Tbl, p3.instance:GetPropertyChangedSignal(PropertyName):Connect(placeHolder))
				end
			end
			placeHolder()
		end,
		getCompact = Signal,
		destroy = function()
			-- upvalues: Flag (ref), Tbl (copy), flushPending (copy), Effect1 (copy), Flag2 (ref), Callback (ref), Flag3 (ref), Signal3 (copy), Controller (copy), Count (ref), P7 (copy), ConstantsModule (upval), Signal2_3 (copy), DelayedThread (ref), ObserveAbsoluteSizeResult (copy), RatingDisplay (copy)
			if Flag then return end
			Flag = true
			
			for _, Connection in Tbl do
				Connection:Disconnect()
			end
			table.clear(Tbl)
			flushPending()
			Effect1()
			
			if not Flag2 and (Callback == nil or not (if Flag3 then Controller.getPhase(false) == "Complete" else Signal3(false) and Controller.getPhase(false) == "Complete")) then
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
				ObserveAbsoluteSizeResult()
				RatingDisplay:Destroy()
				
				return
			elseif not Flag2 then
				Flag2 = true
				local Count1: number = Count
				P7.animate(ConstantsModule.LOADING_SCREEN_FADE_OUT_SECONDS, function(p4: number)
					-- upvalues: Count1 (copy), Count (upval), Signal2_3 (upval), Flag2 (upval), Flag (upval), DelayedThread (upval), Callback (upval), ObserveAbsoluteSizeResult (upval), RatingDisplay (upval)
					if Count1 ~= Count then return end
					Signal2_3(p4)
					
					if p4 < 1 then return end
					Flag2 = false
					
					if Flag then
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
						ObserveAbsoluteSizeResult()
						RatingDisplay:Destroy()
						
						return
					else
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
				end)
				
				return
			else
			end
		end
	}
end