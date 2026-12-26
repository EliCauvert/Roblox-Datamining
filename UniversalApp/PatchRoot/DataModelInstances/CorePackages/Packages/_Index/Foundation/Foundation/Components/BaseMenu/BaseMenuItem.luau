-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 8.7ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIconsModule = require(Parent.BuilderIcons)
local LoggerModule = require(Foundation.Utility.Logger)
local ReactModule = require(Parent.React)
local ConstantsModule = require(Foundation.Constants)
local IconModule = require(Foundation.Components.Icon)
local PopoverModule = require(Foundation.Components.Popover)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local UseBindableModule = require(Foundation.Utility.useBindable)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local UseComposedRefFunction = require(Parent.ReactUtils).useComposedRef
local _ = require(Foundation.Enums.InputSize)
local PopoverAlignModule = require(Foundation.Enums.PopoverAlign)
local PopoverSideModule = require(Foundation.Enums.PopoverSide)
local RadiusModule = require(Foundation.Enums.Radius)
local BaseMenuItemAccessoryModule = require(script.Parent.BaseMenuItemAccessory)
local BaseMenuContextModule = require(script.Parent.BaseMenuContext)
local BaseMenuScrollContainerModule = require(script.Parent.BaseMenuScrollContainer)
local UseBaseMenuItemVariantsModule = require(script.Parent.useBaseMenuItemVariants)
local UseMenuItemHoverModule = require(script.Parent.useMenuItemHover)
local Flags = { isChecked = false }

local function resolveAccessory(IconName) --[[ Line: 66 | Recovered 2 calls inlined by the compiler ]]
	return if IconName == nil then nil elseif type(IconName) == "string" then { iconName = IconName } else IconName
end

local function getContainerPadding(Container, IsIsChecked)
	return {
		left = UDim.new(0, (if IsIsChecked then Container.paddingLeftWithCheck else Container.paddingLeftWithoutCheck) or 0),
		right = UDim.new(0, Container.paddingRight or 0)
	}
end

