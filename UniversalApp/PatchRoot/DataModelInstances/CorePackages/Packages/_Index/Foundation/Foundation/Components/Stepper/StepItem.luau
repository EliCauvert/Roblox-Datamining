local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIconsModule = require(Parent.BuilderIcons)
local ReactModule = require(Parent.React)
local FillBehaviorModule = require(Foundation.Enums.FillBehavior)
local IconModule = require(Foundation.Components.Icon)
local _ = require(Foundation.Enums.InputSize)
local StepperStepStateModule = require(Foundation.Enums.StepperStepState)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local UseStepperVariantsModule = require(script.Parent.useStepperVariants)
local Icon = BuilderIconsModule.Icon
local IconVariant = BuilderIconsModule.IconVariant

local function StepItem(Frame: Frame, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), StepItem (copy), UseTokensModule (copy), UseStepperVariantsModule (copy), FillBehaviorModule (copy), ViewModule (copy), StepperStepStateModule (copy), IconModule (copy), Icon (copy), IconVariant (copy), TextModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(45, StepItem)
	local UseTokensModuleResult = UseTokensModule()
	local UseStepperVariantsModuleResult = UseStepperVariantsModule(UseTokensModuleResult, Frame.size, Frame.stepState, Frame.fillBehavior == FillBehaviorModule.Fill)
	local Tag = UseStepperVariantsModuleResult.container.tag
	local CgResultEntry = CgResult[2]
	
	if CgResult[1] ~= Ref then
		CgResultEntry = ReactCompilerRuntimeModule.jsx(ViewModule, { LayoutOrder = 1, tag = "size-full", ref = Ref })
		CgResult[1] = Ref
		CgResult[2] = CgResultEntry
	end
	local Tag1 = UseStepperVariantsModuleResult.content.tag
	local Padding = UseStepperVariantsModuleResult.content.padding
	local Text = ("" .. tostring(Frame.testId)) .. "--content"
	local Tag2 = UseStepperVariantsModuleResult.indicatorOuter.tag
	local Text1 = ("" .. tostring(Frame.testId)) .. "--indicator-outer"
	local Tag3 = UseStepperVariantsModuleResult.indicatorInner.tag
	local Text2 = ("" .. tostring(Frame.testId)) .. "--indicator"
	local StepIndex = nil
	
	if Frame.stepState == StepperStepStateModule.Complete then
		local Emphasis = UseTokensModuleResult.Inverse.Content.Emphasis
		local Size = UseStepperVariantsModuleResult.icon.size
		local Text3 = ("" .. tostring(Frame.testId)) .. "--check"
		local CgResultEntry1 = CgResult[12]
		
		if CgResult[9] ~= Emphasis or CgResult[10] ~= Size or CgResult[11] ~= Text3 then
			CgResultEntry1 = ReactCompilerRuntimeModule.jsx(IconModule, {
				name = Icon.Check,
				style = Emphasis,
				size = Size,
				variant = IconVariant.Filled,
				testId = Text3
			})
			CgResult[9] = Emphasis
			CgResult[10] = Size
			CgResult[11] = Text3
			CgResult[12] = CgResultEntry1
		end
		StepIndex = CgResultEntry1
	else
		local Text4 = tostring(Frame.index)
		local Tag4 = UseStepperVariantsModuleResult.index.tag
		local Text5 = ("" .. tostring(Frame.testId)) .. "--index"
		local CgResultEntry2 = CgResult[8]
		
		if CgResult[5] ~= Tag4 or CgResult[6] ~= Text4 or CgResult[7] ~= Text5 then
			CgResultEntry2 = ReactCompilerRuntimeModule.jsx(TextModule, { Text = Text4, tag = Tag4, testId = Text5 })
			CgResult[5] = Tag4
			CgResult[6] = Text4
			CgResult[7] = Text5
			CgResult[8] = CgResultEntry2
		end
		StepIndex = CgResultEntry2
	end
	local _ = CgResult[18]
	local CgResultEntry3 = CgResult[19]
	
	if CgResult[13] ~= Tag3 or CgResult[14] ~= Tag2 or CgResult[15] ~= Text1 or CgResult[16] ~= Text2 or CgResult[17] ~= StepIndex then
		local JsxResult = ReactCompilerRuntimeModule.jsx(ViewModule, { tag = Tag3, testId = Text2 }, { StepIndex = StepIndex })
		CgResultEntry3 = ReactCompilerRuntimeModule.jsx(ViewModule, { LayoutOrder = 1, tag = Tag2, testId = Text1 }, { Indicator = JsxResult })
		CgResult[13] = Tag3
		CgResult[14] = Tag2
		CgResult[15] = Text1
		CgResult[16] = Text2
		CgResult[17] = StepIndex
		CgResult[18] = JsxResult
		CgResult[19] = CgResultEntry3
	end
	local Tag5 = UseStepperVariantsModuleResult.textColumn.tag
	local Padding1 = UseStepperVariantsModuleResult.textColumn.padding
	local Text6 = ("" .. tostring(Frame.testId)) .. "--text-column"
	local Tag6 = UseStepperVariantsModuleResult.label.tag
	local Text7 = ("" .. tostring(Frame.testId)) .. "--label"
	local CgResultEntry4 = CgResult[23]
	
	if CgResult[20] ~= Frame.step.label or CgResult[21] ~= Tag6 or CgResult[22] ~= Text7 then
		CgResultEntry4 = ReactCompilerRuntimeModule.jsx(TextModule, {
			LayoutOrder = 1,
			Text = Frame.step.label,
			tag = Tag6,
			testId = Text7
		})
		CgResult[20] = Frame.step.label
		CgResult[21] = Tag6
		CgResult[22] = Text7
		CgResult[23] = CgResultEntry4
	end
	local Description = nil
	if Frame.step.description then
		local Tag7 = UseStepperVariantsModuleResult.description.tag
		local Text8 = ("" .. tostring(Frame.testId)) .. "--description"
		local CgResultEntry5 = CgResult[27]
		
		if CgResult[24] ~= Frame.step.description or CgResult[25] ~= Tag7 or CgResult[26] ~= Text8 then
			CgResultEntry5 = ReactCompilerRuntimeModule.jsx(TextModule, {
				LayoutOrder = 2,
				Text = Frame.step.description,
				tag = Tag7,
				testId = Text8
			})
			CgResult[24] = Frame.step.description
			CgResult[25] = Tag7
			CgResult[26] = Text8
			CgResult[27] = CgResultEntry5
		end
		Description = CgResultEntry5
	else
		Description = nil
	end
	local CgResultEntry6 = CgResult[33]
	
	if CgResult[28] ~= Padding1 or CgResult[29] ~= Tag5 or CgResult[30] ~= Text6 or CgResult[31] ~= CgResultEntry4 or CgResult[32] ~= Description then
		CgResultEntry6 = ReactCompilerRuntimeModule.jsx(ViewModule, {
			LayoutOrder = 2,
			tag = Tag5,
			padding = Padding1,
			testId = Text6
		}, { Label = CgResultEntry4, Description = Description })
		CgResult[28] = Padding1
		CgResult[29] = Tag5
		CgResult[30] = Text6
		CgResult[31] = CgResultEntry4
		CgResult[32] = Description
		CgResult[33] = CgResultEntry6
	end
	local CgResultEntry7 = CgResult[39]
	
	if CgResult[34] ~= Padding or CgResult[35] ~= Tag1 or CgResult[36] ~= Text or CgResult[37] ~= CgResultEntry3 or CgResult[38] ~= CgResultEntry6 then
		CgResultEntry7 = ReactCompilerRuntimeModule.jsx(ViewModule, {
			LayoutOrder = 2,
			tag = Tag1,
			padding = Padding,
			testId = Text
		}, {
			IndicatorOuter = CgResultEntry3,
			TextColumn = CgResultEntry6
		})
		CgResult[34] = Padding
		CgResult[35] = Tag1
		CgResult[36] = Text
		CgResult[37] = CgResultEntry3
		CgResult[38] = CgResultEntry6
		CgResult[39] = CgResultEntry7
	end
	local JsxResult = CgResult[45]
	
	if CgResult[40] ~= Frame.LayoutOrder or CgResult[41] ~= Frame.testId or CgResult[42] ~= Tag or CgResult[43] ~= CgResultEntry or CgResult[44] ~= CgResultEntry7 then
		JsxResult = ReactCompilerRuntimeModule.jsx(ViewModule, {
			tag = Tag,
			testId = Frame.testId,
			LayoutOrder = Frame.LayoutOrder
		}, { Measure = CgResultEntry, Content = CgResultEntry7 })
		local TestId = Frame.testId
		CgResult[40] = Frame.LayoutOrder
		CgResult[41] = TestId
		CgResult[42] = Tag
		CgResult[43] = CgResultEntry
		CgResult[44] = CgResultEntry7
		CgResult[45] = JsxResult
	end
	return JsxResult
end

return ReactModule.memo(ReactModule.forwardRef(StepItem))