local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local _ = require(Foundation.Parent.React)
local ButtonGroupModule = require(Foundation.Components.ButtonGroup)
local _ = require(Foundation.Enums.ButtonVariant)
local DialogSizeModule = require(Foundation.Enums.DialogSize)
local FillBehaviorModule = require(Foundation.Enums.FillBehavior)
local OrientationModule = require(Foundation.Enums.Orientation)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local UseDialogVariantsFunction = require(script.Parent.Parent.useDialogVariants).useDialogVariants
local UseDialogModule = require(script.Parent.Parent.useDialog)
local config = { orientation = OrientationModule.Horizontal }

local function DialogActions(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), DialogActions (copy), WithDefaultsModule (copy), config (copy), UseDialogVariantsFunction (copy), UseDialogModule (copy), DialogSizeModule (copy), OrientationModule (copy), ButtonGroupModule (copy), FillBehaviorModule (copy), TextModule (copy), ViewModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(15, DialogActions)
	local CgResultEntry = CgResult[2]
	
	if CgResult[1] ~= p1 then
		CgResultEntry = WithDefaultsModule(p1, config)
		CgResult[1] = p1
		CgResult[2] = CgResultEntry
	end
	local UseDialogVariantsResult = UseDialogVariantsFunction()
	local UseDialogModuleResult = UseDialogModule()
	local IsResponsiveSizeMatch = UseDialogModuleResult.responsiveSize == DialogSizeModule.Small
	local IsResponsiveSizeMatch1: boolean = CgResultEntry.orientation == OrientationModule.Vertical and IsResponsiveSizeMatch
	local LayoutOrder = CgResultEntry.LayoutOrder
	local Text = ("" .. tostring(UseDialogModuleResult.testId)) .. "--actions"
	local Actions = CgResultEntry.actions or {}
	local Vertical = if IsResponsiveSizeMatch1 then OrientationModule.Vertical else OrientationModule.Horizontal
	local Text1 = ("" .. tostring(UseDialogModuleResult.testId)) .. "--actions-container"
	local CgResultEntry1 = CgResult[6]
	
	if CgResult[3] ~= Actions or CgResult[4] ~= Vertical or CgResult[5] ~= Text1 then
		CgResultEntry1 = ReactCompilerRuntimeModule.jsx(ButtonGroupModule, {
			LayoutOrder = 1,
			buttons = Actions,
			orientation = Vertical,
			fillBehavior = FillBehaviorModule.Fill,
			testId = Text1
		})
		CgResult[3] = Actions
		CgResult[4] = Vertical
		CgResult[5] = Text1
		CgResult[6] = CgResultEntry1
	end
	local ActionsLabel = nil
	if CgResultEntry.label then
		local Label = CgResultEntry.label
		local Tag = UseDialogVariantsResult.actionsLabel.tag
		local Text2 = ("" .. tostring(UseDialogModuleResult.testId)) .. "--actions-label"
		local CgResultEntry2 = CgResult[10]
		
		if CgResult[7] ~= Label or CgResult[8] ~= Tag or CgResult[9] ~= Text2 then
			CgResultEntry2 = ReactCompilerRuntimeModule.jsx(TextModule, { LayoutOrder = 2, Text = Label, tag = Tag, testId = Text2 })
			CgResult[7] = Label
			CgResult[8] = Tag
			CgResult[9] = Text2
			CgResult[10] = CgResultEntry2
		end
		ActionsLabel = CgResultEntry2
	else
		ActionsLabel = nil
	end
	local CgResultEntry3 = CgResult[15]
	
	if CgResult[11] ~= LayoutOrder or CgResult[12] ~= Text or CgResult[13] ~= CgResultEntry1 or CgResult[14] ~= ActionsLabel then
		CgResultEntry3 = ReactCompilerRuntimeModule.jsx(ViewModule, {
			tag = "col size-full-0 auto-y",
			LayoutOrder = LayoutOrder,
			testId = Text
		}, {
			ActionsContainer = CgResultEntry1,
			ActionsLabel = ActionsLabel
		})
		CgResult[11] = LayoutOrder
		CgResult[12] = Text
		CgResult[13] = CgResultEntry1
		CgResult[14] = ActionsLabel
		CgResult[15] = CgResultEntry3
	end
	return CgResultEntry3
end

return DialogActions