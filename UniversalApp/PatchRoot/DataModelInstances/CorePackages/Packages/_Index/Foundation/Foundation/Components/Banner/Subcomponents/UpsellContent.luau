local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIconsModule = require(Parent.BuilderIcons)
local _ = require(Parent.React)
local ButtonVariantModule = require(Foundation.Enums.ButtonVariant)
local InputSizeModule = require(Foundation.Enums.InputSize)
local IconModule = require(Foundation.Components.Icon)
local IconButtonModule = require(Foundation.Components.IconButton)
local TextModule = require(Foundation.Components.Text)
local ViewModule = require(Foundation.Components.View)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local ThumbnailModule = require(script.Parent.Thumbnail)
local UseUpsellContentVariantsModule = require(script.Parent.useUpsellContentVariants)
local Icon = BuilderIconsModule.Icon

local function UpsellContent(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), UpsellContent (copy), UseUpsellContentVariantsModule (copy), UseTokensModule (copy), ThumbnailModule (copy), TextModule (copy), ViewModule (copy), IconModule (copy), Icon (copy), IconButtonModule (copy), ButtonVariantModule (copy), InputSizeModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(30, UpsellContent)
	local UseUpsellContentVariantsModuleResult = UseUpsellContentVariantsModule(UseTokensModule(), p1.density)
	local HasOnActivated = p1.onActivated ~= nil
	local Tag = UseUpsellContentVariantsModuleResult.container.tag
	local Text = ("" .. tostring(p1.testId)) .. "--upsell-content"
	local Thumbnail = nil
	
	if p1.thumbnail then
		local CgResultEntry = CgResult[4]
		
		if CgResult[1] ~= p1.density or CgResult[2] ~= p1.testId or CgResult[3] ~= p1.thumbnail then
			CgResultEntry = ReactCompilerRuntimeModule.jsx(ThumbnailModule, {
				LayoutOrder = 1,
				thumbnail = p1.thumbnail,
				density = p1.density,
				testId = p1.testId
			})
			local TestId = p1.testId
			local Thumbnail1 = p1.thumbnail
			CgResult[1] = p1.density
			CgResult[2] = TestId
			CgResult[3] = Thumbnail1
			CgResult[4] = CgResultEntry
		end
		Thumbnail = CgResultEntry
	else
		Thumbnail = nil
	end
	local Tag1 = UseUpsellContentVariantsModuleResult.content.tag
	local Text1 = ("" .. tostring(p1.testId)) .. "--upsell-content--body"
	local Title = nil
	
	if p1.title then
		local Tag2 = UseUpsellContentVariantsModuleResult.title.tag
		local Text2 = ("" .. tostring(p1.testId)) .. "--title"
		local CgResultEntry = CgResult[8]
		
		if CgResult[5] ~= p1.title or CgResult[6] ~= Tag2 or CgResult[7] ~= Text2 then
			CgResultEntry = ReactCompilerRuntimeModule.jsx(TextModule, {
				LayoutOrder = 1,
				Text = p1.title,
				tag = Tag2,
				testId = Text2
			})
			CgResult[5] = p1.title
			CgResult[6] = Tag2
			CgResult[7] = Text2
			CgResult[8] = CgResultEntry
		end
		Title = CgResultEntry
	else
		Title = nil
	end
	local Description = nil
	if p1.description then
		local SizeConstraint = UseUpsellContentVariantsModuleResult.description.sizeConstraint
		local Tag3 = UseUpsellContentVariantsModuleResult.description.tag
		local Text3 = ("" .. tostring(p1.testId)) .. "--description"
		local CgResultEntry = CgResult[13]
		
		if CgResult[9] ~= p1.description or CgResult[10] ~= SizeConstraint or CgResult[11] ~= Tag3 or CgResult[12] ~= Text3 then
			CgResultEntry = ReactCompilerRuntimeModule.jsx(TextModule, {
				LayoutOrder = 2,
				Text = p1.description,
				TextTruncate = Enum.TextTruncate.AtEnd,
				sizeConstraint = SizeConstraint,
				tag = Tag3,
				testId = Text3
			})
			CgResult[9] = p1.description
			CgResult[10] = SizeConstraint
			CgResult[11] = Tag3
			CgResult[12] = Text3
			CgResult[13] = CgResultEntry
		end
		Description = CgResultEntry
	else
		Description = nil
	end
	local JsxResult = CgResult[18]
	
	if CgResult[14] ~= Tag1 or CgResult[15] ~= Text1 or (CgResult[16] ~= Title or CgResult[17] ~= Description) then
		JsxResult = ReactCompilerRuntimeModule.jsx(ViewModule, { LayoutOrder = 2, tag = Tag1, testId = Text1 }, { Title = Title, Description = Description })
		CgResult[14] = Tag1
		CgResult[15] = Text1
		CgResult[16] = Title
		CgResult[17] = Description
		CgResult[18] = JsxResult
	end
	local Chevron = nil
	if HasOnActivated then
		local Text4 = ("" .. tostring(p1.testId)) .. "--chevron"
		local CgResultEntry = CgResult[20]
		
		if CgResult[19] ~= Text4 then
			CgResultEntry = ReactCompilerRuntimeModule.jsx(IconModule, {
				LayoutOrder = 3,
				name = Icon.ChevronSmallRight,
				testId = Text4
			})
			CgResult[19] = Text4
			CgResult[20] = CgResultEntry
		end
		Chevron = CgResultEntry
	else
		Chevron = nil
	end
	local Close = nil
	if p1.onClose and not HasOnActivated then
		local Text5 = ("" .. tostring(p1.testId)) .. "--close"
		local CgResultEntry = CgResult[23]
		
		if CgResult[21] ~= p1.onClose or CgResult[22] ~= Text5 then
			CgResultEntry = ReactCompilerRuntimeModule.jsx(IconButtonModule, {
				isCircular = true,
				LayoutOrder = 4,
				onActivated = p1.onClose,
				icon = Icon.X,
				variant = ButtonVariantModule.Utility,
				size = InputSizeModule.Small,
				testId = Text5
			})
			CgResult[21] = p1.onClose
			CgResult[22] = Text5
			CgResult[23] = CgResultEntry
		end
		Close = CgResultEntry
	else
		Close = nil
	end
	local JsxResult1 = CgResult[30]
	
	if CgResult[24] ~= Tag or CgResult[25] ~= Text or (CgResult[26] ~= Thumbnail or CgResult[27] ~= JsxResult or (CgResult[28] ~= Chevron or CgResult[29] ~= Close)) then
		JsxResult1 = ReactCompilerRuntimeModule.jsx(ViewModule, { LayoutOrder = 1, tag = Tag, testId = Text }, {
			Thumbnail = Thumbnail,
			Content = JsxResult,
			Chevron = Chevron,
			Close = Close
		})
		CgResult[24] = Tag
		CgResult[25] = Text
		CgResult[26] = Thumbnail
		CgResult[27] = JsxResult
		CgResult[28] = Chevron
		CgResult[29] = Close
		CgResult[30] = JsxResult1
	end
	return JsxResult1
end

return UpsellContent