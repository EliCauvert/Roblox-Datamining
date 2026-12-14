local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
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
local config = { height = UDim.new(1, 0) }

return function(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), UseDialogModule (copy), UseDialogVariantsFunction (copy), ReactModule (copy), ImageModule (copy), ViewModule (copy), ConstantsModule (copy)
	local UseDialogModuleResult = nil
	local CResult = ReactCompilerRuntimeModule.c(15)
	local CResultEntry = CResult[2]
	
	if CResult[1] ~= p1 then
		CResultEntry = WithDefaultsModule(p1, config)
		CResult[1] = p1
		CResult[2] = CResultEntry
	end
	UseDialogModuleResult = UseDialogModule()
	local UseDialogVariantsResult = UseDialogVariantsFunction()
	ReactModule.useEffect(function()
		-- upvalues: UseDialogModuleResult (ref)
		UseDialogModuleResult.setHasHeroMedia(true)
		
		return function()
			-- upvalues: UseDialogModuleResult (upval)
			UseDialogModuleResult.setHasHeroMedia(false)
		end
	end, {})
	local OffsetX: number = UseDialogVariantsResult.heroMedia.offsetX
	local Tag = UseDialogVariantsResult.heroMediaWrapper.tag
	local Text = ("" .. tostring(UseDialogModuleResult.testId)) .. "--hero-media"
	local Media = CResultEntry.media
	local MediaStyle = CResultEntry.mediaStyle
	local BackgroundStyle = CResultEntry.backgroundStyle
	local Tag1 = UseDialogVariantsResult.heroMedia.tag
	local AspectRatio = CResultEntry.aspectRatio
	local ScaleType = CResultEntry.scaleType
	local Text1 = ("" .. tostring(UseDialogModuleResult.testId)) .. "--hero-media-image"
	local _UDim2 = UDim2.fromOffset(-OffsetX, 0)
	local _UDim2_1 = UDim2.new(1, OffsetX * 2, CResultEntry.height.Scale, CResultEntry.height.Offset)
	local _ = CResult[14]
	local CResultEntry1 = CResult[15]
	
	if CResult[3] ~= AspectRatio or CResult[4] ~= BackgroundStyle or CResult[5] ~= Media or CResult[6] ~= MediaStyle or CResult[7] ~= ScaleType or CResult[8] ~= Tag1 or CResult[9] ~= Tag or CResult[10] ~= Text or CResult[11] ~= Text1 or CResult[12] ~= _UDim2 or CResult[13] ~= _UDim2_1 then
		local JsxResult = ReactCompilerRuntimeModule.jsx(ImageModule, {
			Image = Media,
			imageStyle = MediaStyle,
			backgroundStyle = BackgroundStyle,
			tag = Tag1,
			aspectRatio = AspectRatio,
			ScaleType = ScaleType,
			testId = Text1,
			Position = _UDim2,
			Size = _UDim2_1
		})
		CResultEntry1 = ReactCompilerRuntimeModule.jsx(ViewModule, {
			tag = Tag,
			LayoutOrder = ConstantsModule.MIN_LAYOUT_ORDER,
			testId = Text
		}, { Image = JsxResult })
		CResult[3] = AspectRatio
		CResult[4] = BackgroundStyle
		CResult[5] = Media
		CResult[6] = MediaStyle
		CResult[7] = ScaleType
		CResult[8] = Tag1
		CResult[9] = Tag
		CResult[10] = Text
		CResult[11] = Text1
		CResult[12] = _UDim2
		CResult[13] = _UDim2_1
		CResult[14] = JsxResult
		CResult[15] = CResultEntry1
	end
	return CResultEntry1
end