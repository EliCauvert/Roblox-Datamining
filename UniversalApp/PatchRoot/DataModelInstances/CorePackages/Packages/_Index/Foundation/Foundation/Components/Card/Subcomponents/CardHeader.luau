local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local _ = require(Parent.BuilderIcons)
local _ = require(Parent.React)
local IconModule = require(Foundation.Components.Icon)
local InputSizeModule = require(Foundation.Enums.InputSize)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local GetSharedVariantsModule = require(Foundation.Components.Button.getSharedVariants)
local _ = require(script.Parent.Parent.useCardVariants)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)

local function CardHeader(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), CardHeader (copy), UseTokensModule (copy), TextModule (copy), IconModule (copy), ViewModule (copy), GetSharedVariantsModule (copy), InputSizeModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(43, CardHeader)
	local UseTokensModuleResult = UseTokensModule()
	local Name = if typeof(p1.icon) == "table" then p1.icon.name else p1.icon
	local Variant = if typeof(p1.icon) == "table" then p1.icon.variant else nil
	local ScaledLineHeight = if p1.descriptionLineClamp == nil then nil else p1.variantProps.description.lineHeight * p1.descriptionLineClamp
	local Text = ("" .. tostring(p1.testId)) .. "--header-content"
	local Eyebrow = nil
	
	if p1.eyebrow and p1.title ~= nil then
		local Text1 = ("" .. tostring(p1.testId)) .. "--eyebrow"
		local CgResultEntry = CgResult[4]
		
		if CgResult[1] ~= p1.eyebrow or CgResult[2] ~= p1.variantProps.eyebrow.tag or CgResult[3] ~= Text1 then
			CgResultEntry = ReactCompilerRuntimeModule.jsx(TextModule, {
				LayoutOrder = 1,
				Text = p1.eyebrow,
				tag = p1.variantProps.eyebrow.tag,
				testId = Text1
			})
			local Tag = p1.variantProps.eyebrow.tag
			CgResult[1] = p1.eyebrow
			CgResult[2] = Tag
			CgResult[3] = Text1
			CgResult[4] = CgResultEntry
		end
		Eyebrow = CgResultEntry
	else
		Eyebrow = nil
	end
	local TitleRow = nil
	if p1.title == nil then
		TitleRow = nil
	else
		local Layout = nil
		if p1.variantProps.titleRow.gap then
			local _UDim = UDim.new(0, p1.variantProps.titleRow.gap)
			local CgResultEntry = CgResult[6]
			
			if CgResult[5] ~= _UDim then
				CgResultEntry = {
					FillDirection = Enum.FillDirection.Horizontal,
					Padding = _UDim
				}
				CgResult[5] = _UDim
				CgResult[6] = CgResultEntry
			end
			Layout = CgResultEntry
		else
			Layout = nil
		end
		local Text2 = ("" .. tostring(p1.testId)) .. "--title-row"
		local Icon = nil
		
		if Name then
			local Text3 = ("" .. tostring(p1.testId)) .. "--icon"
			local CgResultEntry = CgResult[11]
			
			if CgResult[7] ~= p1.variantProps.icon.size or CgResult[8] ~= Name or CgResult[9] ~= Variant or CgResult[10] ~= Text3 then
				CgResultEntry = ReactCompilerRuntimeModule.jsx(IconModule, {
					LayoutOrder = 1,
					name = Name,
					variant = Variant,
					size = p1.variantProps.icon.size,
					testId = Text3
				})
				CgResult[7] = p1.variantProps.icon.size
				CgResult[8] = Name
				CgResult[9] = Variant
				CgResult[10] = Text3
				CgResult[11] = CgResultEntry
			end
			Icon = CgResultEntry
		else
			Icon = nil
		end
		local Title = nil
		if p1.title then
			local Text4 = ("" .. tostring(p1.testId)) .. "--title"
			local CgResultEntry = CgResult[15]
			
			if CgResult[12] ~= p1.title or CgResult[13] ~= p1.variantProps.title.tag or CgResult[14] ~= Text4 then
				CgResultEntry = ReactCompilerRuntimeModule.jsx(TextModule, {
					LayoutOrder = 2,
					Text = p1.title,
					tag = p1.variantProps.title.tag,
					testId = Text4
				})
				local Tag = p1.variantProps.title.tag
				CgResult[12] = p1.title
				CgResult[13] = Tag
				CgResult[14] = Text4
				CgResult[15] = CgResultEntry
			end
			Title = CgResultEntry
		else
			Title = nil
		end
		local CgResultEntry = CgResult[21]
		
		if CgResult[16] ~= p1.variantProps.titleRow.tag or CgResult[17] ~= Layout or CgResult[18] ~= Text2 or CgResult[19] ~= Icon or CgResult[20] ~= Title then
			CgResultEntry = ReactCompilerRuntimeModule.jsx(ViewModule, {
				LayoutOrder = 2,
				tag = p1.variantProps.titleRow.tag,
				layout = Layout,
				testId = Text2
			}, { Icon = Icon, Title = Title })
			CgResult[16] = p1.variantProps.titleRow.tag
			CgResult[17] = Layout
			CgResult[18] = Text2
			CgResult[19] = Icon
			CgResult[20] = Title
			CgResult[21] = CgResultEntry
		end
		TitleRow = CgResultEntry
	end
	local Description = nil
	if p1.description then
		local AtEnd = if ScaledLineHeight then Enum.TextTruncate.AtEnd else nil
		local SizeConstraint = nil
		
		if ScaledLineHeight then
			local _Vector2 = Vector2.new(1e999, ScaledLineHeight)
			local CgResultEntry = CgResult[23]
			
			if CgResult[22] ~= _Vector2 then
				CgResultEntry = { MaxSize = _Vector2 }
				CgResult[22] = _Vector2
				CgResult[23] = CgResultEntry
			end
			SizeConstraint = CgResultEntry
		else
			SizeConstraint = nil
		end
		local Text5 = ("" .. tostring(p1.testId)) .. "--description"
		local CgResultEntry = CgResult[29]
		
		if CgResult[24] ~= p1.description or CgResult[25] ~= p1.variantProps.description.tag or CgResult[26] ~= AtEnd or CgResult[27] ~= SizeConstraint or CgResult[28] ~= Text5 then
			CgResultEntry = ReactCompilerRuntimeModule.jsx(TextModule, {
				LayoutOrder = 3,
				Text = p1.description,
				TextTruncate = AtEnd,
				sizeConstraint = SizeConstraint,
				tag = p1.variantProps.description.tag,
				testId = Text5
			})
			local Tag = p1.variantProps.description.tag
			CgResult[24] = p1.description
			CgResult[25] = Tag
			CgResult[26] = AtEnd
			CgResult[27] = SizeConstraint
			CgResult[28] = Text5
			CgResult[29] = CgResultEntry
		end
		Description = CgResultEntry
	else
		Description = nil
	end
	local CgResultEntry = CgResult[35]
	
	if CgResult[30] ~= p1.variantProps.headerText.tag or CgResult[31] ~= Text or CgResult[32] ~= Eyebrow or CgResult[33] ~= TitleRow or CgResult[34] ~= Description then
		CgResultEntry = ReactCompilerRuntimeModule.jsx(ViewModule, {
			LayoutOrder = 1,
			tag = p1.variantProps.headerText.tag,
			testId = Text
		}, {
			Eyebrow = Eyebrow,
			TitleRow = TitleRow,
			Description = Description
		})
		CgResult[30] = p1.variantProps.headerText.tag
		CgResult[31] = Text
		CgResult[32] = Eyebrow
		CgResult[33] = TitleRow
		CgResult[34] = Description
		CgResult[35] = CgResultEntry
	end
	local _Vector2 = Vector2.new(0, GetSharedVariantsModule(UseTokensModuleResult).sizes[InputSizeModule.Small].container.height)
	local CgResultEntry1 = CgResult[37]
	
	if CgResult[36] ~= _Vector2 then
		CgResultEntry1 = { MinSize = _Vector2 }
		CgResult[36] = _Vector2
		CgResult[37] = CgResultEntry1
	end
	local Text6 = ("" .. tostring(p1.testId)) .. "--header"
	local JsxResult = CgResult[43]
	
	if CgResult[38] ~= p1.actions or CgResult[39] ~= p1.variantProps.header.tag or CgResult[40] ~= CgResultEntry or (CgResult[41] ~= CgResultEntry1 or CgResult[42] ~= Text6) then
		JsxResult = ReactCompilerRuntimeModule.jsx(ViewModule, {
			LayoutOrder = 1,
			tag = p1.variantProps.header.tag,
			sizeConstraint = CgResultEntry1,
			testId = Text6
		}, { Text = CgResultEntry, Actions = p1.actions })
		local Tag = p1.variantProps.header.tag
		CgResult[38] = p1.actions
		CgResult[39] = Tag
		CgResult[40] = CgResultEntry
		CgResult[41] = CgResultEntry1
		CgResult[42] = Text6
		CgResult[43] = JsxResult
	end
	return JsxResult
end

return CardHeader