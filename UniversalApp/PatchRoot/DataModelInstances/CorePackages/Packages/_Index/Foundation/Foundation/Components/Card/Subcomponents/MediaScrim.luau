-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local _ = require(Foundation.Enums.MediaScrimType)
local ViewModule = require(Foundation.Components.View)
local GetTestIdTagModule = require(Foundation.Utility.getTestIdTag)
local UseScrimGradientVariantsModule = require(script.Parent.Parent.useScrimGradientVariants)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)

return function(p1)
	-- upvalues: UseTokensModule (copy), UseScrimGradientVariantsModule (copy), ReactModule (copy), ViewModule (copy), GetTestIdTagModule (copy)
	local UseTokensModuleResult = UseTokensModule()
	local UseScrimGradientVariantsModuleResult = UseScrimGradientVariantsModule(UseTokensModuleResult, p1.scrimType)
	
	return ReactModule.createElement(ViewModule, {
		tag = p1.tag,
		backgroundStyle = UseTokensModuleResult.Color.Surface.Surface_0,
		testId = p1.testId
	}, {
		Gradient = ReactModule.createElement("UIGradient", {
			Rotation = UseScrimGradientVariantsModuleResult.rotation,
			Transparency = UseScrimGradientVariantsModuleResult.transparency,
			[ReactModule.Tag] = GetTestIdTagModule(p1.testId, "gradient")
		})
	})
end