return ReactModule.memo(ReactModule.forwardRef(function(p1, p2)
	-- upvalues: WithDefaultsModule (copy), Flags (copy), ReactModule (copy), BaseMenuContextModule (copy), UseTokensModule (copy), UseBaseMenuItemVariantsModule (copy), UseMenuItemHoverModule (copy), LoggerModule (copy), UseBindableModule (copy), UseComposedRefFunction (copy), getContainerPadding (copy), ViewModule (copy), IconModule (copy), BuilderIconsModule (copy), BaseMenuItemAccessoryModule (copy), TextModule (copy), WithCommonPropsModule (copy), ConstantsModule (copy), BaseMenuScrollContainerModule (copy), PopoverModule (copy), PopoverSideModule (copy), PopoverAlignModule (copy), RadiusModule (copy), resolveAccessory (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, Flags)
	local UseContextResult = ReactModule.useContext(BaseMenuContextModule)
	local IsHasLeading = if WithDefaultsModuleResult.menuHasLeading == nil then UseContextResult.hasLeading == true else WithDefaultsModuleResult.menuHasLeading
	local IsIsChecked = if WithDefaultsModuleResult.menuHasCheck == nil then WithDefaultsModuleResult.isChecked == true else WithDefaultsModuleResult.menuHasCheck
	local UseTokensModuleResult = UseTokensModule()
	local Size = WithDefaultsModuleResult.size or UseContextResult.size
	local Depth = UseContextResult.depth
	local HasChildren = WithDefaultsModuleResult.children ~= nil
	local IsHoverOpenPathEntryMatch: boolean = HasChildren and UseContextResult.hoverOpenPath[Depth] == WithDefaultsModuleResult.id
	local Leading = WithDefaultsModuleResult.leading or WithDefaultsModuleResult.icon
	local ResolveAccessoryResult = resolveAccessory(Leading)
	local Trailing = WithDefaultsModuleResult.trailing
	local ResolveAccessoryResult1 = resolveAccessory(Trailing)
	local HasMaxHeight = UseContextResult.maxHeight ~= nil
	local UseBaseMenuItemVariantsModuleResult = UseBaseMenuItemVariantsModule(UseTokensModuleResult, Size, HasMaxHeight)
	local UseRefResult = ReactModule.useRef(nil)
	local NoHasChildren: boolean = WithDefaultsModuleResult.isChecked == true and not HasChildren
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(true)
	end, {})
	local HasResolveAccessoryResult = ResolveAccessoryResult ~= nil
	ReactModule.useEffect(function()
		-- upvalues: HasResolveAccessoryResult (copy), UseContextResult (copy)
		if HasResolveAccessoryResult and UseContextResult.setHasLeading then
			UseContextResult.setHasLeading()
		end
	end, {
		HasResolveAccessoryResult,
		UseContextResult.setHasLeading
	})
	UseMenuItemHoverModule({
		itemRef = UseRefResult,
		id = WithDefaultsModuleResult.id,
		depth = Depth,
		isSubmenu = HasChildren,
		isDisabled = WithDefaultsModuleResult.isDisabled,
		hoverOpenAtDepth = UseContextResult.hoverOpenAtDepth,
		hoverCloseAtDepth = UseContextResult.hoverCloseAtDepth
	})
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: HasChildren (copy), WithDefaultsModuleResult (copy), UseContextResult (copy), IsHoverOpenPathEntryMatch (copy), Depth (copy), LoggerModule (upval)
		if not HasChildren then
			if UseContextResult.hoverReset then
				UseContextResult.hoverReset()
			end
			local OnActivated: (any) -> () = if WithDefaultsModuleResult.onActivated then WithDefaultsModuleResult.onActivated else UseContextResult.onActivated
			
			if OnActivated then
				OnActivated(WithDefaultsModuleResult.id)
			else
				LoggerModule:warning("Menu should have either onActivated on itself or on all of its children")
			end
			if Depth > 1 and UseContextResult.onNestedLeafActivated then
				UseContextResult.onNestedLeafActivated()
			end
		elseif WithDefaultsModuleResult.isDisabled then
			return
		end
		if UseContextResult.hoverOpenAtDepth and not IsHoverOpenPathEntryMatch then
			UseContextResult.hoverOpenAtDepth(Depth, WithDefaultsModuleResult.id, true)
		end
	end, {
		HasChildren, WithDefaultsModuleResult.isDisabled, IsHoverOpenPathEntryMatch,
		Depth, WithDefaultsModuleResult.id, WithDefaultsModuleResult.onActivated,
		UseContextResult.onActivated, UseContextResult.onNestedLeafActivated,
		UseContextResult.hoverOpenAtDepth, UseContextResult.hoverReset
	})
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: UseContextResult (copy)
		if UseContextResult.hoverReset then
			UseContextResult.hoverReset()
		end
	end, { UseContextResult.hoverReset })
	local UseBindableModuleResult = UseBindableModule(UseContextResult.maxHeight)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseTokensModuleResult (copy)
		return {
			radius = UDim.new(0, UseTokensModuleResult.Radius.Small),
			offset = UseTokensModuleResult.Size.Size_200,
			borderWidth = UseTokensModuleResult.Stroke.Thicker
		}
	end, { UseTokensModuleResult })
	local UseComposedRefResult = UseComposedRefFunction(UseRefResult, p2)
	local ContainerPadding = getContainerPadding(UseBaseMenuItemVariantsModuleResult.container, IsIsChecked)
	local Gap = UseBaseMenuItemVariantsModuleResult.wrapper and UseBaseMenuItemVariantsModuleResult.wrapper.gap or 0
	local Element = if IsIsChecked then ReactModule.createElement(ViewModule, {
		LayoutOrder = 1,
		tag = `{UseBaseMenuItemVariantsModuleResult.slotAlign.tag} {UseBaseMenuItemVariantsModuleResult.check.tag}`,
		testId = `{WithDefaultsModuleResult.testId}--check-column`
	}, {
		Check = if NoHasChildren then ReactModule.createElement(IconModule, {
			name = BuilderIconsModule.Icon.Check,
			style = UseBaseMenuItemVariantsModuleResult.check.style,
			size = UseBaseMenuItemVariantsModuleResult.check.size,
			testId = `{WithDefaultsModuleResult.testId}--checkmark`
		}) else nil
	}) else nil
	local Element1 = if ResolveAccessoryResult == nil then if IsHasLeading then ReactModule.createElement(ViewModule, {
		LayoutOrder = 1,
		tag = `{UseBaseMenuItemVariantsModuleResult.slotAlign.tag} {UseBaseMenuItemVariantsModuleResult.icon.tag}`
	}) else nil else ReactModule.createElement(BaseMenuItemAccessoryModule, {
		LayoutOrder = 1,
		accessory = ResolveAccessoryResult,
		iconVariant = UseBaseMenuItemVariantsModuleResult.icon,
		size = Size,
		tokens = UseTokensModuleResult,
		testId = `{WithDefaultsModuleResult.testId}--leading`
	})
	local Element2 = ReactModule.createElement(TextModule, {
		LayoutOrder = 2,
		Text = WithDefaultsModuleResult.text,
		tag = UseBaseMenuItemVariantsModuleResult.text.tag
	})
	local Element3 = if HasChildren then ReactModule.createElement(IconModule, {
		LayoutOrder = 3,
		name = BuilderIconsModule.Icon.ChevronSmallRight,
		style = UseBaseMenuItemVariantsModuleResult.check.style,
		size = UseBaseMenuItemVariantsModuleResult.chevron.size,
		testId = `{WithDefaultsModuleResult.testId}--chevron`
	}) elseif ResolveAccessoryResult1 == nil then nil else ReactModule.createElement(BaseMenuItemAccessoryModule, {
		LayoutOrder = 3,
		accessory = ResolveAccessoryResult1,
		iconVariant = UseBaseMenuItemVariantsModuleResult.icon,
		size = Size,
		tokens = UseTokensModuleResult,
		testId = `{WithDefaultsModuleResult.testId}--trailing`
	})
	local Element4 = ReactModule.createElement(ViewModule, WithCommonPropsModule(WithDefaultsModuleResult, {
		GroupTransparency = if WithDefaultsModuleResult.isDisabled then ConstantsModule.DISABLED_TRANSPARENCY else nil,
		isDisabled = WithDefaultsModuleResult.isDisabled,
		onActivated = UseResult1,
		selection = { Selectable = not WithDefaultsModuleResult.isDisabled },
		cursor = UseMemoResult,
		tag = UseBaseMenuItemVariantsModuleResult.container.tag,
		padding = ContainerPadding,
		layout = {
			FillDirection = Enum.FillDirection.Horizontal,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, 0),
			SortOrder = Enum.SortOrder.LayoutOrder
		},
		ref = UseComposedRefResult
	}), {
		Check = Element,
		Wrapper = ReactModule.createElement(ViewModule, {
			LayoutOrder = 2,
			tag = "auto-xy",
			flexItem = { FlexMode = Enum.UIFlexMode.Fill },
			layout = {
				FillDirection = Enum.FillDirection.Horizontal,
				HorizontalFlex = Enum.UIFlexAlignment.SpaceBetween,
				VerticalAlignment = Enum.VerticalAlignment.Center,
				Padding = UDim.new(0, Gap),
				SortOrder = Enum.SortOrder.LayoutOrder
			}
		}, {
			Leading = Element1,
			Title = Element2,
			Trailing = Element3
		})
	})
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: UseContextResult (copy), Size (copy), UseStateResult (copy), UseResult (copy), Depth (copy)
		return {
			onActivated = UseContextResult.onActivated,
			onNestedLeafActivated = UseContextResult.onNestedLeafActivated,
			size = Size,
			hasLeading = UseStateResult,
			setHasLeading = UseResult,
			hoverOpenPath = UseContextResult.hoverOpenPath,
			hoverOpenAtDepth = UseContextResult.hoverOpenAtDepth,
			hoverCloseAtDepth = UseContextResult.hoverCloseAtDepth,
			hoverReset = UseContextResult.hoverReset,
			depth = Depth + 1,
			maxHeight = UseContextResult.maxHeight
		}
	end, {
		UseContextResult.onActivated, UseContextResult.onNestedLeafActivated, Size,
		UseStateResult, UseContextResult.hoverOpenPath,
		UseContextResult.hoverOpenAtDepth, UseContextResult.hoverCloseAtDepth,
		UseContextResult.hoverReset, Depth, UseContextResult.maxHeight
	})
	
	if HasChildren then
		local Standard = UseTokensModuleResult.Stroke.Standard
		local Size1: number = UseBaseMenuItemVariantsModuleResult.groupPadding.size
		local Element5 = ReactModule.createElement(BaseMenuContextModule.Provider, { value = UseMemoResult1 }, WithDefaultsModuleResult.children)
		local Element51 = if HasMaxHeight then ReactModule.createElement(BaseMenuScrollContainerModule, {
			maxHeight = UseBindableModuleResult,
			scrollViewProps = {
				tag = UseBaseMenuItemVariantsModuleResult.submenuContent.tag
			}
		}, Element5) else ReactModule.createElement(ViewModule, {
			tag = UseBaseMenuItemVariantsModuleResult.submenuContent.tag
		}, Element5)
		
		return ReactModule.createElement(ReactModule.Fragment, nil, {
			Item = Element4,
			Submenu = ReactModule.createElement(PopoverModule.Root, {
				isOpen = IsHoverOpenPathEntryMatch,
				testId = `{WithDefaultsModuleResult.testId}--submenu`
			}, {
				Anchor = ReactModule.createElement(PopoverModule.Anchor, { anchorRef = UseRefResult }),
				Content = ReactModule.createElement(PopoverModule.Content, {
					hasArrow = false,
					side = {
						position = PopoverSideModule.Right,
						offset = Size1 / 2 + Standard
					},
					align = { position = PopoverAlignModule.Start, offset = -Size1 },
					onPressedOutside = UseResult2,
					backgroundStyle = UseTokensModuleResult.Color.Surface.Surface_200,
					radius = RadiusModule.Medium
				}, Element51)
			})
		})
	else
		return Element4
	end
end))