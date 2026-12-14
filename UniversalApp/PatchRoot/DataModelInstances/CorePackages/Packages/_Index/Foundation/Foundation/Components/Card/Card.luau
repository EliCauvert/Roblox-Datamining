local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local CardDensityModule = require(Foundation.Enums.CardDensity)
local CardHeaderSizeModule = require(Foundation.Enums.CardHeaderSize)
local CardHeightModule = require(Foundation.Enums.CardHeight)
local CardMediaAspectRatioModule = require(Foundation.Enums.CardMediaAspectRatio)
local CardMediaPlacementModule = require(Foundation.Enums.CardMediaPlacement)
local CardVariantModule = require(Foundation.Enums.CardVariant)
local CardActionsModule = require(script.Parent.Subcomponents.CardActions)
local CardHeaderModule = require(script.Parent.Subcomponents.CardHeader)
local CardMediaModule = require(script.Parent.Subcomponents.CardMedia)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseCardVariantsModule = require(script.Parent.useCardVariants)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local Ratio2x1 = CardMediaAspectRatioModule.Ratio2x1
local config = {
	[CardMediaAspectRatioModule.Ratio1x1] = 1,
	[CardMediaAspectRatioModule.Ratio5x4] = 1.25,
	[CardMediaAspectRatioModule.Ratio4x3] = 1.3333333333333333,
	[CardMediaAspectRatioModule.Ratio3x2] = 1.5,
	[CardMediaAspectRatioModule.Ratio16x9] = 1.7777777777777777,
	[CardMediaAspectRatioModule.Ratio2x1] = 2
}
local config1 = {
	testId = "--foundation-card",
	variant = CardVariantModule.Standard,
	density = CardDensityModule.Default,
	height = CardHeightModule.Fit
}
local config2 = {
	[CardDensityModule.Compact] = CardHeaderSizeModule.Small,
	[CardDensityModule.Default] = CardHeaderSizeModule.Medium,
	[CardDensityModule.Comfortable] = CardHeaderSizeModule.Large
}

local function _(Src)
	-- upvalues: CardMediaPlacementModule (copy), config (copy), Ratio2x1 (copy)
	if typeof(Src) == "string" then
		return {
			width = 136,
			src = Src,
			placement = CardMediaPlacementModule.End,
			aspectRatio = config[Ratio2x1]
		}
	elseif typeof(Src) == "table" then
		local Placement = Src.placement or CardMediaPlacementModule.End
		
		return {
			src = Src.image,
			placement = Placement,
			width = if Placement == CardMediaPlacementModule.End and Src.width ~= nil then Src.width else 136,
			aspectRatio = config[if Placement == CardMediaPlacementModule.Bottom and Src.aspectRatio ~= nil then Src.aspectRatio else Ratio2x1]
		}
	else
		return nil
	end
end

local _ = function(p1, p2): number
	-- upvalues: CardMediaPlacementModule (copy)
	return if p1 == nil or p1.placement ~= CardMediaPlacementModule.Bottom then 0 else math.round(p2 / p1.aspectRatio)
end

