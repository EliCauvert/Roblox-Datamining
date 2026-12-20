local SignalsModule = require(script:FindFirstAncestor("PageRuntime").Parent.Signals)
local GetRevealOnlyCanvasYModule = require(script.Parent.getRevealOnlyCanvasY)
local GamepadService = game:GetService("GamepadService")
local GuiService = game:GetService("GuiService")
local TweenService = game:GetService("TweenService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")

return function(Callback)
	-- upvalues: GamepadService (copy), GuiService (copy), GetRevealOnlyCanvasYModule (copy), UserGameSettings (copy), TweenService (copy), SignalsModule (copy)
	local TopInset = nil
	local BottomInset = nil
	local RevealOnly = false
	
	local function v9() end
	
	local function follow(Frame: Frame)
		-- upvalues: GamepadService (upval), GuiService (upval), TopInset (ref), BottomInset (ref), RevealOnly (ref), GetRevealOnlyCanvasYModule (upval), UserGameSettings (upval), TweenService (upval), v9 (ref)
		local v1 = nil
		local Y = Frame.AbsolutePosition.Y
		local Y1 = Frame.AbsoluteWindowSize.Y
		local Connections = {
			Frame:GetPropertyChangedSignal("AbsolutePosition"):Connect(function()
				-- upvalues: Y (ref), Frame (copy)
				Y = Frame.AbsolutePosition.Y
			end),
			Frame:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(function()
				-- upvalues: Y1 (ref), Frame (copy)
				Y1 = Frame.AbsoluteWindowSize.Y
			end),
			Frame.SelectionChanged:Connect(function(_, _, Frame1: Frame)
				-- upvalues: Frame (copy), GamepadService (upval), GuiService (upval), v1 (ref), TopInset (upval), BottomInset (upval), Y1 (ref), RevealOnly (upval), GetRevealOnlyCanvasYModule (upval), Y (ref), UserGameSettings (upval), TweenService (upval)
				if Frame1 == nil or not Frame1:IsDescendantOf(Frame) or GamepadService.GamepadCursorEnabled then return end
				if Frame1 ~= GuiService.SelectedCoreObject and Frame1 ~= GuiService.SelectedObject then return end
				if v1 then
					v1:Cancel()
					v1 = nil
				end
				local Callback = TopInset
				local Largest: number = if Callback then math.max(Callback(), 0) else 0
				local Callback1 = BottomInset
				local YDelta = Y1 - (if Callback1 then math.max(Callback1(), 0) else 0)
				local CanvasPosition = Frame.CanvasPosition
				local Y2 = Frame1.AbsolutePosition.Y
				local Y3: number = Frame1.AbsoluteSize.Y
				local RevealOnlyCanvasYModule = if RevealOnly then GetRevealOnlyCanvasYModule(Y2, Y3, CanvasPosition.Y, Y + Largest, YDelta - Largest) else CanvasPosition.Y + Y2 - (Largest + (YDelta - Largest) * 0.5 - Y3 * 0.5 + Y)
				
				if RevealOnlyCanvasYModule == nil then return end
				local _Vector2 = Vector2.new(CanvasPosition.X, RevealOnlyCanvasYModule)
				
				if UserGameSettings.ReducedMotion then
					Frame.CanvasPosition = _Vector2
					
					return
				else
					local Tween = TweenService:Create(Frame, TweenInfo.new(0.4, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), { CanvasPosition = _Vector2 })
					v1 = Tween
					Tween:Play()
				end
			end)
		}
		
		v9 = function()
			-- upvalues: Connections (copy), v1 (ref), v9 (upval)
			for _, connection in Connections do
				connection:Disconnect()
			end
			if v1 then
				v1:Cancel()
			end
			v9 = function() end
		end
	end
	
	local Effect = SignalsModule.createEffect(function(p1)
		-- upvalues: Callback (copy), v9 (ref), follow (copy)
		local CallbackResult = Callback(p1)
		v9()
		
		if CallbackResult ~= nil then
			follow(CallbackResult)
		end
	end)
	
	return {
		setTopInset = function(Value)
			-- upvalues: TopInset (ref)
			TopInset = Value
		end,
		setBottomInset = function(Value)
			-- upvalues: BottomInset (ref)
			BottomInset = Value
		end,
		setRevealOnly = function(Value)
			-- upvalues: RevealOnly (ref)
			RevealOnly = Value
		end,
		destroy = function()
			-- upvalues: Effect (copy), v9 (ref)
			Effect()
			v9()
		end
	}
end