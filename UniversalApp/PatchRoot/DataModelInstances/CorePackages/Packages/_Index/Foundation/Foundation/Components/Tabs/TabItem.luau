-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ReactModule = require(Parent.React)
local _ = require(Parent.BuilderIcons)
local FillBehaviorModule = require(Foundation.Enums.FillBehavior)
local _ = require(Foundation.Enums.InputSize)
local _ = require(Foundation.Enums.StatusIndicatorShape)
local _ = require(Foundation.Enums.StatusIndicatorVariant)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local ConstantsModule = require(Foundation.Constants)
local TabItemAccessoryModule = require(script.Parent.TabItemAccessory)
local TabItemAccessory = TabItemAccessoryModule.TabItemAccessory
local ResolveFunction = TabItemAccessoryModule.resolve
local UseTabItemVariantsModule = require(script.Parent.useTabItemVariants)

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: UseTokensModule (copy), FillBehaviorModule (copy), UseTabItemVariantsModule (copy), ReactModule (copy), ResolveFunction (copy), ViewModule (copy), ConstantsModule (copy), TabItemAccessory (copy), TextModule (copy)
	local UseTokensModuleResult = UseTokensModule()
	local Default = if p1.isActive then UseTokensModuleResult.Color.Content.Default else UseTokensModuleResult.Color.Content.Emphasis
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
				contentStyle = Default,
				iconSize = UseTabItemVariantsModuleResult.icon.size,
				testId = `{p1.testId}--leading`
			}) else nil,
			Text = ReactModule.createElement(TextModule, {
				LayoutOrder = 2,
				Text = p1.text,
				style = Default,
				tag = UseTabItemVariantsModuleResult.text.tag
			}),
			Trailing = if ResolveResult2 then ReactModule.createElement(TabItemAccessory, {
				LayoutOrder = 3,
				accessory = ResolveResult2,
				contentStyle = Default,
				iconSize = UseTabItemVariantsModuleResult.icon.size,
				testId = `{p1.testId}--trailing`
			}) else nil
		})
	})
end))