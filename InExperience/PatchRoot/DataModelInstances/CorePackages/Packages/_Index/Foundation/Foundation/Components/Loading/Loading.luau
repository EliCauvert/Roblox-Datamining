-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local IconModule = require(Foundation.Components.Icon)
local ViewModule = require(Foundation.Components.View)
local IconSizeModule = require(Foundation.Enums.IconSize)
local _ = require(Foundation.Components.Types)
local UseRotationModule = require(Foundation.Utility.useRotation)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local Data = {
	testId = "--foundation-loading",
	size = IconSizeModule.Large
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: WithDefaultsModule (copy), Data (copy), UseRotationModule (copy), UseTokensModule (copy), ReactModule (copy), ViewModule (copy), WithCommonPropsModule (copy), IconModule (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, Data)
	
	return ReactModule.createElement(ViewModule, WithCommonPropsModule(WithDefaultsModuleResult, { tag = "auto-xy" }), {
		Icon = ReactModule.createElement(IconModule, {
			name = "icons/graphic/loadingspinner",
			size = WithDefaultsModuleResult.size,
			style = UseTokensModule().DarkMode.Content.Emphasis,
			Rotation = UseRotationModule(),
			ref = Ref,
			testId = `{WithDefaultsModuleResult.testId}--icon`
		})
	})
end))