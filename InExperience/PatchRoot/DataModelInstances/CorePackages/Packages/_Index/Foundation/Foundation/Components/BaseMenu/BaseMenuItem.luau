local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIconsModule = require(Parent.BuilderIcons)
local DashModule = require(Parent.Dash)
local LoggerModule = require(Foundation.Utility.Logger)
local ReactModule = require(Parent.React)
local ConstantsModule = require(Foundation.Constants)
local FlagsModule = require(Foundation.Utility.Flags)
local IconModule = require(Foundation.Components.Icon)
local PopoverModule = require(Foundation.Components.Popover)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local MeasureAncestorScaleModule = require(Foundation.Utility.measureAncestorScale)
local UseBindableModule = require(Foundation.Utility.useBindable)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local UseComposedRefFunction = require(Parent.ReactUtils).useComposedRef
local AccessoryTypeModule = require(Foundation.Enums.AccessoryType)
local _ = require(Foundation.Enums.InputSize)
local PopoverAlignModule = require(Foundation.Enums.PopoverAlign)
local PopoverSideModule = require(Foundation.Enums.PopoverSide)
local RadiusModule = require(Foundation.Enums.Radius)
local BaseMenuItemAccessoryModule = require(script.Parent.BaseMenuItemAccessory)
local BaseMenuContextModule = require(script.Parent.BaseMenuContext)
local BaseMenuScrollContainerModule = require(script.Parent.BaseMenuScrollContainer)
local UseBaseMenuItemVariantsModule = require(script.Parent.useBaseMenuItemVariants)
local UseMenuItemHoverModule = require(script.Parent.useMenuItemHover)
local UseTrailingColumnModule = require(script.Parent.useTrailingColumn)
local config = { isChecked = false }

local function _(IconName)
	return if IconName == nil then nil elseif type(IconName) == "string" then { iconName = IconName } else IconName
end

local function MenuItemDescription(Frame)
	-- upvalues: ReactModule (copy), MeasureAncestorScaleModule (copy), ViewModule (copy), TextModule (copy)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(UDim2.new())
	
	return ReactModule.createElement(ViewModule, {
		tag = "auto-y",
		LayoutOrder = Frame.LayoutOrder,
		onAbsoluteSizeChanged = ReactModule.useCallback(function(Frame)
			-- upvalues: MeasureAncestorScaleModule (upval), UseBindingResult2 (copy)
			UseBindingResult2(UDim2.fromOffset(Frame.AbsoluteSize.X / MeasureAncestorScaleModule(Frame), 0))
		end, {})
	}, {
		Label = ReactModule.createElement(TextModule, {
			Text = Frame.text,
			Size = UseBindingResult,
			tag = Frame.tag,
			testId = Frame.testId
		})
	})
end

local function getContainerPadding(Container, IsIsChecked)
	return {
		left = UDim.new(0, (if IsIsChecked then Container.paddingLeftWithCheck else Container.paddingLeftWithoutCheck) or 0),
		right = UDim.new(0, Container.paddingRight or 0)
	}
end

local function SubmenuContextProvider(p1)
	-- upvalues: UseTrailingColumnModule (copy), ReactModule (copy), DashModule (copy), BaseMenuContextModule (copy)
	local UseTrailingColumnModuleResult = UseTrailingColumnModule()
	
	return ReactModule.createElement(BaseMenuContextModule.Provider, {
		value = ReactModule.useMemo(function()
			-- upvalues: DashModule (upval), p1 (copy), UseTrailingColumnModuleResult (copy)
			return DashModule.join(p1.baseContextValue, {
				hasTrailing = UseTrailingColumnModuleResult.hasTrailing,
				trailingColumnWidth = UseTrailingColumnModuleResult.trailingColumnWidth,
				setTrailingItemWidth = UseTrailingColumnModuleResult.setTrailingItemWidth
			})
		end, {
			p1.baseContextValue,
			UseTrailingColumnModuleResult.hasTrailing,
			UseTrailingColumnModuleResult.trailingColumnWidth,
			UseTrailingColumnModuleResult.setTrailingItemWidth
		})
	}, p1.children)
end

