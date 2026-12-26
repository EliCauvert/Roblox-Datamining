-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 8.5ms ]]

local AvatarExperienceUIKit = script:FindFirstAncestor("AvatarExperienceUIKit")
local Parent = AvatarExperienceUIKit.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local Badge = FoundationModule.Badge
local Coachmark = FoundationModule.Coachmark
local IconButton = FoundationModule.IconButton
local View = FoundationModule.View
local BadgeVariant = FoundationModule.Enums.BadgeVariant
local InputSize = FoundationModule.Enums.InputSize
local IconVariant = FoundationModule.Enums.IconVariant
local PopoverSide = FoundationModule.Enums.PopoverSide
local PopoverAlign = FoundationModule.Enums.PopoverAlign
local AvatarExperienceFlagsModule = require(Parent.AvatarExperienceFlags)
local FFlagAXCategoryMenuVisualFixes = AvatarExperienceFlagsModule.FFlagAXCategoryMenuVisualFixes
local FFlagAXMigrateAllTabToSduiDev = AvatarExperienceFlagsModule.FFlagAXMigrateAllTabToSduiDev
local AXCategoryMenuBadgePositionTokens2 = game:DefineFastFlag("AXCategoryMenuBadgePositionTokens2", false)
local TabGroupModule = require(AvatarExperienceUIKit.TabGroup.TabGroup)
local CategoryMenuButtonsLocationEnumModule = require(script.Parent.CategoryMenuButtonsLocationEnum)
local Layout = {
	FillDirection = Enum.FillDirection.Horizontal,
	HorizontalAlignment = Enum.HorizontalAlignment.Left,
	VerticalAlignment = Enum.VerticalAlignment.Center,
	SortOrder = Enum.SortOrder.LayoutOrder,
	HorizontalFlex = Enum.UIFlexAlignment.Fill
}
local Layout1 = {
	FillDirection = Enum.FillDirection.Vertical,
	HorizontalAlignment = Enum.HorizontalAlignment.Left,
	VerticalAlignment = Enum.VerticalAlignment.Center,
	SortOrder = Enum.SortOrder.LayoutOrder
}
local FlexItem = { FlexMode = Enum.UIFlexMode.Fill }

local function CategoryMenuButtonGroup(Frame: Frame)
	-- upvalues: AXCategoryMenuBadgePositionTokens2 (copy), FoundationModule (copy), ReactModule (copy), FFlagAXMigrateAllTabToSduiDev (copy), IconVariant (copy), View (copy), IconButton (copy), InputSize (copy), Badge (copy), BadgeVariant (copy)
	local UseTokensResult = if AXCategoryMenuBadgePositionTokens2 then FoundationModule.Hooks.useTokens() else nil
	local BackgroundColor3 = Frame.BackgroundColor3
	local BackgroundTransparency = Frame.BackgroundTransparency
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: ReactModule (upval), Frame (copy), AXCategoryMenuBadgePositionTokens2 (upval), FFlagAXMigrateAllTabToSduiDev (upval), IconVariant (upval), View (upval), IconButton (upval), InputSize (upval), BackgroundColor3 (copy), BackgroundTransparency (copy), Badge (upval), BadgeVariant (upval), UseTokensResult (copy)
		local Elements = {
			FlexItem = ReactModule.createElement("UIFlexItem", { FlexMode = Enum.UIFlexMode.None }),
			Layout = ReactModule.createElement("UIListLayout", {
				FillDirection = Enum.FillDirection.Horizontal,
				HorizontalAlignment = Enum.HorizontalAlignment.Left,
				VerticalAlignment = Enum.VerticalAlignment.Center,
				SortOrder = Enum.SortOrder.LayoutOrder
			})
		}
		
		if Frame.buttons then
			for LayoutOrder, Button in Frame.buttons do
				local ButtonName: string = `Button-{Button.id}`
				
				if AXCategoryMenuBadgePositionTokens2 then
					local BadgeCount: number = Button.badgeCount
					local IsBadgeCountAbove: boolean = typeof(BadgeCount) == "number" and BadgeCount > 0
					local Regular = if FFlagAXMigrateAllTabToSduiDev then IconVariant.Regular else IconVariant.Filled
					Elements[ButtonName] = ReactModule.createElement(View, {
						LayoutOrder = LayoutOrder,
						AutomaticSize = Enum.AutomaticSize.XY
					}, {
						IconButton = ReactModule.createElement(IconButton, {
							onActivated = Button.onActivated,
							icon = {
								name = Button.icon,
								variant = Button.iconVariant or Regular
							},
							size = InputSize.Medium,
							isDisabled = Button.isDisabled,
							BackgroundColor3 = BackgroundColor3,
							BackgroundTransparency = if BackgroundTransparency == nil then 1 else BackgroundTransparency
						}),
						CountBadge = if IsBadgeCountAbove then ReactModule.createElement(Badge, {
							ZIndex = 2,
							text = if BadgeCount > 99 then "99+" else tostring(BadgeCount),
							variant = BadgeVariant.Contrast,
							AnchorPoint = Vector2.new(1, 0),
							Position = if UseTokensResult then UDim2.new(1, UseTokensResult.Gap.XXSmall, 0, -UseTokensResult.Gap.XXSmall) else UDim2.new(1, 0, 0, -4)
						}) else nil
					})
				else
					Elements[ButtonName] = ReactModule.createElement(IconButton, {
						onActivated = Button.onActivated,
						LayoutOrder = LayoutOrder,
						icon = { name = Button.icon, variant = IconVariant.Filled },
						size = InputSize.Small,
						isDisabled = Button.isDisabled,
						BackgroundColor3 = BackgroundColor3,
						BackgroundTransparency = if BackgroundTransparency == nil then 1 else BackgroundTransparency
					})
				end
			end
		end
		return Elements
	end, {
		Frame.buttons,
		BackgroundColor3,
		BackgroundTransparency,
		UseTokensResult
	})
	local UseMemoResult1 = nil
	
	if AXCategoryMenuBadgePositionTokens2 then
		local PaddingRight = Frame.paddingRight
		UseMemoResult1 = ReactModule.useMemo(function()
			-- upvalues: PaddingRight (copy)
			return if PaddingRight then { right = PaddingRight } else nil
		end, { PaddingRight })
	end
	return ReactModule.createElement(View, {
		AutomaticSize = Enum.AutomaticSize.XY,
		LayoutOrder = Frame.LayoutOrder,
		padding = UseMemoResult1
	}, UseMemoResult)
