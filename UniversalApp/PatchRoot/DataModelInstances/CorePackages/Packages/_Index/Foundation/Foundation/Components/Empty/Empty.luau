local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ReactModule = require(Parent.React)
local ButtonModule = require(Foundation.Components.Button)
local IconModule = require(Foundation.Components.Icon)
local TextModule = require(Foundation.Components.Text)
local ViewModule = require(Foundation.Components.View)
local TranslatorModule = require(Foundation.Utility.Localization.Translator)
local _ = require(Foundation.Components.Types)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local config = {
	testId = "--foundation-empty",
	icon = {
		name = "icons/status/oof_xlarge",
		size = require(Foundation.Enums.IconSize).Large
	},
	text = TranslatorModule:FormatByKey("CommonUI.Controls.NoResultsFound"),
	button = {
		onActivated = nil,
		icon = require(Parent.BuilderIcons).Icon.TwoArrowsSpinClockwise,
		text = TranslatorModule:FormatByKey("CommonUI.Controls.Action.Refresh")
	}
}

local function Empty(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), Empty (copy), WithDefaultsModule (copy), config (copy), UseTokensModule (copy), WithCommonPropsModule (copy), IconModule (copy), TextModule (copy), ButtonModule (copy), ReactModule (copy), ViewModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(21, Empty)
	local CgResultEntry = CgResult[2]
	
	if CgResult[1] ~= p1 then
		CgResultEntry = WithDefaultsModule(p1, config)
		CgResult[1] = p1
		CgResult[2] = CgResultEntry
	end
	local UseTokensModuleResult = UseTokensModule()
	local CgResultEntry1 = CgResult[5]
	
	if CgResult[3] ~= Ref or CgResult[4] ~= CgResultEntry then
		CgResultEntry1 = WithCommonPropsModule(CgResultEntry, {
			tag = "col align-x-center align-y-center gap-small size-full auto-xy",
			ref = Ref
		})
		CgResult[3] = Ref
		CgResult[4] = CgResultEntry
		CgResult[5] = CgResultEntry1
	end
	local Name = CgResultEntry.icon.name
	local Size = CgResultEntry.icon.size
	local Default = UseTokensModuleResult.Color.Content.Default
	local CgResultEntry2 = CgResult[9]
	
	if CgResult[6] ~= Name or CgResult[7] ~= Size or CgResult[8] ~= Default then
		CgResultEntry2 = ReactCompilerRuntimeModule.jsx(IconModule, {
			LayoutOrder = 1,
			name = Name,
			size = Size,
			style = Default
		})
		CgResult[6] = Name
		CgResult[7] = Size
		CgResult[8] = Default
		CgResult[9] = CgResultEntry2
	end
	local Text = CgResultEntry.text
	local Text1 = ("" .. tostring(CgResultEntry.testId)) .. "--text"
	local CgResultEntry3 = CgResult[12]
	
	if CgResult[10] ~= Text or CgResult[11] ~= Text1 then
		CgResultEntry3 = ReactCompilerRuntimeModule.jsx(TextModule, {
			LayoutOrder = 2,
			tag = "size-full-0 auto-y text-body-large text-wrap text-align-x-center content-default",
			Text = Text,
			testId = Text1
		})
		CgResult[10] = Text
		CgResult[11] = Text1
		CgResult[12] = CgResultEntry3
	end
	local Button = nil
	if CgResultEntry.button and CgResultEntry.button.onActivated then
		local Text2 = CgResultEntry.button.text
		local Icon = CgResultEntry.button.icon
		local OnActivated = CgResultEntry.button.onActivated
		local CgResultEntry4 = CgResult[16]
		
		if CgResult[13] ~= Icon or CgResult[14] ~= OnActivated or CgResult[15] ~= Text2 then
			CgResultEntry4 = ReactCompilerRuntimeModule.jsx(ButtonModule, {
				LayoutOrder = 3,
				text = Text2,
				icon = Icon,
				onActivated = OnActivated
			})
			CgResult[13] = Icon
			CgResult[14] = OnActivated
			CgResult[15] = Text2
			CgResult[16] = CgResultEntry4
		end
		Button = CgResultEntry4
	else
		Button = nil
	end
	local CgResultEntry5 = CgResult[21]
	
	if CgResult[17] ~= CgResultEntry1 or CgResult[18] ~= CgResultEntry2 or CgResult[19] ~= CgResultEntry3 or CgResult[20] ~= Button then
		CgResultEntry5 = ReactModule.createElement(ViewModule, CgResultEntry1, {
			Icon = CgResultEntry2,
			Text = CgResultEntry3,
			Button = Button
		})
		CgResult[17] = CgResultEntry1
		CgResult[18] = CgResultEntry2
		CgResult[19] = CgResultEntry3
		CgResult[20] = Button
		CgResult[21] = CgResultEntry5
	end
	return CgResultEntry5
end

return ReactModule.memo(ReactModule.forwardRef(Empty))