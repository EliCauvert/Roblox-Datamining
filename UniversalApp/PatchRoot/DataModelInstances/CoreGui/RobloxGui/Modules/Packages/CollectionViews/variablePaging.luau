local SignalsModule = require(script:FindFirstAncestor("CollectionViews").Parent.Signals)
local VariableItemWidthPagingModule = require(script.Parent.variableItemWidthPaging)
local TweenService = game:GetService("TweenService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")

return function(Callback)
	-- upvalues: SignalsModule (copy), VariableItemWidthPagingModule (copy), UserGameSettings (copy), TweenService (copy)
	local v1 = nil
	local v2 = 0
	local ScrollIndex = 0
	
	local function _()
		-- upvalues: Callback (copy), v2 (ref)
		local Frame = Callback().frame
		
		if Frame then
			return v2 > 0, v2 < Frame.AbsoluteCanvasSize.X - Frame.AbsoluteSize.X
		else
			return false, false
		end
	end
	
	local Signal, Signal2 = SignalsModule.createSignal(v2 > 0)
	local Signal1, Signal2_1 = SignalsModule.createSignal(Callback().itemCount > 0)
	
	local function page(p1)
		-- upvalues: Callback (copy), VariableItemWidthPagingModule (upval), ScrollIndex (ref), v1 (ref), v2 (ref), UserGameSettings (upval), TweenService (upval), Signal2 (copy), Signal2_1 (copy)
		local CallbackResult = Callback()
		local Frame = CallbackResult.frame
		
		if Frame == nil then return end
		local X = Frame.AbsoluteSize.X
		local Target = VariableItemWidthPagingModule.getTarget(p1, ScrollIndex, CallbackResult.itemCount, CallbackResult.readItemWidths(), CallbackResult.itemPadding, X)
		ScrollIndex = Target.scrollIndex
		local ClampCanvasXResult = VariableItemWidthPagingModule.clampCanvasX(Target.canvasX, Frame.AbsoluteCanvasSize.X, X)
		local _Vector2 = Vector2.new(ClampCanvasXResult, 0)
		
		if v1 then
			v1:Cancel()
		end
		v2 = ClampCanvasXResult
		
		if UserGameSettings.ReducedMotion then
			Frame.CanvasPosition = _Vector2
		else
			local Tween = TweenService:Create(Frame, TweenInfo.new(CallbackResult.scrollSpeed or 0.75, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut), { CanvasPosition = _Vector2 })
			v1 = Tween
			Tween:Play()
		end
		local Frame1 = Callback().frame
		local Flag = nil
		local IsXAbove = nil
		
		if Frame1 then
			Flag = v2 > 0
			IsXAbove = v2 < Frame1.AbsoluteCanvasSize.X - Frame1.AbsoluteSize.X
		else
			Flag = false
			IsXAbove = false
		end
		Signal2(Flag)
		Signal2_1(IsXAbove)
	end
	
	return {
		isLeftEnabled = Signal,
		isRightEnabled = Signal1,
		scrollLeft = function()
			-- upvalues: page (copy)
			page(-1)
		end,
		scrollRight = function()
			-- upvalues: page (copy)
			page(1)
		end,
		updateEnabled = function()
			-- upvalues: Callback (copy), v2 (ref), Signal2 (copy), Signal2_1 (copy)
			local Frame = Callback().frame
			local Flag = nil
			local IsXAbove = nil
			
			if Frame then
				Flag = v2 > 0
				IsXAbove = v2 < Frame.AbsoluteCanvasSize.X - Frame.AbsoluteSize.X
			else
				Flag = false
				IsXAbove = false
			end
			Signal2(Flag)
			Signal2_1(IsXAbove)
		end
	}
end