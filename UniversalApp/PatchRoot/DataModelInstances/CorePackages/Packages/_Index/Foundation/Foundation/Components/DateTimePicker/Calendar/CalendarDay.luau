local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local _ = require(Foundation.Parent.React)
local StateLayerModeModule = require(Foundation.Enums.StateLayerMode)
local TextModule = require(Foundation.Components.Text)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)

local function CalendarDay(Frame: Frame)
	-- upvalues: ReactCompilerRuntimeModule (copy), CalendarDay (copy), UseTokensModule (copy), StateLayerModeModule (copy), TextModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(14, CalendarDay)
	local UseTokensModuleResult = UseTokensModule()
	local EmphasisColor3 = nil
	
	if Frame.isSelected then
		EmphasisColor3 = UseTokensModuleResult.Inverse.Content.Emphasis.Color3
	else
		local NoIsSelectable: boolean = not Frame.isSelectable or not Frame.emphasizeText
		EmphasisColor3 = if NoIsSelectable then UseTokensModuleResult.Color.Content.Muted.Color3 else UseTokensModuleResult.Color.Content.Emphasis.Color3
	end
	local NoIsSelected = not Frame.isSelected
	local NoIsSelectable: boolean = if NoIsSelected then not Frame.isSelectable or not Frame.emphasizeText else NoIsSelected
	local Transparency: number = if NoIsSelectable then 0.5 else 0
	local CgResultEntry = CgResult[3]
	
	if CgResult[1] ~= EmphasisColor3 or CgResult[2] ~= Transparency then
		CgResultEntry = { Color3 = EmphasisColor3, Transparency = Transparency }
		CgResult[1] = EmphasisColor3
		CgResult[2] = Transparency
		CgResult[3] = CgResultEntry
	end
	local Contrast = if Frame.isSelected then UseTokensModuleResult.Color.System.Contrast elseif Frame.highlight then UseTokensModuleResult.Color.ActionStandard.Background else nil
	local OnActivated = if Frame.isSelectable then Frame.onActivated else nil
	local NoIsSelectable1 = not Frame.isSelectable
	local Inverse = if Frame.isSelected then StateLayerModeModule.Inverse else StateLayerModeModule.Default
	local CgResultEntry1 = CgResult[5]
	
	if CgResult[4] ~= Inverse then
		CgResultEntry1 = { mode = Inverse }
		CgResult[4] = Inverse
		CgResult[5] = CgResultEntry1
	end
	local Text = if Frame.isSelectable then Frame.Text else ("<s>" .. tostring(Frame.Text)) .. "</s>"
	local CgResultEntry2 = CgResult[14]
	
	if CgResult[6] ~= Frame.LayoutOrder or CgResult[7] ~= Frame.testId or CgResult[8] ~= CgResultEntry or CgResult[9] ~= Contrast or CgResult[10] ~= OnActivated or CgResult[11] ~= NoIsSelectable1 or CgResult[12] ~= CgResultEntry1 or CgResult[13] ~= Text then
		CgResultEntry2 = ReactCompilerRuntimeModule.jsx(TextModule, {
			tag = "auto-xy text-title-small text-align-x-center text-align-y-center",
			textStyle = CgResultEntry,
			backgroundStyle = Contrast,
			LayoutOrder = Frame.LayoutOrder,
			onActivated = OnActivated,
			RichText = NoIsSelectable1,
			stateLayer = CgResultEntry1,
			Text = Text,
			testId = Frame.testId
		})
		local TestId = Frame.testId
		CgResult[6] = Frame.LayoutOrder
		CgResult[7] = TestId
		CgResult[8] = CgResultEntry
		CgResult[9] = Contrast
		CgResult[10] = OnActivated
		CgResult[11] = NoIsSelectable1
		CgResult[12] = CgResultEntry1
		CgResult[13] = Text
		CgResult[14] = CgResultEntry2
	end
	return CgResultEntry2
end

return CalendarDay