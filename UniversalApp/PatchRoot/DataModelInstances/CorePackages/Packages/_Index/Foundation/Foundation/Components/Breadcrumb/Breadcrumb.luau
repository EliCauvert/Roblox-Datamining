local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ReactModule = require(Parent.React)
local Icon = require(Parent.BuilderIcons).Icon
local ButtonVariantModule = require(Foundation.Enums.ButtonVariant)
local LinkVariantModule = require(Foundation.Enums.LinkVariant)
local IconModule = require(Foundation.Components.Icon)
local IconButtonModule = require(Foundation.Components.IconButton)
local LinkModule = require(Foundation.Components.Link)
local MenuModule = require(Foundation.Components.Menu)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local BreadcrumbAccessoryModule = require(script.Parent.BreadcrumbAccessory)
local UseBreadcrumbVariantsModule = require(script.Parent.useBreadcrumbVariants)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local config = {
	testId = "--foundation-breadcrumb",
	size = require(Foundation.Enums.InputSize).Medium
}

local function BreadcrumbItem(Frame: Frame)
	-- upvalues: ReactCompilerRuntimeModule (copy), BreadcrumbItem (copy), TextModule (copy), LinkModule (copy), LinkVariantModule (copy), BreadcrumbAccessoryModule (copy), IconModule (copy), Icon (copy), ViewModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(28, BreadcrumbItem)
	local Text = nil
	
	if Frame.isCurrent or Frame.item.onActivated == nil then
		local Tag = if Frame.isCurrent then Frame.variantProps.current.tag else Frame.variantProps.label.tag
		local Text1 = ("" .. tostring(Frame.testId)) .. "--text"
		local CgResultEntry = CgResult[9]
		
		if CgResult[6] ~= Frame.item.text or CgResult[7] ~= Tag or CgResult[8] ~= Text1 then
			CgResultEntry = ReactCompilerRuntimeModule.jsx(TextModule, {
				LayoutOrder = 1,
				Text = Frame.item.text,
				tag = Tag,
				testId = Text1
			})
			CgResult[6] = Frame.item.text
			CgResult[7] = Tag
			CgResult[8] = Text1
			CgResult[9] = CgResultEntry
		end
		Text = CgResultEntry
	else
		local Text1 = ("" .. tostring(Frame.testId)) .. "--link"
		local CgResultEntry1 = CgResult[5]
		
		if CgResult[1] ~= Frame.item.onActivated or CgResult[2] ~= Frame.item.text or CgResult[3] ~= Frame.size or CgResult[4] ~= Text1 then
			CgResultEntry1 = ReactCompilerRuntimeModule.jsx(LinkModule, {
				hasUnderline = false,
				LayoutOrder = 1,
				text = Frame.item.text,
				onActivated = Frame.item.onActivated,
				variant = LinkVariantModule.Standard,
				size = Frame.size,
				testId = Text1
			})
			local Text2 = Frame.item.text
			local Size = Frame.size
			CgResult[1] = Frame.item.onActivated
			CgResult[2] = Text2
			CgResult[3] = Size
			CgResult[4] = Text1
			CgResult[5] = CgResultEntry1
		end
		Text = CgResultEntry1
	end
	local OnDropdownActivated = if Frame.hasDropdown then Frame.onDropdownActivated else nil
	local Leading = nil
	
	if Frame.item.leading == nil then
		Leading = nil
	else
		local Text3 = ("" .. tostring(Frame.testId)) .. "--leading"
		local CgResultEntry = CgResult[13]
		
		if CgResult[10] ~= Frame.item.leading or CgResult[11] ~= Frame.variantProps.accessory or CgResult[12] ~= Text3 then
			CgResultEntry = ReactCompilerRuntimeModule.jsx(BreadcrumbAccessoryModule, {
				LayoutOrder = 1,
				config = Frame.item.leading,
				variant = Frame.variantProps.accessory,
				testId = Text3
			})
			local Accessory = Frame.variantProps.accessory
			CgResult[10] = Frame.item.leading
			CgResult[11] = Accessory
			CgResult[12] = Text3
			CgResult[13] = CgResultEntry
		end
		Leading = CgResultEntry
	end
	local Chevron = nil
	if Frame.hasDropdown then
		local Text4 = ("" .. tostring(Frame.testId)) .. "--chevron"
		local JsxResult = CgResult[17]
		
		if CgResult[14] ~= Frame.variantProps.accessory.iconSize or CgResult[15] ~= Frame.variantProps.accessory.style or CgResult[16] ~= Text4 then
			JsxResult = ReactCompilerRuntimeModule.jsx(IconModule, {
				LayoutOrder = 2,
				name = Icon.ChevronLargeDown,
				size = Frame.variantProps.accessory.iconSize,
				style = Frame.variantProps.accessory.style,
				testId = Text4
			})
			local Style = Frame.variantProps.accessory.style
			CgResult[14] = Frame.variantProps.accessory.iconSize
			CgResult[15] = Style
			CgResult[16] = Text4
			CgResult[17] = JsxResult
		end
		Chevron = JsxResult
	else
		Chevron = nil
	end
	local _ = CgResult[27]
	local JsxResult1 = CgResult[28]
	
	if CgResult[18] ~= Frame.LayoutOrder or CgResult[19] ~= Frame.item.ref or CgResult[20] ~= Frame.testId or CgResult[21] ~= Frame.variantProps.item.tag or CgResult[22] ~= Frame.variantProps.itemText.tag or (CgResult[23] ~= OnDropdownActivated or CgResult[24] ~= Leading or (CgResult[25] ~= Chevron or CgResult[26] ~= Text)) then
		local JsxResult = ReactCompilerRuntimeModule.jsx(ViewModule, { LayoutOrder = 2, tag = Frame.variantProps.itemText.tag }, { Text = Text, Chevron = Chevron })
		JsxResult1 = ReactCompilerRuntimeModule.jsx(ViewModule, {
			tag = Frame.variantProps.item.tag,
			ref = Frame.item.ref,
			onActivated = OnDropdownActivated,
			LayoutOrder = Frame.LayoutOrder,
			testId = Frame.testId
		}, { Leading = Leading, ItemText = JsxResult })
		local Ref = Frame.item.ref
		local TestId = Frame.testId
		local Tag = Frame.variantProps.item.tag
		local Tag1 = Frame.variantProps.itemText.tag
		CgResult[18] = Frame.LayoutOrder
		CgResult[19] = Ref
		CgResult[20] = TestId
		CgResult[21] = Tag
		CgResult[22] = Tag1
		CgResult[23] = OnDropdownActivated
		CgResult[24] = Leading
		CgResult[25] = Chevron
		CgResult[26] = Text
		CgResult[27] = JsxResult
		CgResult[28] = JsxResult1
	end
	return JsxResult1
