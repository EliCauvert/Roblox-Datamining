local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local BaseMenuModule = require(Foundation.Components.BaseMenu)
local PopoverModule = require(Foundation.Components.Popover)
local _ = require(Foundation.Components.Types)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local RadiusModule = require(Foundation.Enums.Radius)
local config = {
	testId = "--foundation-menu",
	size = require(Foundation.Enums.InputSize).Medium,
	side = require(Foundation.Enums.PopoverSide).Bottom,
	align = require(Foundation.Enums.PopoverAlign).Start
}

local function Menu(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), Menu (copy), WithDefaultsModule (copy), config (copy), UseTokensModule (copy), WithCommonPropsModule (copy), ReactModule (copy), PopoverModule (copy), BaseMenuModule (copy), RadiusModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(34, Menu)
	local CgResultEntry = CgResult[2]
	
	if CgResult[1] ~= p1 then
		CgResultEntry = WithDefaultsModule(p1, config)
		CgResult[1] = p1
		CgResult[2] = CgResultEntry
	end
	local UseTokensModuleResult = UseTokensModule()
	local Standard = UseTokensModuleResult.Stroke.Standard
	local IsOpen = CgResultEntry.isOpen
	local TestId = CgResultEntry.testId
	local CgResultEntry1 = CgResult[4]
	
	if CgResult[3] ~= CgResultEntry then
		CgResultEntry1 = WithCommonPropsModule(CgResultEntry, { anchorRef = CgResultEntry.anchorRef })
		CgResult[3] = CgResultEntry
		CgResult[4] = CgResultEntry1
	end
	local Children = if CgResultEntry.anchorRef then nil else CgResultEntry.children
	local CgResultEntry2 = CgResult[7]
	
	if CgResult[5] ~= CgResultEntry1 or CgResult[6] ~= Children then
		CgResultEntry2 = ReactModule.createElement(PopoverModule.Anchor, CgResultEntry1, Children)
		CgResult[5] = CgResultEntry1
		CgResult[6] = Children
		CgResult[7] = CgResultEntry2
	end
	local Side = CgResultEntry.side
	local NewStandard = Standard + UseTokensModuleResult.Padding.Small
	local CgResultEntry3 = CgResult[10]
	
	if CgResult[8] ~= Side or CgResult[9] ~= NewStandard then
		CgResultEntry3 = { position = Side, offset = NewStandard }
		CgResult[8] = Side
		CgResult[9] = NewStandard
		CgResult[10] = CgResultEntry3
	end
	local Align = CgResultEntry.align
	local OnPressedOutside = CgResultEntry.onPressedOutside
	local Surface200 = UseTokensModuleResult.Color.Surface.Surface_200
	local Selection = CgResultEntry.selection
	local SelectionGroup = CgResultEntry.selectionGroup
	local KeepMounted = CgResultEntry.keepMounted
	local Items = CgResultEntry.items
	local Size = CgResultEntry.size
	local Width = CgResultEntry.width
	local MaxHeight = CgResultEntry.maxHeight
	local OnActivated = CgResultEntry.onActivated
	local OnPressedOutside1 = CgResultEntry.onPressedOutside
	local KeepMounted1 = CgResultEntry.keepMounted
	local IsOpen1 = if KeepMounted1 then CgResultEntry.isOpen else nil
	local _ = CgResult[18]
	local CgResultEntry4 = CgResult[19]
	
	if CgResult[11] ~= Items or CgResult[12] ~= MaxHeight or CgResult[13] ~= OnActivated or CgResult[14] ~= OnPressedOutside1 or CgResult[15] ~= Size or CgResult[16] ~= Width or CgResult[17] ~= IsOpen1 then
		local JsxResult2 = ReactCompilerRuntimeModule.jsx(BaseMenuModule.Root, {
			items = Items,
			size = Size,
			width = Width,
			maxHeight = MaxHeight,
			onActivated = OnActivated,
			onNestedLeafActivated = OnPressedOutside1,
			radius = RadiusModule.Medium,
			isOpen = IsOpen1
		})
		CgResultEntry4 = ReactModule.createElement(ReactModule.Fragment, nil, { Menu = JsxResult2 })
		CgResult[11] = Items
		CgResult[12] = MaxHeight
		CgResult[13] = OnActivated
		CgResult[14] = OnPressedOutside1
		CgResult[15] = Size
		CgResult[16] = Width
		CgResult[17] = IsOpen1
		CgResult[18] = JsxResult2
		CgResult[19] = CgResultEntry4
	end
	local JsxResult = CgResult[29]
	
	if CgResult[20] ~= Ref or CgResult[21] ~= Align or CgResult[22] ~= KeepMounted1 or CgResult[23] ~= OnPressedOutside1 or CgResult[24] ~= Selection or CgResult[25] ~= SelectionGroup or CgResult[26] ~= Surface200 or CgResult[27] ~= CgResultEntry3 or CgResult[28] ~= CgResultEntry4 then
		JsxResult = ReactCompilerRuntimeModule.jsx(PopoverModule.Content, {
			hasArrow = false,
			side = CgResultEntry3,
			align = Align,
			onPressedOutside = OnPressedOutside,
			backgroundStyle = Surface200,
			radius = RadiusModule.Medium,
			ref = Ref,
			selection = Selection,
			selectionGroup = SelectionGroup,
			keepMounted = KeepMounted
		}, CgResultEntry4)
		CgResult[20] = Ref
		CgResult[21] = Align
		CgResult[22] = KeepMounted1
		CgResult[23] = OnPressedOutside1
		CgResult[24] = Selection
		CgResult[25] = SelectionGroup
		CgResult[26] = Surface200
		CgResult[27] = CgResultEntry3
		CgResult[28] = CgResultEntry4
		CgResult[29] = JsxResult
	end
	local JsxResult1 = CgResult[34]
	
	if CgResult[30] ~= IsOpen or CgResult[31] ~= TestId or (CgResult[32] ~= CgResultEntry2 or CgResult[33] ~= JsxResult) then
		JsxResult1 = ReactCompilerRuntimeModule.jsx(PopoverModule.Root, { isOpen = IsOpen, testId = TestId }, { Anchor = CgResultEntry2, Content = JsxResult })
		CgResult[30] = IsOpen
		CgResult[31] = TestId
		CgResult[32] = CgResultEntry2
		CgResult[33] = JsxResult
		CgResult[34] = JsxResult1
	end
	return JsxResult1
end

return ReactModule.memo(ReactModule.forwardRef(Menu))