end

return ReactModule.forwardRef(function(Frame, Ref)
	-- upvalues: ReactModule (copy), FoundationModule (copy), FFlagAXCategoryMenuVisualFixes (copy), CategoryMenuButtonsLocationEnumModule (copy), AXCategoryMenuBadgePositionTokens2 (copy), View (copy), Layout1 (copy), Layout (copy), CategoryMenuButtonGroup (copy), FlexItem (copy), TabGroupModule (copy), Coachmark (copy), PopoverSide (copy), PopoverAlign (copy)
	local UseRefResult = ReactModule.useRef(nil)
	local UseTokensResult = FoundationModule.Hooks.useTokens()
	local ControllerRef = nil
	
	if FFlagAXCategoryMenuVisualFixes then
		local UseRefResult1 = ReactModule.useRef(nil)
		ControllerRef = UseRefResult1
		local UseRefResult2 = ReactModule.useRef(false)
		ReactModule.useEffect(function()
			-- upvalues: UseRefResult2 (copy), UseRefResult1 (copy)
			if not UseRefResult2.current then
				UseRefResult2.current = true
				
				return
			end
			local Current = UseRefResult1.current
			
			if Current then
				Current.setOffset(0)
			end
		end, { Frame.activeCategoryId })
	end
	local ActiveTooltipIdx = Frame.activeTooltipIdx
	local Tooltips = Frame.tooltips
	local Tooltip = if ActiveTooltipIdx and Tooltips then Tooltips[ActiveTooltipIdx] else nil
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Tooltip (copy), Frame (copy), UseRefResult (copy)
		local List = {}
		
		if not Tooltip then
			return Frame.categories
		end
		for _, Category in Frame.categories do
			if Category.id == Tooltip.anchorId then
				local Copy = table.clone(Category)
				Copy.ref = UseRefResult
				table.insert(List, Copy)
			else
				table.insert(List, Category)
			end
		end
		return List
	end, { Frame.categories, Tooltip })
	local CategoryBackgroundStyle = if Frame.categoryBackgroundStyle then Frame.categoryBackgroundStyle else UseTokensResult.Color.Common.NavigationBar
	local SubcategoryBackgroundStyle = if Frame.subcategoryBackgroundStyle then Frame.subcategoryBackgroundStyle else UseTokensResult.Color.Common.NavigationBar
	local ButtonsLocation = if Frame.buttonsLocation then Frame.buttonsLocation else CategoryMenuButtonsLocationEnumModule.SubcategoriesStart
	local Enabled: boolean = if Frame.buttons then #Frame.buttons > 0 else false
	local _UDim = if AXCategoryMenuBadgePositionTokens2 then UDim.new(0, UseTokensResult.Padding.Medium) else nil
	local Subcategories = Frame.subcategories
	local Enabled1: boolean = if Subcategories then #Subcategories > 0 else false
	
	return ReactModule.createElement(View, {
		ref = Ref,
		Position = Frame.Position,
		LayoutOrder = Frame.LayoutOrder,
		ZIndex = Frame.ZIndex,
		Size = UDim2.fromScale(1, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		layout = Layout1
	}, {
		CategoryRow = ReactModule.createElement(View, {
			LayoutOrder = 1,
			Size = UDim2.fromScale(1, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			layout = Layout
		}, {
			ButtonsStart = if Enabled and ButtonsLocation == CategoryMenuButtonsLocationEnumModule.CategoriesStart then ReactModule.createElement(CategoryMenuButtonGroup, {
				LayoutOrder = 1,
				buttons = Frame.buttons,
				BackgroundColor3 = CategoryBackgroundStyle.Color3,
				BackgroundTransparency = CategoryBackgroundStyle.Transparency
			}) else nil,
			Categories = ReactModule.createElement(View, {
				LayoutOrder = 2,
				Size = UDim2.new(0, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				flexItem = FlexItem
			}, {
				TabGroup = ReactModule.createElement(TabGroupModule, {
					items = UseMemoResult,
					activeTabId = Frame.activeCategoryId,
					onTabActivated = Frame.onCategoryActivated,
					tabFontStyle = Frame.categoryFontStyle,
					tabPadding = Frame.categoryPadding,
					tabTextStyle = Frame.categoryTextStyle,
					tabActiveTextStyle = Frame.categoryActiveTextStyle,
					BackgroundColor3 = CategoryBackgroundStyle.Color3,
					BackgroundTransparency = CategoryBackgroundStyle.Transparency
				})
			}),
			ButtonsEnd = if Enabled and ButtonsLocation == CategoryMenuButtonsLocationEnumModule.CategoriesEnd then ReactModule.createElement(CategoryMenuButtonGroup, {
				LayoutOrder = 3,
				buttons = Frame.buttons,
				BackgroundColor3 = CategoryBackgroundStyle.Color3,
				BackgroundTransparency = CategoryBackgroundStyle.Transparency,
				paddingRight = _UDim
			}) else nil
		}),
		SubcategoryRow = if Enabled1 or Enabled then ReactModule.createElement(View, {
			LayoutOrder = 2,
			Size = UDim2.fromScale(1, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			layout = Layout
		}, {
			ButtonsStart = if Enabled and ButtonsLocation == CategoryMenuButtonsLocationEnumModule.SubcategoriesStart then ReactModule.createElement(CategoryMenuButtonGroup, {
				LayoutOrder = 1,
				buttons = Frame.buttons,
				BackgroundColor3 = SubcategoryBackgroundStyle.Color3,
				BackgroundTransparency = SubcategoryBackgroundStyle.Transparency
			}) else nil,
			Subcategories = if Enabled1 then ReactModule.createElement(View, {
				LayoutOrder = 2,
				Size = UDim2.new(0, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				flexItem = FlexItem
			}, {
				TabGroup = ReactModule.createElement(TabGroupModule, {
					items = Subcategories or {},
					activeTabId = Frame.activeSubcategoryId,
					onTabActivated = Frame.onSubcategoryActivated,
					tabFontStyle = Frame.subcategoryFontStyle,
					tabPadding = Frame.subcategoryPadding,
					tabTextStyle = Frame.subcategoryTextStyle,
					tabActiveTextStyle = Frame.subcategoryActiveTextStyle,
					BackgroundColor3 = SubcategoryBackgroundStyle.Color3,
					BackgroundTransparency = SubcategoryBackgroundStyle.Transparency,
					controllerRef = ControllerRef
				})
			}) else nil,
			ButtonsEnd = if Enabled and ButtonsLocation == CategoryMenuButtonsLocationEnumModule.SubcategoriesEnd then ReactModule.createElement(CategoryMenuButtonGroup, {
				LayoutOrder = 3,
				buttons = Frame.buttons,
				BackgroundColor3 = SubcategoryBackgroundStyle.Color3,
				BackgroundTransparency = SubcategoryBackgroundStyle.Transparency,
				paddingRight = _UDim
			}) else nil
		}) else nil,
		ToolTip = if Tooltip then ReactModule.createElement(Coachmark, {
			LayoutOrder = 3,
			title = Tooltip.title,
			text = Tooltip.text,
			isOpen = Tooltip.isOpen,
			side = Tooltip.side or PopoverSide.Bottom,
			align = Tooltip.align or PopoverAlign.Center,
			anchorRef = UseRefResult,
			onClose = Tooltip.onClose,
			actions = Tooltip.actions
		}) else nil
	})
end)