local SignalsModule = require(script:FindFirstAncestor("CollectionViews").Parent.Signals)
local ScrollButtonsModule = require(script.Parent.scrollButtons)
local TweenService = game:GetService("TweenService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")

return function(Callback)
	-- upvalues: SignalsModule (copy), ScrollButtonsModule (copy), UserGameSettings (copy), TweenService (copy)
	local Signal, Signal2 = SignalsModule.createSignal(false)
	local Signal1, Signal2_1 = SignalsModule.createSignal(Callback().canShowScrollButtons)
	local ClampIndexResult = 0
	local v1 = nil
	local X = nil
	
	local function _(p1)
		-- upvalues: Callback (copy), ClampIndexResult (ref), ScrollButtonsModule (upval)
		local CallbackResult = Callback()
		ClampIndexResult = ScrollButtonsModule.clampIndex(p1, CallbackResult.itemCount, CallbackResult.columnCount)
		
		return ClampIndexResult
	end
	
	local _ = function(ScrollFrame): boolean
		if ScrollFrame == nil or ScrollFrame.AbsoluteWindowSize.X <= 0 then
			return false
		else
			local Largest = math.max(0, ScrollFrame.AbsoluteCanvasSize.X - ScrollFrame.AbsoluteWindowSize.X)
			
			return Largest > 0 and Largest <= ScrollFrame.CanvasPosition.X
		end
	end
	
	local function updateEnabled()
		-- upvalues: Callback (copy), Signal2 (copy), Signal2_1 (copy), ClampIndexResult (ref), ScrollButtonsModule (upval)
		local CallbackResult = Callback()
		
		if not CallbackResult.canShowScrollButtons then
			Signal2(false)
			Signal2_1(false)
			
			return
		end
		Signal2(ClampIndexResult > 0)
		local v2 = false
		
		if ClampIndexResult < ScrollButtonsModule.getMaxIndex(CallbackResult.itemCount, CallbackResult.columnCount) then
			local Frame = CallbackResult.frame
			local IsXAbove = nil
			
			if Frame == nil or Frame.AbsoluteWindowSize.X <= 0 then
				IsXAbove = false
			else
				local Largest = math.max(0, Frame.AbsoluteCanvasSize.X - Frame.AbsoluteWindowSize.X)
				IsXAbove = Largest > 0 and Largest <= Frame.CanvasPosition.X
			end
			v2 = not IsXAbove
		end
		Signal2_1(v2)
	end
	
	local function moveCanvasToIndex(ClampIndexResult, p1)
		-- upvalues: Callback (copy), v1 (ref), X (ref), updateEnabled (copy), UserGameSettings (upval), TweenService (upval)
		local CallbackResult = Callback()
		local Frame = CallbackResult.frame
		
		if Frame == nil then return end
		local _Vector2 = Vector2.new(ClampIndexResult * CallbackResult.spacePerItem, Frame.CanvasPosition.Y)
		
		if not p1 and v1 ~= nil and X == _Vector2.X then
			updateEnabled()
			
			return
		end
		if p1 and not UserGameSettings.ReducedMotion then
			if v1 then
				v1:Cancel()
			end
			local Tween = TweenService:Create(Frame, TweenInfo.new(CallbackResult.scrollDurationSec or 0.75, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut), { CanvasPosition = _Vector2 })
			v1 = Tween
			X = _Vector2.X
			Tween.Completed:Connect(function()
				-- upvalues: v1 (upval), Tween (copy), X (upval)
				if v1 == Tween then
					v1 = nil
					X = nil
				end
			end)
			Tween:Play()
			
			return
		else
			if v1 then
				v1:Cancel()
				v1 = nil
				X = nil
			end
			Frame.CanvasPosition = _Vector2
			updateEnabled()
		end
	end
	
	return {
		isLeftEnabled = Signal,
		isRightEnabled = Signal1,
		scrollLeft = function()
			-- upvalues: moveCanvasToIndex (copy), ClampIndexResult (ref), Callback (copy), ScrollButtonsModule (upval)
			local RoundedDelta = math.round(ClampIndexResult) - Callback().columnCount
			local CallbackResult = Callback()
			ClampIndexResult = ScrollButtonsModule.clampIndex(RoundedDelta, CallbackResult.itemCount, CallbackResult.columnCount)
			moveCanvasToIndex(ClampIndexResult, true)
		end,
		scrollRight = function()
			-- upvalues: moveCanvasToIndex (copy), ClampIndexResult (ref), Callback (copy), ScrollButtonsModule (upval)
			local NewRounded = math.round(ClampIndexResult) + Callback().columnCount
			local CallbackResult = Callback()
			ClampIndexResult = ScrollButtonsModule.clampIndex(NewRounded, CallbackResult.itemCount, CallbackResult.columnCount)
			moveCanvasToIndex(ClampIndexResult, true)
		end,
		sync = function()
			-- upvalues: ClampIndexResult (ref), Callback (copy), ScrollButtonsModule (upval), v1 (ref), X (ref), updateEnabled (copy)
			local ClampIndexResult1 = ClampIndexResult
			local CallbackResult = Callback()
			ClampIndexResult = ScrollButtonsModule.clampIndex(ClampIndexResult1, CallbackResult.itemCount, CallbackResult.columnCount)
			
			if Callback().canShowScrollButtons then
				local ClampIndexResult2 = ClampIndexResult
				local CallbackResult1 = Callback()
				local Frame = CallbackResult1.frame
				
				if Frame ~= nil then
					local _Vector2 = Vector2.new(ClampIndexResult2 * CallbackResult1.spacePerItem, Frame.CanvasPosition.Y)
					
					if v1 == nil or X ~= _Vector2.X then
						if v1 then
							v1:Cancel()
							v1 = nil
							X = nil
						end
						Frame.CanvasPosition = _Vector2
						updateEnabled()
					else
						updateEnabled()
					end
				end
			end
			updateEnabled()
		end,
		attach = function(Object)
			-- upvalues: ClampIndexResult (ref), Callback (copy), ScrollButtonsModule (upval), updateEnabled (copy), v1 (ref)
			local Connections = {
				Object:GetPropertyChangedSignal("CanvasSize"):Connect(function()
					-- upvalues: ClampIndexResult (upval), Callback (upval), ScrollButtonsModule (upval), updateEnabled (upval)
					local ClampIndexResult1 = ClampIndexResult
					local CallbackResult = Callback()
					ClampIndexResult = ScrollButtonsModule.clampIndex(ClampIndexResult1, CallbackResult.itemCount, CallbackResult.columnCount)
					updateEnabled()
				end),
				Object:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
					-- upvalues: Callback (upval), v1 (upval), ClampIndexResult (upval), Object (copy), ScrollButtonsModule (upval), updateEnabled (upval)
					local CallbackResult = Callback()
					
					if v1 == nil and CallbackResult.spacePerItem > 0 then
						ClampIndexResult = Object.CanvasPosition.X / CallbackResult.spacePerItem
					end
					local ClampIndexResult1 = ClampIndexResult
					local CallbackResult1 = Callback()
					ClampIndexResult = ScrollButtonsModule.clampIndex(ClampIndexResult1, CallbackResult1.itemCount, CallbackResult1.columnCount)
					updateEnabled()
				end)
			}
			
			return function()
				-- upvalues: Connections (copy)
				for _, connection in Connections do
					connection:Disconnect()
				end
			end
		end
	}
end