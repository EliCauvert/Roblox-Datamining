local Parent = script:FindFirstAncestor("Components").Parent.Parent
local FoundationModule = require(Parent.Foundation)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local MemoByIdentityModule = require(Parent.DesignTokens.memoByIdentity)
local ControlState = FoundationModule.Enums.ControlState
local CursorType = FoundationModule.Enums.CursorType
local StateLayerAffordance = FoundationModule.Enums.StateLayerAffordance
local config = { Selectable = false }
local config1 = { affordance = StateLayerAffordance.None }
local Callback = MemoByIdentityModule(function(SelectionImageObject)
	return {
		Selectable = true,
		SelectionImageObject = SelectionImageObject
	}
end)
local config2 = { Selectable = true }
local t = {}

for _, Affordance in StateLayerAffordance do
	t[Affordance] = { affordance = Affordance }
end
local function _(p1, Hover)
	-- upvalues: ControlState (copy)
	return Hover == ControlState.Hover or Hover == ControlState.Pressed and p1
end

return function(p1)
	-- upvalues: TypedReactModule (copy), ControlState (copy), TypedFoundationHooksReactModule (copy), CursorType (copy), config (copy), Callback (copy), config2 (copy), FoundationModule (copy), t (copy), StateLayerAffordance (copy), config1 (copy)
	local TrailingHover = p1.trailingHover
	local UseStateResult, UseStateResult2 = TypedReactModule.useState(false)
	local UseResult = TypedReactModule.useCallback(function(Hover)
		-- upvalues: UseStateResult2 (copy), ControlState (upval)
		UseStateResult2(function(p2)
			-- upvalues: Hover (copy), ControlState (upval)
			return Hover == ControlState.Hover or Hover == ControlState.Pressed and p2
		end)
	end, {})
	local UseCursorResult = TypedFoundationHooksReactModule.useCursor(CursorType.RoundedRect)
	local Trailing = if TrailingHover == nil or not UseStateResult then p1.trailing else TrailingHover
	
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = p1.tag or "row auto-y gap-large",
		LayoutOrder = p1.layoutOrder,
		Position = p1.position,
		ZIndex = p1.zIndex,
		Active = p1.onActivated ~= nil,
		onActivated = p1.onActivated,
		onStateChanged = if TrailingHover == nil then nil else UseResult,
		selection = if p1.selectable == true then if UseCursorResult == nil then config2 else Callback(UseCursorResult) else config,
		stateLayer = t[p1.stateLayerAffordance or StateLayerAffordance.None] or config1
	}, {
		LeadingColumn = if p1.leading == nil then nil else TypedReactModule.createElement(FoundationModule.View, { LayoutOrder = 1, tag = p1.leadingTag or "col auto-xy" }, p1.leading),
		ContentColumn = if p1.content == nil then nil else TypedReactModule.createElement(FoundationModule.View, {
			LayoutOrder = 2,
			tag = p1.contentTag or "col fill gap-small auto-xy"
		}, p1.content),
		TrailingColumn = if Trailing then TypedReactModule.createElement(FoundationModule.View, { LayoutOrder = 3, tag = p1.trailingTag or "col auto-xy" }, Trailing) else nil
	})
end