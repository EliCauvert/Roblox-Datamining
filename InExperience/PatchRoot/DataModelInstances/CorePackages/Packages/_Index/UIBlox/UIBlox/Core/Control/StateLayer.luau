-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.0ms ]]

local Parent = script.Parent
local Parent1 = Parent.Parent
local Parent2 = Parent1.Parent
local Parent3 = Parent2.Parent
local ReactModule = require(Parent3.React)
local CryoModule = require(Parent3.Cryo)
local UseStyleModule = require(Parent1.Style.useStyle)
local UseCursorModule = require(Parent2.App.SelectionCursor.useCursor)
local InteractableModule = require(Parent.Interactable)
local ControlStateModule = require(Parent.Enum.ControlState)
local Config = {
	isDisabled = false,
	selectable = true,
	affordance = "Background",
	stateStyle = "Standard",
	anchorPoint = Vector2.new(0.5, 0.5),
	position = UDim2.fromScale(0.5, 0.5),
	size = UDim2.fromScale(1, 1),
	outset = {
		top = UDim.new(0, 0),
		right = UDim.new(0, 0),
		bottom = UDim.new(0, 0),
		left = UDim.new(0, 0)
	}
}
local RawValueResult = ControlStateModule.Initialize.rawValue()
local Map = {
	[ControlStateModule.Initialize.rawValue()] = "Idle",
	[ControlStateModule.Default.rawValue()] = "Idle",
	[ControlStateModule.Pressed.rawValue()] = "Press",
	[ControlStateModule.Hover.rawValue()] = "Hover",
	[ControlStateModule.Selected.rawValue()] = "Idle",
	[ControlStateModule.SelectedPressed.rawValue()] = "Press",
	[ControlStateModule.Disabled.rawValue()] = "Idle"
}

local function getStateTokens(Tokens, StateStyle) --[[ Line: 86 | Recovered 1 call inlined by the compiler ]]
	return if StateStyle == "Standard" then Tokens.Color.State elseif StateStyle == "Inverse" then Tokens.Inverse.State elseif StateStyle == "Lighten" then Tokens.DarkMode.State else Tokens.LightMode.State
end

return ReactModule.memo((ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: CryoModule (copy), Config (copy), UseStyleModule (copy), Map (copy), RawValueResult (copy), ReactModule (copy), UseCursorModule (copy), InteractableModule (copy), getStateTokens (copy)
	local JoinResult = CryoModule.Dictionary.join(Config, p1)
	local Tokens = UseStyleModule().Tokens
	local StateStyle = JoinResult.stateStyle
	local StateTokens = getStateTokens(Tokens, StateStyle)
	local StateToken = StateTokens[Map[RawValueResult]]
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(StateToken.Color3)
	local UseBindingResult1, UseBindingResult2_1 = ReactModule.useBinding(StateToken.Transparency)
	local UseCursorModuleResult = UseCursorModule(JoinResult.cornerRadius)
	local Properties = {
		BackgroundTransparency = 1,
		ref = Ref,
		AnchorPoint = JoinResult.anchorPoint,
		Position = JoinResult.position,
		Size = JoinResult.size,
		LayoutOrder = JoinResult.layoutOrder,
		ZIndex = JoinResult.zIndex
	}
	local T = {}
	
	if JoinResult.cornerRadius ~= nil then
		T.UICorner = ReactModule.createElement("UICorner", { CornerRadius = JoinResult.cornerRadius })
	end
	if JoinResult.affordance == "Border" then
		T.UIStroke = ReactModule.createElement("UIStroke", {
			Thickness = Tokens.Stroke.Standard,
			Color = UseBindingResult,
			Transparency = UseBindingResult1
		})
		Properties.BackgroundTransparency = 1
	elseif JoinResult.affordance == "Background" then
		Properties.BackgroundColor3 = UseBindingResult
		Properties.BackgroundTransparency = UseBindingResult1
	end
	local Outset = JoinResult.outset
	T.Button = ReactModule.createElement(InteractableModule, {
		Size = UDim2.new(1 + Outset.left.Scale + Outset.right.Scale, Outset.left.Offset + Outset.right.Offset, 1 + Outset.top.Scale + Outset.bottom.Scale, Outset.top.Offset + Outset.bottom.Offset),
		Position = UDim2.new(-Outset.left.Scale, -Outset.left.Offset, -Outset.top.Scale, -Outset.top.Offset),
		BackgroundTransparency = 1,
		Selectable = not JoinResult.isDisabled and JoinResult.selectable,
		SelectionImageObject = UseCursorModuleResult,
		[ReactModule.Event.Activated] = JoinResult.onActivated,
		onStateChanged = ReactModule.useCallback(function(p2, p3)
			-- upvalues: StateTokens (copy), Map (upval), UseBindingResult2 (copy), UseBindingResult2_1 (copy), JoinResult (copy)
			local StateToken = StateTokens[Map[p3.rawValue()]]
			UseBindingResult2(StateToken.Color3)
			UseBindingResult2_1(StateToken.Transparency)
			
			if JoinResult.onStateChanged then
				JoinResult.onStateChanged(p2, p3)
			end
		end, {
			StateTokens,
			UseBindingResult2,
			UseBindingResult2_1,
			JoinResult.onStateChanged
		}),
		isDisabled = JoinResult.isDisabled,
		userInteractionEnabled = not JoinResult.isDisabled
	})
	
	return ReactModule.createElement("Frame", Properties, T)
end)))