-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local Components = Foundation.Components
local TextModule = require(Components.Text)
local _ = require(Components.Types)
local ViewModule = require(Components.View)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local InputPlacementModule = require(Foundation.Enums.InputPlacement)
local InputSizeModule = require(Foundation.Enums.InputSize)
local InputGroupContextModule = require(script.Parent.InputGroupContext)
local UseInputGroupVariantsModule = require(script.Parent.useInputGroupVariants)
local Data = {
	testId = "--foundation-internal-input-group",
	size = InputSizeModule.Medium,
	placement = InputPlacementModule.Start
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: WithDefaultsModule (copy), Data (copy), UseTokensModule (copy), UseInputGroupVariantsModule (copy), ReactModule (copy), ViewModule (copy), WithCommonPropsModule (copy), InputGroupContextModule (copy), TextModule (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, Data)
	local UseInputGroupVariantsModuleResult = UseInputGroupVariantsModule(UseTokensModule(), WithDefaultsModuleResult.size)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: WithDefaultsModuleResult (copy)
		return {
			size = WithDefaultsModuleResult.size,
			placement = WithDefaultsModuleResult.placement
		}
	end, {
		WithDefaultsModuleResult.size,
		WithDefaultsModuleResult.placement
	})
	
	return ReactModule.createElement(ViewModule, WithCommonPropsModule(WithDefaultsModuleResult, {
		tag = UseInputGroupVariantsModuleResult.container.tag,
		ref = Ref
	}), {
		InputGroupContext = ReactModule.createElement(InputGroupContextModule.Provider, { value = UseMemoResult }, {
			GroupLabel = if WithDefaultsModuleResult.legend == nil or WithDefaultsModuleResult.legend == "" then nil else ReactModule.createElement(TextModule, {
				LayoutOrder = 0,
				Text = WithDefaultsModuleResult.legend,
				tag = UseInputGroupVariantsModuleResult.legend.tag,
				testId = `{WithDefaultsModuleResult.testId}--label`
			}),
			Children = ReactModule.createElement(ViewModule, {
				LayoutOrder = 1,
				tag = UseInputGroupVariantsModuleResult.children.tag
			}, WithDefaultsModuleResult.children)
		})
	})
end))