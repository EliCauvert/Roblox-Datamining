local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local _ = require(Parent.BuilderIcons)
local _ = require(Parent.React)
local ConstantsModule = require(Foundation.Constants)
local IconModule = require(Foundation.Components.Icon)
local TextModule = require(Foundation.Components.Text)
local ViewModule = require(Foundation.Components.View)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local _ = require(Foundation.Enums.DataSliderAccessoryPlacement)
local _ = require(script.Parent.getDataSliderAccessoryForm)
local UseDataSliderAccessoryVariantsModule = require(script.Parent.useDataSliderAccessoryVariants)

local function DataSliderAccessory(Frame: Frame)
	-- upvalues: ReactCompilerRuntimeModule (copy), DataSliderAccessory (copy), UseDataSliderAccessoryVariantsModule (copy), UseTokensModule (copy), ConstantsModule (copy), IconModule (copy), TextModule (copy), ViewModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(15, DataSliderAccessory)
	local UseDataSliderAccessoryVariantsModuleResult = UseDataSliderAccessoryVariantsModule(UseTokensModule(), Frame.placement, Frame.position)
	local IsIcon: boolean = Frame.form == "Icon" or Frame.text == nil
	local Icon = if IsIcon then Frame.icon else nil
	local Tag = UseDataSliderAccessoryVariantsModuleResult.container.tag
	local DISABLEDTRANSPARENCY = if Frame.isDisabled then ConstantsModule.DISABLED_TRANSPARENCY else nil
	local Icon1 = nil
	
	if Icon then
		local Text = ("" .. tostring(Frame.testId)) .. "--icon"
		local CgResultEntry = CgResult[4]
		
		if CgResult[1] ~= Frame.iconVariant or CgResult[2] ~= Icon or CgResult[3] ~= Text then
			CgResultEntry = ReactCompilerRuntimeModule.jsx(IconModule, {
				LayoutOrder = 1,
				name = Icon,
				variant = Frame.iconVariant,
				testId = Text
			})
			CgResult[1] = Frame.iconVariant
			CgResult[2] = Icon
			CgResult[3] = Text
			CgResult[4] = CgResultEntry
		end
		Icon1 = CgResultEntry
	else
		Icon1 = nil
	end
	local Text1 = nil
	if Icon == nil and Frame.text then
		local Tag1 = UseDataSliderAccessoryVariantsModuleResult.text.tag
		local Text = ("" .. tostring(Frame.testId)) .. "--text"
		local CgResultEntry = CgResult[8]
		
		if CgResult[5] ~= Frame.text or CgResult[6] ~= Tag1 or CgResult[7] ~= Text then
			CgResultEntry = ReactCompilerRuntimeModule.jsx(TextModule, {
				LayoutOrder = 2,
				Text = Frame.text,
				tag = Tag1,
				testId = Text
			})
			CgResult[5] = Frame.text
			CgResult[6] = Tag1
			CgResult[7] = Text
			CgResult[8] = CgResultEntry
		end
		Text1 = CgResultEntry
	else
		Text1 = nil
	end
	local CgResultEntry = CgResult[15]
	
	if CgResult[9] ~= Frame.LayoutOrder or CgResult[10] ~= Frame.testId or CgResult[11] ~= Tag or CgResult[12] ~= DISABLEDTRANSPARENCY or CgResult[13] ~= Icon1 or CgResult[14] ~= Text1 then
		CgResultEntry = ReactCompilerRuntimeModule.jsx(ViewModule, {
			tag = Tag,
			GroupTransparency = DISABLEDTRANSPARENCY,
			LayoutOrder = Frame.LayoutOrder,
			testId = Frame.testId
		}, { Icon = Icon1, Text = Text1 })
		local TestId = Frame.testId
		CgResult[9] = Frame.LayoutOrder
		CgResult[10] = TestId
		CgResult[11] = Tag
		CgResult[12] = DISABLEDTRANSPARENCY
		CgResult[13] = Icon1
		CgResult[14] = Text1
		CgResult[15] = CgResultEntry
	end
	return CgResultEntry
end

return DataSliderAccessory