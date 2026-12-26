-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local StatusBadgeShapeModule = require(Foundation.Enums.StatusBadgeShape)
local StatusBadgeSizeModule = require(Foundation.Enums.StatusBadgeSize)
local StatusBadgeVariantModule = require(Foundation.Enums.StatusBadgeVariant)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseScaledValueModule = require(Foundation.Utility.useScaledValue)
local UseStatusBadgeVariantsModule = require(script.Parent.useStatusBadgeVariants)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local Data = {
	testId = "--foundation-status-badge",
	variant = StatusBadgeVariantModule.Standard,
	shape = StatusBadgeShapeModule.Utility,
	size = StatusBadgeSizeModule.Small
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: WithDefaultsModule (copy), Data (copy), UseTokensModule (copy), UseStatusBadgeVariantsModule (copy), UseScaledValueModule (copy), ReactModule (copy), ViewModule (copy), WithCommonPropsModule (copy), TextModule (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, Data)
	local UseStatusBadgeVariantsModuleResult = UseStatusBadgeVariantsModule(UseTokensModule(), WithDefaultsModuleResult.variant, WithDefaultsModuleResult.shape, WithDefaultsModuleResult.size)
	local UseScaledValueModuleResult = UseScaledValueModule(200)
	
	return ReactModule.createElement(ViewModule, WithCommonPropsModule(WithDefaultsModuleResult, {
		tag = UseStatusBadgeVariantsModuleResult.container.tag,
		ref = Ref
	}), {
		Content = ReactModule.createElement(ViewModule, {
			LayoutOrder = 1,
			tag = UseStatusBadgeVariantsModuleResult.content.tag,
			layout = if UseStatusBadgeVariantsModuleResult.content.gap then {
				FillDirection = Enum.FillDirection.Horizontal,
				Padding = UDim.new(0, UseStatusBadgeVariantsModuleResult.content.gap)
			} else nil,
			testId = `{WithDefaultsModuleResult.testId}--content`
		}, {
			StatusLight = ReactModule.createElement(ViewModule, {
				LayoutOrder = 1,
				tag = UseStatusBadgeVariantsModuleResult.statusLight.tag,
				testId = `{WithDefaultsModuleResult.testId}--status-light`
			}, {
				Dot = ReactModule.createElement(ViewModule, {
					LayoutOrder = 1,
					tag = UseStatusBadgeVariantsModuleResult.dot.tag,
					testId = `{WithDefaultsModuleResult.testId}--dot`
				})
			}),
			Text = ReactModule.createElement(TextModule, {
				LayoutOrder = 2,
				Text = WithDefaultsModuleResult.text,
				tag = UseStatusBadgeVariantsModuleResult.text.tag,
				textStyle = UseStatusBadgeVariantsModuleResult.text.style,
				sizeConstraint = {
					MaxSize = Vector2.new(UseScaledValueModuleResult, math.huge)
				},
				testId = `{WithDefaultsModuleResult.testId}--text`
			})
		})
	})
end))