end

ReactCompilerRuntimeModule.am(BreadcrumbItem, {
	"LayoutOrder", "hasDropdown", "isCurrent", "item", "onDropdownActivated",
	"size", "testId", "variantProps"
})

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: WithDefaultsModule (copy), config (copy), UseTokensModule (copy), UseBreadcrumbVariantsModule (copy), ReactModule (copy), IconButtonModule (copy), Icon (copy), ButtonVariantModule (copy), BreadcrumbItem (copy), ViewModule (copy), TextModule (copy), MenuModule (copy), WithCommonPropsModule (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	local UseBreadcrumbVariantsModuleResult = UseBreadcrumbVariantsModule(UseTokensModule(), WithDefaultsModuleResult.size)
	local CountItems = #WithDefaultsModuleResult.items
	local IsCountItemsAbove = CountItems > 4
	local UseRefResult = ReactModule.useRef(nil)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	ReactModule.useEffect(function()
		-- upvalues: IsCountItemsAbove (copy), UseStateResult2 (copy)
		if not IsCountItemsAbove then
			UseStateResult2(false)
		end
	end, { IsCountItemsAbove })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(function(p2): boolean
			return not p2
		end)
	end, {})
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(false)
	end, {})
	local UseResult2 = ReactModule.useCallback(function(p2)
		-- upvalues: UseStateResult2 (copy), WithDefaultsModuleResult (copy)
		UseStateResult2(false)
		local Item = WithDefaultsModuleResult.items[p2]
		
		if Item and Item.onActivated then
			Item.onActivated()
		end
	end, { WithDefaultsModuleResult.items })
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: IsCountItemsAbove (copy), WithDefaultsModuleResult (copy), CountItems (copy)
		if IsCountItemsAbove then
			return {
				{ index = 1, item = WithDefaultsModuleResult.items[1] },
				{ overflow = true },
				{
					item = WithDefaultsModuleResult.items[CountItems],
					index = CountItems
				}
			}
		end
		local List = {}
		
		for Index, item in WithDefaultsModuleResult.items do
			table.insert(List, { item = item, index = Index })
		end
		return List
	end, {
		WithDefaultsModuleResult.items,
		CountItems,
		IsCountItemsAbove
	})
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: IsCountItemsAbove (copy), CountItems (copy), WithDefaultsModuleResult (copy)
		local List = {}
		
		if IsCountItemsAbove then
			for i = 2, CountItems - 1 do
				local Item = WithDefaultsModuleResult.items[i]
				table.insert(List, {
					id = i,
					text = Item.text,
					isDisabled = Item.onActivated == nil
				})
			end
		end
		return List
	end, {
		WithDefaultsModuleResult.items,
		CountItems,
		IsCountItemsAbove
	})
	local Elements = {}
	
	for i, value in UseMemoResult do
		if value.overflow then
			Elements.Overflow = ReactModule.createElement(IconButtonModule, {
				icon = Icon.ThreeDotsHorizontal,
				onActivated = UseResult,
				ref = UseRefResult,
				size = UseBreadcrumbVariantsModuleResult.overflow.size,
				variant = ButtonVariantModule.Standard,
				LayoutOrder = 2 * i - 1,
				testId = `{WithDefaultsModuleResult.testId}--overflow`
			})
		else
			local Item = value.item
			local Index = value.index
			local IsIndexMatch = Index == CountItems
			Elements[`Item{Index}`] = ReactModule.createElement(BreadcrumbItem, {
				item = Item,
				isCurrent = IsIndexMatch,
				hasDropdown = IsIndexMatch and WithDefaultsModuleResult.onDropdownActivated ~= nil,
				onDropdownActivated = if IsIndexMatch then WithDefaultsModuleResult.onDropdownActivated else nil,
				size = WithDefaultsModuleResult.size,
				variantProps = UseBreadcrumbVariantsModuleResult,
				LayoutOrder = 2 * i - 1,
				testId = Item.testId or `{WithDefaultsModuleResult.testId}--item-{Index}`
			})
		end
		if i ~= #UseMemoResult then
			local Overflow = if value.overflow then "overflow" else value.index
			Elements[`Separator{Overflow}`] = ReactModule.createElement(ViewModule, {
				tag = UseBreadcrumbVariantsModuleResult.separator.tag,
				LayoutOrder = 2 * i,
				testId = `{WithDefaultsModuleResult.testId}--separator-{Overflow}`
			}, {
				Slash = ReactModule.createElement(TextModule, {
					Text = "/",
					LayoutOrder = 1,
					tag = UseBreadcrumbVariantsModuleResult.separator.textTag,
					testId = `{WithDefaultsModuleResult.testId}--separator-{Overflow}--text`
				})
			})
		end
	end
	if IsCountItemsAbove then
		Elements.OverflowMenu = ReactModule.createElement(MenuModule, {
			isOpen = UseStateResult,
			items = UseMemoResult1,
			size = WithDefaultsModuleResult.size,
			anchorRef = UseRefResult,
			onActivated = UseResult2,
			onPressedOutside = UseResult1,
			LayoutOrder = #UseMemoResult * 2,
			testId = `{WithDefaultsModuleResult.testId}--overflow-menu`
		})
	end
	return ReactModule.createElement(ViewModule, WithCommonPropsModule(WithDefaultsModuleResult, {
		tag = UseBreadcrumbVariantsModuleResult.container.tag,
		ref = Ref
	}), Elements)
end))