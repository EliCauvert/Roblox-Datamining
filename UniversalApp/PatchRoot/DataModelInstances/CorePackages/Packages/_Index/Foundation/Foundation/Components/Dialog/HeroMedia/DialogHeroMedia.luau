-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local ConstantsModule = require(Foundation.Constants)
local ImageModule = require(Foundation.Components.Image)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local _ = require(Foundation.Enums.DialogSize)
local UseDialogModule = require(script.Parent.Parent.useDialog)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local UseDialogVariantsFunction = require(script.Parent.Parent.useDialogVariants).useDialogVariants
local Config = { height = UDim.new(1, 0) }

return function(p1)
	-- upvalues: WithDefaultsModule (copy), Config (copy), UseDialogModule (copy), UseDialogVariantsFunction (copy), ReactModule (copy), ViewModule (copy), ConstantsModule (copy), ImageModule (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, Config)
	local UseDialogModuleResult = UseDialogModule()
	local UseDialogVariantsResult = UseDialogVariantsFunction()
	ReactModule.useEffect(function()
		-- upvalues: UseDialogModuleResult (copy)
		UseDialogModuleResult.setHasHeroMedia(true)
		
		return function()
			-- upvalues: UseDialogModuleResult (upval)
			UseDialogModuleResult.setHasHeroMedia(false)
		end
	end, {})
	local OffsetX: number = UseDialogVariantsResult.heroMedia.offsetX
	
	return ReactModule.createElement(ViewModule, {
		tag = UseDialogVariantsResult.heroMediaWrapper.tag,
		LayoutOrder = ConstantsModule.MIN_LAYOUT_ORDER,
		testId = `{UseDialogModuleResult.testId}--hero-media`
	}, {
		Image = ReactModule.createElement(ImageModule, {
			Image = WithDefaultsModuleResult.media,
			imageStyle = WithDefaultsModuleResult.mediaStyle,
			backgroundStyle = WithDefaultsModuleResult.backgroundStyle,
			tag = UseDialogVariantsResult.heroMedia.tag,
			aspectRatio = WithDefaultsModuleResult.aspectRatio,
			ScaleType = WithDefaultsModuleResult.scaleType,
			testId = `{UseDialogModuleResult.testId}--hero-media-image`,
			Position = UDim2.fromOffset(-OffsetX, 0),
			Size = UDim2.new(1, OffsetX * 2, WithDefaultsModuleResult.height.Scale, WithDefaultsModuleResult.height.Offset)
		})
	})
end