-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.1ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIconsModule = require(Parent.BuilderIcons)
local ReactModule = require(Parent.React)
local Icon = BuilderIconsModule.Icon
local ButtonVariantModule = require(Foundation.Enums.ButtonVariant)
local InputSizeModule = require(Foundation.Enums.InputSize)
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
local Data = {
	testId = "--foundation-breadcrumb",
	size = InputSizeModule.Medium
}

local function BreadcrumbItem(Frame)
	-- upvalues: ReactModule (copy), TextModule (copy), LinkModule (copy), LinkVariantModule (copy), ViewModule (copy), BreadcrumbAccessoryModule (copy), IconModule (copy), Icon (copy)
	local Item = Frame.item
	local VariantProps = Frame.variantProps
	local TestId = Frame.testId
	local Element = if Frame.isCurrent or Item.onActivated == nil then ReactModule.createElement(TextModule, {
		LayoutOrder = 1,
		Text = Item.text,
		tag = if Frame.isCurrent then VariantProps.current.tag else VariantProps.label.tag,
		testId = `{TestId}--text`
	}) else ReactModule.createElement(LinkModule, {
		hasUnderline = false,
		LayoutOrder = 1,
		text = Item.text,
		onActivated = Item.onActivated,
		variant = LinkVariantModule.Standard,
		size = Frame.size,
		testId = `{TestId}--link`
	})
	
	return ReactModule.createElement(ViewModule, {
		tag = VariantProps.item.tag,
		ref = Item.ref,
		onActivated = if Frame.hasDropdown then Frame.onDropdownActivated else nil,
		LayoutOrder = Frame.LayoutOrder,
		testId = TestId
	}, {
		Leading = if Item.leading == nil then nil else ReactModule.createElement(BreadcrumbAccessoryModule, {
			LayoutOrder = 1,
			config = Item.leading,
			variant = VariantProps.accessory,
			testId = `{TestId}--leading`
		}),
		ItemText = ReactModule.createElement(ViewModule, { LayoutOrder = 2, tag = VariantProps.itemText.tag }, {
			Text = Element,
			Chevron = if Frame.hasDropdown then ReactModule.createElement(IconModule, {
				LayoutOrder = 2,
				name = Icon.ChevronLargeDown,
				size = VariantProps.accessory.iconSize,
				style = VariantProps.accessory.style,
				testId = `{TestId}--chevron`
			}) else nil
		})
	})
end

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: WithDefaultsModule (copy), Data (copy), UseTokensModule (copy), UseBreadcrumbVariantsModule (copy), ReactModule (copy), IconButtonModule (copy), Icon (copy), ButtonVariantModule (copy), BreadcrumbItem (copy), ViewModule (copy), TextModule (copy), MenuModule (copy), WithCommonPropsModule (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, Data)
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
		
		for Index, Item in WithDefaultsModuleResult.items do
			table.insert(List, { item = Item, index = Index })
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
	
	for i, Value in UseMemoResult do
		if Value.overflow then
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
			local Item = Value.item
			local Index = Value.index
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
			local Overflow = if Value.overflow then "overflow" else Value.index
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