return ReactModule.memo(ReactModule.forwardRef(function(p1, p2)
	-- upvalues: WithDefaultsModule (copy), config (copy), ReactModule (copy), BaseMenuContextModule (copy), UseTokensModule (copy), FlagsModule (copy), UseBaseMenuItemVariantsModule (copy), MeasureAncestorScaleModule (copy), UseMenuItemHoverModule (copy), LoggerModule (copy), UseBindableModule (copy), UseComposedRefFunction (copy), getContainerPadding (copy), ViewModule (copy), IconModule (copy), BuilderIconsModule (copy), BaseMenuItemAccessoryModule (copy), AccessoryTypeModule (copy), TextModule (copy), MenuItemDescription (copy), WithCommonPropsModule (copy), ConstantsModule (copy), SubmenuContextProvider (copy), BaseMenuScrollContainerModule (copy), PopoverModule (copy), PopoverSideModule (copy), PopoverAlignModule (copy), RadiusModule (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	local UseContextResult = ReactModule.useContext(BaseMenuContextModule)
	local IsHasLeading = if WithDefaultsModuleResult.menuHasLeading == nil then UseContextResult.hasLeading == true else WithDefaultsModuleResult.menuHasLeading
	local IsIsChecked = if WithDefaultsModuleResult.menuHasCheck == nil then WithDefaultsModuleResult.isChecked == true else WithDefaultsModuleResult.menuHasCheck
	local UseTokensModuleResult = UseTokensModule()
	local Size = WithDefaultsModuleResult.size or UseContextResult.size
	local Depth = UseContextResult.depth
	local HasChildren = WithDefaultsModuleResult.children ~= nil
	local IsHoverOpenPathEntryMatch: boolean = HasChildren and UseContextResult.hoverOpenPath[Depth] == WithDefaultsModuleResult.id
	local Leading = WithDefaultsModuleResult.leading or WithDefaultsModuleResult.icon
	local Config = if Leading == nil then nil elseif type(Leading) == "string" then { iconName = Leading } else Leading
	local Trailing = WithDefaultsModuleResult.trailing
	local Config1 = if Trailing == nil then nil elseif type(Trailing) == "string" then { iconName = Trailing } else Trailing
	local IsNotDescriptionMatch: boolean = if FlagsModule.FoundationBaseMenuItemDescription then WithDefaultsModuleResult.description ~= nil and WithDefaultsModuleResult.description ~= "" else false
	local HasConfig: boolean = Config1 ~= nil or HasChildren
	local IsHasTrailing = if WithDefaultsModuleResult.menuHasTrailing == nil then UseContextResult.hasTrailing == true else WithDefaultsModuleResult.menuHasTrailing
	local HasMaxHeight = UseContextResult.maxHeight ~= nil
	local UseBaseMenuItemVariantsModuleResult = UseBaseMenuItemVariantsModule(UseTokensModuleResult, Size, HasMaxHeight)
	local UseRefResult = ReactModule.useRef(nil)
	local NoHasChildren: boolean = WithDefaultsModuleResult.isChecked == true and not HasChildren
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(true)
	end, {})
	local HasConfig1 = Config ~= nil
	ReactModule.useEffect(function()
		-- upvalues: HasConfig1 (copy), UseContextResult (copy)
		if HasConfig1 and UseContextResult.setHasLeading then
			UseContextResult.setHasLeading()
		end
	end, { HasConfig1, UseContextResult.setHasLeading })
	local UseRefResult1 = if FlagsModule.FoundationBaseMenuTrailingColumn then ReactModule.useRef({}) else nil
	local UseRefResult2 = if FlagsModule.FoundationBaseMenuTrailingColumn then ReactModule.useRef(0) else nil
	local NoMenuHasTrailing = WithDefaultsModuleResult.menuHasTrailing == nil
	
	if FlagsModule.FoundationBaseMenuTrailingColumn then
		ReactModule.useEffect(function()
			-- upvalues: UseContextResult (copy), HasConfig (copy), UseRefResult1 (copy), NoMenuHasTrailing (copy), UseRefResult2 (copy)
			local SetTrailingItemWidthFunction: (any, any, any) -> () = UseContextResult.setTrailingItemWidth
			
			if not HasConfig or not SetTrailingItemWidthFunction then
				return nil
			end
			local Current = UseRefResult1.current
			
			if NoMenuHasTrailing then
				SetTrailingItemWidthFunction(Current, UseRefResult2.current, true)
			end
			return function()
				-- upvalues: UseRefResult2 (upval), SetTrailingItemWidthFunction (copy), Current (copy)
				UseRefResult2.current = 0
				SetTrailingItemWidthFunction(Current, nil)
			end
		end, {
			HasConfig,
			NoMenuHasTrailing,
			UseContextResult.setTrailingItemWidth
		})
	end
	local UseResult1 = if FlagsModule.FoundationBaseMenuTrailingColumn then ReactModule.useCallback(function(Frame)
		-- upvalues: MeasureAncestorScaleModule (upval), UseRefResult2 (copy), UseContextResult (copy), UseRefResult1 (copy), NoMenuHasTrailing (copy)
		local XRatio = Frame.AbsoluteSize.X / MeasureAncestorScaleModule(Frame)
		UseRefResult2.current = XRatio
		
		if UseContextResult.setTrailingItemWidth then
			UseContextResult.setTrailingItemWidth(UseRefResult1.current, XRatio, NoMenuHasTrailing)
		end
	end, { UseContextResult.setTrailingItemWidth, NoMenuHasTrailing }) else nil
	local UseMemoResult1 = if FlagsModule.FoundationBaseMenuTrailingColumn then ReactModule.useMemo(function()
		-- upvalues: UseContextResult (copy)
		return if UseContextResult.trailingColumnWidth then UseContextResult.trailingColumnWidth:map(function(XOffset): UDim2
			return UDim2.fromOffset(XOffset, 0)
		end) else nil
	end, { UseContextResult.trailingColumnWidth }) else nil
	UseMenuItemHoverModule({
		itemRef = UseRefResult,
		id = WithDefaultsModuleResult.id,
		depth = Depth,
		isSubmenu = HasChildren,
		isDisabled = WithDefaultsModuleResult.isDisabled,
		hoverOpenAtDepth = UseContextResult.hoverOpenAtDepth,
		hoverCloseAtDepth = UseContextResult.hoverCloseAtDepth
	})
	local UseResult2 = ReactModule.useCallback(function()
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
		elseif WithDefaultsModuleResult.isDisabled then return end
		if UseContextResult.hoverOpenAtDepth and not IsHoverOpenPathEntryMatch then
			UseContextResult.hoverOpenAtDepth(Depth, WithDefaultsModuleResult.id, true)
			
			return
		end
	end, {
		HasChildren, WithDefaultsModuleResult.isDisabled, IsHoverOpenPathEntryMatch,
		Depth, WithDefaultsModuleResult.id, WithDefaultsModuleResult.onActivated,
		UseContextResult.onActivated, UseContextResult.onNestedLeafActivated,
		UseContextResult.hoverOpenAtDepth, UseContextResult.hoverReset
	})
	local UseResult3 = ReactModule.useCallback(function()
		-- upvalues: UseContextResult (copy)
		if UseContextResult.hoverReset then
			UseContextResult.hoverReset()
		end
	end, { UseContextResult.hoverReset })
	local UseBindableModuleResult = UseBindableModule(UseContextResult.maxHeight)
	local UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: UseTokensModuleResult (copy)
		return {
			radius = UDim.new(0, UseTokensModuleResult.Radius.Small),
			offset = UseTokensModuleResult.Size.Size_200,
			borderWidth = UseTokensModuleResult.Stroke.Thicker
		}
	end, { UseTokensModuleResult })
	local UseComposedRefResult = UseComposedRefFunction(UseRefResult, p2)
	local ContainerPadding = getContainerPadding(UseBaseMenuItemVariantsModuleResult.container, IsIsChecked)
	
	if FlagsModule.FoundationBaseMenuItemDescription and IsNotDescriptionMatch then
		local _UDim = UDim.new(0, UseBaseMenuItemVariantsModuleResult.descriptionContainer.paddingY)
		ContainerPadding.top = _UDim
		ContainerPadding.bottom = _UDim
	end
	local Layout = {
		FillDirection = Enum.FillDirection.Horizontal,
		VerticalAlignment = if FlagsModule.FoundationBaseMenuItemDescription and IsNotDescriptionMatch then Enum.VerticalAlignment.Top else Enum.VerticalAlignment.Center,
		Padding = UDim.new(0, 0),
		SortOrder = Enum.SortOrder.LayoutOrder
	}
	local Gap = UseBaseMenuItemVariantsModuleResult.wrapper and UseBaseMenuItemVariantsModuleResult.wrapper.gap or 0
	local Element = if IsIsChecked then ReactModule.createElement(ViewModule, {
		LayoutOrder = 1,
		tag = `{UseBaseMenuItemVariantsModuleResult.slotAlign.tag} {if FlagsModule.FoundationBaseMenuItemDescription and IsNotDescriptionMatch then UseBaseMenuItemVariantsModuleResult.descriptionCheck.tag else UseBaseMenuItemVariantsModuleResult.check.tag}`,
		testId = `{WithDefaultsModuleResult.testId}--check-column`
	}, {
		Check = if NoHasChildren then ReactModule.createElement(IconModule, {
			name = BuilderIconsModule.Icon.Check,
			style = UseBaseMenuItemVariantsModuleResult.check.style,
			size = UseBaseMenuItemVariantsModuleResult.check.size,
			testId = `{WithDefaultsModuleResult.testId}--checkmark`
		}) else nil
	}) else nil
	local Element2 = nil
	
	if Config == nil then
		if IsHasLeading then
			Element2 = ReactModule.createElement(ViewModule, {
				LayoutOrder = 1,
				tag = `{UseBaseMenuItemVariantsModuleResult.slotAlign.tag} {UseBaseMenuItemVariantsModuleResult.icon.tag}`
			})
		end
	else
		Element2 = ReactModule.createElement(BaseMenuItemAccessoryModule, {
			LayoutOrder = 1,
			accessory = Config,
			iconVariant = UseBaseMenuItemVariantsModuleResult.icon,
			size = Size,
			tokens = UseTokensModuleResult,
			testId = `{WithDefaultsModuleResult.testId}--leading`
		})
	end
	if FlagsModule.FoundationBaseMenuItemDescription and IsNotDescriptionMatch and not HasChildren and WithDefaultsModuleResult.trailing and WithDefaultsModuleResult.trailing.type == AccessoryTypeModule.Badge then
		local config1 = {
			LayoutOrder = 1,
			tag = "row align-y-center size-0-600 auto-x"
		}
		
		if Element then
			Element = ReactModule.createElement(ViewModule, config1, { Check = Element })
		end
		if Element2 then
			Element2 = ReactModule.createElement(ViewModule, config1, { Leading = Element2 })
		end
	end
	local Element1 = ReactModule.createElement(TextModule, {
		LayoutOrder = 2,
		Text = WithDefaultsModuleResult.text,
		tag = UseBaseMenuItemVariantsModuleResult.text.tag,
		sizeConstraint = if FlagsModule.FoundationBaseMenuItemDescription and IsNotDescriptionMatch then {
			MinSize = Vector2.new(0, UseBaseMenuItemVariantsModuleResult.descriptionContainer.slotHeight)
		} else nil
	})
	local Element3 = if HasChildren then ReactModule.createElement(IconModule, {
		LayoutOrder = if FlagsModule.FoundationBaseMenuTrailingColumn then 1 else 3,
		name = BuilderIconsModule.Icon.ChevronSmallRight,
		style = UseBaseMenuItemVariantsModuleResult.check.style,
		size = UseBaseMenuItemVariantsModuleResult.chevron.size,
		testId = `{WithDefaultsModuleResult.testId}--chevron`
	}) elseif Config1 == nil then nil else ReactModule.createElement(BaseMenuItemAccessoryModule, {
		LayoutOrder = if FlagsModule.FoundationBaseMenuTrailingColumn then 1 else 3,
		accessory = Config1,
		iconVariant = UseBaseMenuItemVariantsModuleResult.icon,
		size = Size,
		tokens = UseTokensModuleResult,
		testId = `{WithDefaultsModuleResult.testId}--trailing`
	})
	local Element4 = nil
	
	if FlagsModule.FoundationBaseMenuTrailingColumn then
		if IsHasTrailing or HasConfig then
			Element4 = ReactModule.createElement(ViewModule, {
				LayoutOrder = 3,
				tag = "row align-x-right align-y-center auto-xy",
				flexItem = if FlagsModule.FoundationBaseMenuItemDescription and (IsNotDescriptionMatch and HasChildren) then { ItemLineAlignment = Enum.ItemLineAlignment.Center } else nil,
				Size = if FlagsModule.FoundationBaseMenuItemDescription and IsNotDescriptionMatch and HasChildren then nil else UseMemoResult1,
				testId = `{WithDefaultsModuleResult.testId}--trailing-column`
			}, {
				Measure = if Element3 then ReactModule.createElement(ViewModule, {
					LayoutOrder = 1,
					tag = "auto-xy",
					onAbsoluteSizeChanged = UseResult1
				}, { Content = Element3 }) else nil
			})
		end
	elseif FlagsModule.FoundationBaseMenuItemDescription and IsNotDescriptionMatch and HasChildren then
		Element3 = ReactModule.createElement(ViewModule, {
			LayoutOrder = 3,
			tag = "auto-xy",
			flexItem = { ItemLineAlignment = Enum.ItemLineAlignment.Center }
		}, { Content = Element3 })
	end
	local Trailing1 = if FlagsModule.FoundationBaseMenuTrailingColumn then Element4 else Element3
	
	if FlagsModule.FoundationBaseMenuItemDescription and IsNotDescriptionMatch then
		Element1 = ReactModule.createElement(ViewModule, {
			LayoutOrder = 2,
			tag = UseBaseMenuItemVariantsModuleResult.textStack.tag
		}, {
			TitleRow = ReactModule.createElement(ViewModule, {
				LayoutOrder = 1,
				tag = "auto-xy",
				layout = {
					FillDirection = Enum.FillDirection.Horizontal,
					VerticalAlignment = Enum.VerticalAlignment.Center,
					Padding = UDim.new(0, Gap),
					SortOrder = Enum.SortOrder.LayoutOrder
				}
			}, {
				Title = Element1,
				Trailing = if HasChildren then nil else Trailing1
			}),
			Description = ReactModule.createElement(MenuItemDescription, {
				LayoutOrder = 2,
				text = WithDefaultsModuleResult.description,
				tag = UseBaseMenuItemVariantsModuleResult.description.tag,
				testId = `{WithDefaultsModuleResult.testId}--description`
			})
		})
		
		if not HasChildren then
			Trailing1 = nil
		end
	end
	local Element11 = ReactModule.createElement(ViewModule, WithCommonPropsModule(WithDefaultsModuleResult, {
		GroupTransparency = if WithDefaultsModuleResult.isDisabled then ConstantsModule.DISABLED_TRANSPARENCY else nil,
		isDisabled = WithDefaultsModuleResult.isDisabled,
		onActivated = UseResult2,
		selection = { Selectable = not WithDefaultsModuleResult.isDisabled },
		cursor = UseMemoResult2,
		tag = if FlagsModule.FoundationBaseMenuItemDescription and IsNotDescriptionMatch then UseBaseMenuItemVariantsModuleResult.descriptionContainer.tag else UseBaseMenuItemVariantsModuleResult.container.tag,
		sizeConstraint = if FlagsModule.FoundationBaseMenuItemDescription and IsNotDescriptionMatch then {
			MinSize = Vector2.new(0, UseBaseMenuItemVariantsModuleResult.descriptionContainer.minHeight)
		} else nil,
		padding = ContainerPadding,
		layout = Layout,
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
				VerticalAlignment = if FlagsModule.FoundationBaseMenuItemDescription and IsNotDescriptionMatch then Enum.VerticalAlignment.Top else Enum.VerticalAlignment.Center,
				Padding = UDim.new(0, Gap),
				SortOrder = Enum.SortOrder.LayoutOrder
			}
		}, {
			Leading = Element2,
			Title = Element1,
			Trailing = Trailing1
		})
	})
	local UseMemoResult = ReactModule.useMemo(function()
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
		local Size1: number = UseBaseMenuItemVariantsModuleResult.groupPadding.size
		local Element5 = if FlagsModule.FoundationBaseMenuTrailingColumn then ReactModule.createElement(SubmenuContextProvider, { baseContextValue = UseMemoResult }, WithDefaultsModuleResult.children) else ReactModule.createElement(BaseMenuContextModule.Provider, { value = UseMemoResult }, WithDefaultsModuleResult.children)
		
		return ReactModule.createElement(ReactModule.Fragment, nil, {
			Item = Element11,
			Submenu = ReactModule.createElement(PopoverModule.Root, {
				isOpen = IsHoverOpenPathEntryMatch,
				testId = `{WithDefaultsModuleResult.testId}--submenu`
			}, {
				Anchor = ReactModule.createElement(PopoverModule.Anchor, { anchorRef = UseRefResult }),
				Content = ReactModule.createElement(PopoverModule.Content, {
					hasArrow = false,
					side = {
						position = PopoverSideModule.Right,
						offset = Size1 / 2 + UseTokensModuleResult.Stroke.Standard
					},
					align = { position = PopoverAlignModule.Start, offset = -Size1 },
					onPressedOutside = UseResult3,
					backgroundStyle = UseTokensModuleResult.Color.Surface.Surface_200,
					radius = RadiusModule.Medium
				}, if HasMaxHeight then ReactModule.createElement(BaseMenuScrollContainerModule, {
					maxHeight = UseBindableModuleResult,
					scrollViewProps = {
						tag = UseBaseMenuItemVariantsModuleResult.submenuContent.tag
					}
				}, Element5) else ReactModule.createElement(ViewModule, {
					tag = UseBaseMenuItemVariantsModuleResult.submenuContent.tag
				}, Element5))
			})
		})
	else
		return Element11
	end
end))