local list = {
	function(Src)
		-- upvalues: CardMediaPlacementModule (copy), config (copy), Ratio2x1 (copy)
		if typeof(Src) == "string" then
			return {
				width = 136,
				src = Src,
				placement = CardMediaPlacementModule.End,
				aspectRatio = config[Ratio2x1]
			}
		elseif typeof(Src) == "table" then
			local Placement = Src.placement or CardMediaPlacementModule.End
			
			return {
				src = Src.image,
				placement = Placement,
				width = if Placement == CardMediaPlacementModule.End and Src.width ~= nil then Src.width else 136,
				aspectRatio = config[if Placement == CardMediaPlacementModule.Bottom and Src.aspectRatio ~= nil then Src.aspectRatio else Ratio2x1]
			}
		else
			return nil
		end
	end,
	function(p1, p2): number
		-- upvalues: CardMediaPlacementModule (copy)
		return if p1 == nil or p1.placement ~= CardMediaPlacementModule.Bottom then 0 else math.round(p2 / p1.aspectRatio)
	end
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config1 (copy), UseTokensModule (copy), config2 (copy), list (copy), CardMediaPlacementModule (copy), CardHeightModule (copy), UseCardVariantsModule (copy), ReactModule (copy), CardActionsModule (copy), WithCommonPropsModule (copy), CardHeaderModule (copy), ViewModule (copy), CardMediaModule (copy)
	local Callback1 = nil
	local Callback = nil
	local CResult = ReactCompilerRuntimeModule.c(58)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config1)
	local UseTokensModuleResult = UseTokensModule()
	local HeaderSize = WithDefaultsModuleResult.headerSize or config2[WithDefaultsModuleResult.density]
	local HasTitle: boolean = WithDefaultsModuleResult.title ~= nil or WithDefaultsModuleResult.description ~= nil
	local Media = WithDefaultsModuleResult.media
	local CResultEntry = CResult[2]
	
	if CResult[1] ~= Media then
		CResultEntry = list[1](WithDefaultsModuleResult.media)
		CResult[1] = Media
		CResult[2] = CResultEntry
	end
	local IsPlacementMatch: boolean = CResultEntry ~= nil and CResultEntry.placement == CardMediaPlacementModule.End
	local HasOnOverflow: boolean = WithDefaultsModuleResult.onOverflow ~= nil or WithDefaultsModuleResult.onClose ~= nil
	local NoIsPlacementMatch: boolean = HasTitle and not IsPlacementMatch
	local IsHeightMatch = WithDefaultsModuleResult.height == CardHeightModule.Fill
	local UseCardVariantsModuleResult = UseCardVariantsModule(UseTokensModuleResult, WithDefaultsModuleResult.variant, WithDefaultsModuleResult.density, HeaderSize, WithDefaultsModuleResult.height, IsPlacementMatch, (WithDefaultsModuleResult.eyebrow == nil or WithDefaultsModuleResult.title == nil) and WithDefaultsModuleResult.description == nil, NoIsPlacementMatch)
	local UseStateResult, UseStateResult2 = ReactModule.useState(0)
	Callback1 = UseStateResult2
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(0)
	Callback = UseStateResult2_1
	local CResultEntry1: (any) -> () = CResult[4]
	
	if CResult[3] ~= true then
		CResultEntry1 = function(Frame)
			-- upvalues: Callback1 (ref)
			local X = Frame.AbsoluteSize.X
			Callback1(function(X1)
				-- upvalues: X (copy)
				return if X1 == X then X1 else X
			end)
		end
		
		CResult[3] = true
		CResult[4] = CResultEntry1
	end
	local CResultEntry2: (any) -> () = CResult[6]
	
	if CResult[5] ~= true then
		CResultEntry2 = function(Frame)
			-- upvalues: Callback (ref)
			Callback(Frame.AbsoluteSize.Y)
		end
		
		CResult[5] = true
		CResult[6] = CResultEntry2
	end
	local v1 = nil
	if HasOnOverflow then
		local TestId = WithDefaultsModuleResult.testId
		local OnOverflow = WithDefaultsModuleResult.onOverflow
		local OnClose = WithDefaultsModuleResult.onClose
		local OverflowRef = WithDefaultsModuleResult.overflowRef
		local CResultEntry3 = CResult[14]
		
		if CResult[7] ~= OnClose or CResult[8] ~= OnOverflow or CResult[9] ~= OverflowRef or CResult[10] ~= TestId or CResult[11] ~= IsPlacementMatch or CResult[12] ~= NoIsPlacementMatch or CResult[13] ~= UseCardVariantsModuleResult then
			CResultEntry3 = ReactCompilerRuntimeModule.jsx(CardActionsModule, {
				testId = TestId,
				variantProps = UseCardVariantsModuleResult,
				onOverflow = OnOverflow,
				onClose = OnClose,
				overflowRef = OverflowRef,
				isOverMedia = IsPlacementMatch,
				isInline = NoIsPlacementMatch
			})
			CResult[7] = OnClose
			CResult[8] = OnOverflow
			CResult[9] = OverflowRef
			CResult[10] = TestId
			CResult[11] = IsPlacementMatch
			CResult[12] = NoIsPlacementMatch
			CResult[13] = UseCardVariantsModuleResult
			CResult[14] = CResultEntry3
		end
		v1 = CResultEntry3
	else
		v1 = nil
	end
	local CResultEntry4 = CResult[17]
	
	if CResult[15] ~= CResultEntry or CResult[16] ~= UseStateResult then
		CResultEntry4 = list[2](CResultEntry, UseStateResult)
		CResult[15] = CResultEntry
		CResult[16] = UseStateResult
		CResult[17] = CResultEntry4
	end
	local Y = UseStateResult1 + CResultEntry4
	local Tag = UseCardVariantsModuleResult.container.tag
	local CResultEntry5 = CResult[23]
	
	if CResult[18] ~= Ref or CResult[19] ~= WithDefaultsModuleResult or CResult[20] ~= IsHeightMatch or CResult[21] ~= Tag or CResult[22] ~= Y then
		local Tag1 = UseCardVariantsModuleResult.container.tag
		local SizeConstraint = nil
		
		if IsHeightMatch then
			local _Vector2 = Vector2.new(0, Y)
			local CResultEntry6 = CResult[25]
			
			if CResult[24] ~= _Vector2 then
				CResultEntry6 = { MinSize = _Vector2 }
				CResult[24] = _Vector2
				CResult[25] = CResultEntry6
			end
			SizeConstraint = CResultEntry6
		else
			SizeConstraint = nil
		end
		CResultEntry5 = WithCommonPropsModule(WithDefaultsModuleResult, {
			tag = Tag1,
			sizeConstraint = SizeConstraint,
			onActivated = WithDefaultsModuleResult.onActivated,
			ref = Ref
		})
		CResult[18] = Ref
		CResult[19] = WithDefaultsModuleResult
		CResult[20] = IsHeightMatch
		CResult[21] = Tag
		CResult[22] = Y
		CResult[23] = CResultEntry5
	end
	local Tag2 = UseCardVariantsModuleResult.body.tag
	local Tag3 = UseCardVariantsModuleResult.content.tag
	local Header = nil
	
	if HasTitle then
		local TestId = WithDefaultsModuleResult.testId
		local Eyebrow = WithDefaultsModuleResult.eyebrow
		local Icon = WithDefaultsModuleResult.icon
		local Title = WithDefaultsModuleResult.title
		local Description = WithDefaultsModuleResult.description
		local Description1 = if WithDefaultsModuleResult.lineClamp then WithDefaultsModuleResult.lineClamp.description else nil
		local Actions = if NoIsPlacementMatch then v1 else nil
		local CResultEntry7 = CResult[34]
		
		if CResult[26] ~= Description or CResult[27] ~= Eyebrow or CResult[28] ~= Icon or CResult[29] ~= TestId or CResult[30] ~= Title or CResult[31] ~= UseCardVariantsModuleResult or CResult[32] ~= Description1 or CResult[33] ~= Actions then
			CResultEntry7 = ReactCompilerRuntimeModule.jsx(CardHeaderModule, {
				testId = TestId,
				variantProps = UseCardVariantsModuleResult,
				eyebrow = Eyebrow,
				icon = Icon,
				title = Title,
				description = Description,
				descriptionLineClamp = Description1,
				actions = Actions
			})
			CResult[26] = Description
			CResult[27] = Eyebrow
			CResult[28] = Icon
			CResult[29] = TestId
			CResult[30] = Title
			CResult[31] = UseCardVariantsModuleResult
			CResult[32] = Description1
			CResult[33] = Actions
			CResult[34] = CResultEntry7
		end
		Header = CResultEntry7
	else
		Header = nil
	end
	local Children1 = nil
	if WithDefaultsModuleResult.children then
		local Tag4 = UseCardVariantsModuleResult.children.tag
		local Text = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--content"
		local Children = WithDefaultsModuleResult.children
		local CResultEntry8 = CResult[38]
		
		if CResult[35] ~= Children or CResult[36] ~= Tag4 or CResult[37] ~= Text then
			CResultEntry8 = ReactCompilerRuntimeModule.jsx(ViewModule, { LayoutOrder = 2, tag = Tag4, testId = Text }, Children)
			CResult[35] = Children
			CResult[36] = Tag4
			CResult[37] = Text
			CResult[38] = CResultEntry8
		end
		Children1 = CResultEntry8
	else
		Children1 = nil
	end
	local CResultEntry9 = CResult[42]
	
	if CResult[39] ~= Tag3 or CResult[40] ~= Header or CResult[41] ~= Children1 then
		CResultEntry9 = ReactCompilerRuntimeModule.jsx(ViewModule, {
			LayoutOrder = 1,
			tag = Tag3,
			onAbsoluteSizeChanged = CResultEntry2
		}, { Header = Header, Children = Children1 })
		CResult[39] = Tag3
		CResult[40] = Header
		CResult[41] = Children1
		CResult[42] = CResultEntry9
	end
	local Media1 = nil
	if CResultEntry then
		local Src = CResultEntry.src
		local Width = CResultEntry.width
		local Tag5 = UseCardVariantsModuleResult.media.tag
		local TestId = WithDefaultsModuleResult.testId
		local JsxResult = CResult[50]
		
		if CResult[43] ~= TestId or CResult[44] ~= Src or CResult[45] ~= Width or CResult[46] ~= IsPlacementMatch or CResult[47] ~= IsHeightMatch or (CResult[48] ~= Tag5 or CResult[49] ~= CResultEntry4) then
			JsxResult = ReactCompilerRuntimeModule.jsx(CardMediaModule, {
				image = Src,
				width = Width,
				isEnd = IsPlacementMatch,
				isFillHeight = IsHeightMatch,
				bottomHeight = CResultEntry4,
				tag = Tag5,
				testId = TestId
			})
			CResult[43] = TestId
			CResult[44] = Src
			CResult[45] = Width
			CResult[46] = IsPlacementMatch
			CResult[47] = IsHeightMatch
			CResult[48] = Tag5
			CResult[49] = CResultEntry4
			CResult[50] = JsxResult
		end
		Media1 = JsxResult
	else
		Media1 = nil
	end
	local CResultEntry10 = CResult[54]
	
	if CResult[51] ~= Tag2 or CResult[52] ~= CResultEntry9 or CResult[53] ~= Media1 then
		CResultEntry10 = ReactCompilerRuntimeModule.jsx(ViewModule, { tag = Tag2, onAbsoluteSizeChanged = CResultEntry1 }, { Content = CResultEntry9, Media = Media1 })
		CResult[51] = Tag2
		CResult[52] = CResultEntry9
		CResult[53] = Media1
		CResult[54] = CResultEntry10
	end
	local Actions = if NoIsPlacementMatch then nil else v1
	local CResultEntry101 = CResult[58]
	
	if CResult[55] ~= CResultEntry5 or CResult[56] ~= CResultEntry10 or CResult[57] ~= Actions then
		CResultEntry101 = ReactModule.createElement(ViewModule, CResultEntry5, { Body = CResultEntry10, Actions = Actions })
		CResult[55] = CResultEntry5
		CResult[56] = CResultEntry10
		CResult[57] = Actions
		CResult[58] = CResultEntry101
	end
	return CResultEntry101
end))