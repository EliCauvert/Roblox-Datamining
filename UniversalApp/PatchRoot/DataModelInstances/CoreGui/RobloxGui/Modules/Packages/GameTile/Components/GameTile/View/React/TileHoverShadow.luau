local Parent = script:FindFirstAncestor("Components").Parent.Parent
local FoundationModule = require(Parent.Foundation)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local MemoByIdentityModule = require(Parent.DesignTokens.memoByIdentity)
local UseBoundModule = require(Parent.PageRuntime.View.React.useBound)
local Slice = { center = Rect.new(35, 35, 37, 37) }
local Callback = MemoByIdentityModule(function(p1)
	return {
		Color3 = p1.Color.Common.Shadow.Color3,
		Transparency = math.min(1, p1.Color.Common.Shadow.Transparency + 0.25)
	}
end)

return TypedReactModule.memo(function(p1)
	-- upvalues: TypedFoundationHooksReactModule (copy), UseBoundModule (copy), TypedReactModule (copy), FoundationModule (copy), Callback (copy), Slice (copy)
	local UseTokensResult = TypedFoundationHooksReactModule.useTokens()
	local HoverPadding = p1.hoverPadding or UseTokensResult.Padding.Medium
	local XOffset = HoverPadding + 18
	local NewHoverPadding = HoverPadding + 14
	local NewHoverPadding1 = HoverPadding + (p1.containmentPadding or UseTokensResult.Padding.Small) + UseTokensResult.Gap.XSmall
	local Step = p1.step
	local UseBoundModuleResult = UseBoundModule(Step.isShown)
	local MapResult = UseBoundModule(Step.extentHeight):map(function(p2): number
		-- upvalues: NewHoverPadding1 (copy)
		return (math.max(0, (p2 or 0) - NewHoverPadding1))
	end)
	
	return TypedReactModule.createElement(TypedReactModule.Fragment, nil, {
		Shadow = TypedReactModule.createElement(FoundationModule.Image, {
			testId = "--sdui-game-tile-hover-shadow",
			Image = "component_assets/dropshadow_56_8",
			ZIndex = -1,
			Visible = UseBoundModuleResult,
			Position = MapResult:map(function(p2: number): UDim2
				return UDim2.new(0.5, 0, 0.5, p2 / 2 + 2)
			end),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Size = MapResult:map(function(p2): UDim2
				-- upvalues: XOffset (copy), NewHoverPadding (copy)
				return UDim2.new(1, XOffset, 1, NewHoverPadding + p2)
			end),
			imageStyle = Callback(UseTokensResult),
			slice = Slice
		})
	})
end)