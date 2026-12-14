local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local AccessoryTypeModule = require(Foundation.Enums.AccessoryType)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local MetadataAccessoryModule = require(script.Parent.MetadataAccessory)
local _ = require(script.Parent.useMetadataVariants)

return ReactModule.memo(function(Frame: Frame)
	-- upvalues: ReactCompilerRuntimeModule (copy), AccessoryTypeModule (copy), ReactModule (copy), MetadataAccessoryModule (copy), TextModule (copy), ViewModule (copy)
	local CResult = ReactCompilerRuntimeModule.c(28)
	local UseResult = ReactModule.useCallback(function(p1)
		-- upvalues: AccessoryTypeModule (upval), Frame (copy)
		return if p1 == nil then 0 else (if type(p1) == "string" or p1.type ~= AccessoryTypeModule.Avatar then Frame.variantProps.accessory.width else Frame.variantProps.accessory.avatarWidth) + Frame.variantProps.item.gap
	end, {
		Frame.variantProps.accessory,
		Frame.variantProps.item.gap
	})
	local NewMinTextWidth = if Frame.minTextWidth then Frame.minTextWidth + UseResult(Frame.leading) + UseResult(Frame.trailing) else nil
	local Tag = Frame.variantProps.item.tag
	local Config = if Frame.shrinkRatio then {
		GrowRatio = 0,
		FlexMode = Enum.UIFlexMode.Custom,
		ShrinkRatio = Frame.shrinkRatio
	} else nil
	local SizeConstraint = nil
	
	if NewMinTextWidth then
		local _Vector2 = Vector2.new(NewMinTextWidth, 0)
		local CResultEntry = CResult[2]
		
		if CResult[1] ~= _Vector2 then
			CResultEntry = { MinSize = _Vector2 }
			CResult[1] = _Vector2
			CResult[2] = CResultEntry
		end
		SizeConstraint = CResultEntry
	else
		SizeConstraint = nil
	end
	local LayoutOrder = Frame.LayoutOrder
	local Text = (("" .. tostring(Frame.testId)) .. "--item-") .. tostring(Frame.index)
	local Leading1 = nil
	
	if Frame.leading then
		local Leading = Frame.leading
		local Accessory = Frame.variantProps.accessory
		local Text2 = ((("" .. tostring(Frame.testId)) .. "--item-") .. tostring(Frame.index)) .. "--leading"
		local Accessory1 = Frame.variantProps.accessory
		local CResultEntry = CResult[6]
		
		if CResult[3] ~= Frame.leading or CResult[4] ~= Accessory1 or CResult[5] ~= Text2 then
			CResultEntry = ReactCompilerRuntimeModule.jsx(MetadataAccessoryModule, {
				LayoutOrder = 1,
				config = Leading,
				variant = Accessory,
				testId = Text2
			})
			CResult[3] = Frame.leading
			CResult[4] = Accessory1
			CResult[5] = Text2
			CResult[6] = CResultEntry
		end
		Leading1 = CResultEntry
	else
		Leading1 = nil
	end
	local Text3 = Frame.text
	local OpenTypeFeatures = Frame.variantProps.text.openTypeFeatures
	local Tag1 = if Frame.isWrapped then Frame.variantProps.wrappedText.tag elseif Frame.shrinkRatio then Frame.variantProps.truncatedText.tag else Frame.variantProps.text.tag
	local SizeConstraint1 = nil
	
	if Frame.isWrapped then
		local _Vector2 = Vector2.new(1e999, Frame.textHeight)
		local CResultEntry = CResult[8]
		
		if CResult[7] ~= _Vector2 then
			CResultEntry = { MaxSize = _Vector2 }
			CResult[7] = _Vector2
			CResult[8] = CResultEntry
		end
		SizeConstraint1 = CResultEntry
	else
		SizeConstraint1 = nil
	end
	local OnTextSizeChanged = Frame.onTextSizeChanged
	local Text4 = (("" .. tostring(Frame.testId)) .. "--text-") .. tostring(Frame.index)
	local OpenTypeFeatures1 = Frame.variantProps.text.openTypeFeatures
	local JsxResult = CResult[15]
	
	if CResult[9] ~= Frame.onTextSizeChanged or (CResult[10] ~= Frame.text or CResult[11] ~= OpenTypeFeatures1 or CResult[12] ~= Tag1 or CResult[13] ~= SizeConstraint1 or CResult[14] ~= Text4) then
		JsxResult = ReactCompilerRuntimeModule.jsx(TextModule, {
			LayoutOrder = 3,
			Text = Text3,
			OpenTypeFeatures = OpenTypeFeatures,
			tag = Tag1,
			sizeConstraint = SizeConstraint1,
			onAbsoluteSizeChanged = OnTextSizeChanged,
			testId = Text4
		})
		local Text1 = Frame.text
		CResult[9] = Frame.onTextSizeChanged
		CResult[10] = Text1
		CResult[11] = OpenTypeFeatures1
		CResult[12] = Tag1
		CResult[13] = SizeConstraint1
		CResult[14] = Text4
		CResult[15] = JsxResult
	end
	local Trailing1 = nil
	if Frame.trailing then
		local Trailing = Frame.trailing
		local Accessory = Frame.variantProps.accessory
		local Text5 = ("" .. tostring(Frame.testId)) .. "--trailing"
		local Accessory2 = Frame.variantProps.accessory
		local CResultEntry = CResult[19]
		
		if CResult[16] ~= Frame.trailing or CResult[17] ~= Accessory2 or CResult[18] ~= Text5 then
			CResultEntry = ReactCompilerRuntimeModule.jsx(MetadataAccessoryModule, {
				LayoutOrder = 4,
				config = Trailing,
				variant = Accessory,
				testId = Text5
			})
			CResult[16] = Frame.trailing
			CResult[17] = Accessory2
			CResult[18] = Text5
			CResult[19] = CResultEntry
		end
		Trailing1 = CResultEntry
	else
		Trailing1 = nil
	end
	local Tag2 = Frame.variantProps.item.tag
	local JsxResult1 = CResult[28]
	
	if CResult[20] ~= Frame.LayoutOrder or CResult[21] ~= Tag2 or CResult[22] ~= Config or CResult[23] ~= SizeConstraint or (CResult[24] ~= Text or CResult[25] ~= Leading1 or (CResult[26] ~= JsxResult or CResult[27] ~= Trailing1)) then
		JsxResult1 = ReactCompilerRuntimeModule.jsx(ViewModule, {
			tag = Tag,
			flexItem = Config,
			sizeConstraint = SizeConstraint,
			LayoutOrder = LayoutOrder,
			testId = Text
		}, {
			Leading = Leading1,
			Text = JsxResult,
			Trailing = Trailing1
		})
		CResult[20] = Frame.LayoutOrder
		CResult[21] = Tag2
		CResult[22] = Config
		CResult[23] = SizeConstraint
		CResult[24] = Text
		CResult[25] = Leading1
		CResult[26] = JsxResult
		CResult[27] = Trailing1
		CResult[28] = JsxResult1
	end
	return JsxResult1
end)