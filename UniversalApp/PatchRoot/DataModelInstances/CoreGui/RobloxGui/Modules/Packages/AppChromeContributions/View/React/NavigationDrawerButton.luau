local Parent = script:FindFirstAncestor("AppChromeContributions").Parent
local GetFunction = require(Parent.AppShell.transientRequestsOf).get
local FoundationModule = require(Parent.Foundation)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseTokensFunction = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact).useTokens
local IconName = FoundationModule.Enums.IconName
local IconSize = FoundationModule.Enums.IconSize

local function openDrawer()
	-- upvalues: GetFunction (copy), GetRuntimeHostFunction (copy)
	local GetResult = GetFunction(GetRuntimeHostFunction())
	
	if GetResult then
		GetResult.showDrawer("AppNavRail")
	end
end

local function _(p1)
	return p1.Size.Size_100 + p1.Size.Size_1000 / 2
end

return TypedReactModule.memo(function(_)
	-- upvalues: UseTokensFunction (copy), TypedReactModule (copy), FoundationModule (copy), openDrawer (copy), IconName (copy), IconSize (copy)
	local UseTokensResult = UseTokensFunction()
	
	return TypedReactModule.createElement(FoundationModule.View, {
		Selectable = true,
		testId = "core-ui-flyout-hamburger",
		Size = UDim2.fromOffset(UseTokensResult.Size.Size_900, UseTokensResult.Size.Size_1000),
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.fromOffset(UseTokensResult.Size.Size_100 + UseTokensResult.Size.Size_1000 / 2, 0),
		onActivated = openDrawer
	}, {
		Hamburger = TypedReactModule.createElement(FoundationModule.Icon, {
			name = IconName.ThreeBarsHorizontal,
			size = IconSize.Large,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5)
		})
	})
end)