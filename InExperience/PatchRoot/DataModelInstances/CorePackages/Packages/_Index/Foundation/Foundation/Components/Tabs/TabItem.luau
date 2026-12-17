local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ReactModule = require(Parent.React)
local _ = require(Parent.BuilderIcons)
local ControlStateModule = require(Foundation.Enums.ControlState)
local FillBehaviorModule = require(Foundation.Enums.FillBehavior)
local _ = require(Foundation.Enums.InputSize)
local StateLayerAffordanceModule = require(Foundation.Enums.StateLayerAffordance)
local _ = require(Foundation.Enums.StatusIndicatorShape)
local _ = require(Foundation.Enums.StatusIndicatorVariant)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local ConstantsModule = require(Foundation.Constants)
local FlagsModule = require(Foundation.Utility.Flags)
local TabItemAccessoryModule = require(script.Parent.TabItemAccessory)
local TabItemAccessory = TabItemAccessoryModule.TabItemAccessory
local ResolveFunction = TabItemAccessoryModule.resolve
local UseTabItemVariantsModule = require(script.Parent.useTabItemVariants)
local config = {
	[ControlStateModule.Hover] = true,
	[ControlStateModule.Pressed] = true,
	[ControlStateModule.Selected] = true,
	[ControlStateModule.SelectedPressed] = true
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: UseTokensModule (copy), FlagsModule (copy), ReactModule (copy), config (copy), FillBehaviorModule (copy), UseTabItemVariantsModule (copy), ResolveFunction (copy), ViewModule (copy), ConstantsModule (copy), StateLayerAffordanceModule (copy), TabItemAccessory (copy), TextModule (copy)
	local UseTokensModuleResult = UseTokensModule()
	local UseResult = nil
	local MapResult = nil
	
	if FlagsModule.FoundationTabsSpecRefresh then
		local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(false)
		UseResult = ReactModule.useCallback(function(p2)
			-- upvalues: UseBindingResult2 (copy), config (upval)
			UseBindingResult2(config[p2] == true)
		end, {})
		MapResult = UseBindingResult:map(function(p2)
			-- upvalues: p1 (copy), UseTokensModuleResult (copy)
			return if p1.isActive or p2 and not p1.isDisabled then UseTokensModuleResult.Color.Content.Emphasis else UseTokensModuleResult.Color.Content.Default
		end)
	else
		MapResult = if p1.isActive then UseTokensModuleResult.Color.Content.Default else UseTokensModuleResult.Color.Content.Emphasis
	end
	local UseTabItemVariantsModuleResult = UseTabItemVariantsModule(UseTokensModuleResult, p1.size, p1.fillBehavior == FillBehaviorModule.Fill)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseTokensModuleResult (copy)
		return {
			offset = 0,
			radius = UDim.new(0, 0),
			borderWidth = UseTokensModuleResult.Stroke.Thicker
		}
	end, { UseTokensModuleResult })
	local ResolveResult, ResolveResult2 = ResolveFunction(p1.leading, p1.trailing, p1.icon, p1.indicator)
	
	return ReactModule.createElement(ViewModule, {
		tag = UseTabItemVariantsModuleResult.container.tag,
		GroupTransparency = if p1.isDisabled then ConstantsModule.DISABLED_TRANSPARENCY else nil,
		testId = p1.testId
	}, {
		Interactive = ReactModule.createElement(ViewModule, {
			LayoutOrder = 1,
			Size = UDim2.fromScale(1, 1),
			onActivated = function()
				-- upvalues: p1 (copy)
				p1.onActivated(p1.id)
			end,
			onStateChanged = if FlagsModule.FoundationTabsSpecRefresh then UseResult else nil,
			stateLayer = if FlagsModule.FoundationTabsSpecRefresh then { affordance = StateLayerAffordanceModule.None } else nil,
			selection = { Selectable = not p1.isDisabled },
			cursor = UseMemoResult,
			isDisabled = p1.isDisabled,
			ref = Ref
		}),
		Content = ReactModule.createElement(ViewModule, {
			LayoutOrder = 2,
			tag = UseTabItemVariantsModuleResult.content.tag,
			Size = UseTabItemVariantsModuleResult.content.Size
		}, {
			Leading = if ResolveResult then ReactModule.createElement(TabItemAccessory, {
				LayoutOrder = 1,
				accessory = ResolveResult,
				contentStyle = MapResult,
				iconSize = UseTabItemVariantsModuleResult.icon.size,
				testId = `{p1.testId}--leading`
			}) else nil,
			Text = ReactModule.createElement(TextModule, {
				LayoutOrder = 2,
				Text = p1.text,
				textStyle = if FlagsModule.FoundationTabsSpecRefresh then MapResult else nil,
				style = MapResult,
				tag = UseTabItemVariantsModuleResult.text.tag
			}),
			Trailing = if ResolveResult2 then ReactModule.createElement(TabItemAccessory, {
				LayoutOrder = 3,
				accessory = ResolveResult2,
				contentStyle = MapResult,
				iconSize = UseTabItemVariantsModuleResult.icon.size,
				testId = `{p1.testId}--trailing`
			}) else nil
		})
	})
end))