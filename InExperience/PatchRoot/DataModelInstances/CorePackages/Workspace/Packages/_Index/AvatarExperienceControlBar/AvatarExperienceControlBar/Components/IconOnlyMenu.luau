-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.7ms ]]

local AvatarExperienceControlBar = script:FindFirstAncestor("AvatarExperienceControlBar")
local Parent = AvatarExperienceControlBar.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local UseSemanticTokensModule = require(AvatarExperienceControlBar.Hooks.useSemanticTokens)
local _ = require(AvatarExperienceControlBar.ControlBarTypes)
local IconItemModule = require(AvatarExperienceControlBar.Components.Items.IconItem)
local ImageItemModule = require(AvatarExperienceControlBar.Components.Items.ImageItem)
local ImageItemWithTooltipModule = require(AvatarExperienceControlBar.Components.Items.ImageItemWithTooltip)
local ColorItemModule = require(AvatarExperienceControlBar.Components.Items.ColorItem)
local FFlagAXAddToolTipToIconItemMenu = require(Parent.AvatarExperienceFlags).FFlagAXAddToolTipToIconItemMenu
local FFlagAXMigrateBuilderIcons = require(Parent.AvatarExperienceFlags).FFlagAXMigrateBuilderIcons
local FFlagAXResetAvatarButton = require(Parent.AvatarExperienceFlags).FFlagAXResetAvatarButton
local FFlagMeProfileEntryTooltipEnabled = require(Parent.AvatarExperienceFlags).FFlagMeProfileEntryTooltipEnabled

return ReactModule.memo(ReactModule.forwardRef(function(Frame, Ref)
	-- upvalues: UseSemanticTokensModule (copy), ReactModule (copy), FFlagAXResetAvatarButton (copy), FFlagMeProfileEntryTooltipEnabled (copy), ImageItemWithTooltipModule (copy), ImageItemModule (copy), IconItemModule (copy), FFlagAXMigrateBuilderIcons (copy), FFlagAXAddToolTipToIconItemMenu (copy), ColorItemModule (copy), FoundationModule (copy)
	local UseSemanticTokensModuleResult = UseSemanticTokensModule()
	local UseResult = ReactModule.useCallback(function(p1)
		-- upvalues: FFlagAXResetAvatarButton (upval), ReactModule (upval), FFlagMeProfileEntryTooltipEnabled (upval), ImageItemWithTooltipModule (upval), ImageItemModule (upval), IconItemModule (upval), FFlagAXMigrateBuilderIcons (upval), FFlagAXAddToolTipToIconItemMenu (upval), Frame (copy), ColorItemModule (upval), FoundationModule (upval)
		local Item = p1.item
		local IsActive = p1.isActive
		local OnItemActivatedFunction = p1.onItemActivated
		local OnActivated = if FFlagAXResetAvatarButton and Item.type == "divider" then nil else function()
			-- upvalues: OnItemActivatedFunction (copy), Item (copy)
			if OnItemActivatedFunction then
				OnItemActivatedFunction(Item.id)
			end
			if Item.onActivated then
				Item.onActivated()
			end
		end
		
		if Item.type == "image" then
			return ReactModule.createElement(if FFlagMeProfileEntryTooltipEnabled and Item.toolTipConfig then ImageItemWithTooltipModule else ImageItemModule, {
				thumbnailUrl = Item.thumbnailUrl,
				isActive = IsActive,
				onActivated = OnActivated,
				disabled = Item.disabled,
				ref = Item.ref,
				enableFocusAnimation = Item.enableFocusAnimation,
				Visible = Item.visible,
				LayoutOrder = p1.index,
				hideIndicator = Item.hideIndicator,
				toolTipConfig = if FFlagMeProfileEntryTooltipEnabled then Item.toolTipConfig else nil
			})
		elseif Item.type == "icon" then
			return ReactModule.createElement(IconItemModule, {
				icon = Item.icon,
				activeIcon = Item.activeIcon,
				iconSize = Item.iconSize,
				iconVariant = if FFlagAXMigrateBuilderIcons then Item.iconVariant else nil,
				activeIconVariant = if FFlagAXMigrateBuilderIcons then Item.activeIconVariant else nil,
				isActive = IsActive,
				animate = not Item.disableAnimation,
				onActivated = OnActivated,
				disabled = Item.disabled,
				toolTipConfig = if FFlagAXAddToolTipToIconItemMenu and Frame.activeItemId ~= "" and Item.toolTipConfig then nil else Item.toolTipConfig,
				ref = Item.ref,
				Visible = Item.visible,
				LayoutOrder = p1.index
			})
		elseif Item.type == "color" then
			return ReactModule.createElement(ColorItemModule, {
				colors = Item.colors,
				colorSize = Item.colorSize,
				isActive = Item.isActive,
				size = Item.size,
				onActivated = OnActivated,
				disabled = Item.disabled,
				ref = Item.ref,
				Visible = Item.visible,
				LayoutOrder = p1.index,
				Selectable = Item.Selectable
			})
		elseif FFlagAXResetAvatarButton and Item.type == "divider" then
			return ReactModule.createElement(FoundationModule.Divider, {
				variant = Item.variant,
				ref = Item.ref,
				Visible = Item.visible,
				LayoutOrder = p1.index
			})
		else
			return nil
		end
	end, {
		if FFlagAXAddToolTipToIconItemMenu then Frame.activeItemId else nil
	})
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: ReactModule (upval), Frame (copy), UseSemanticTokensModuleResult (copy), UseResult (copy)
		local Data = {
			IconOnlyMenuListLayout = ReactModule.createElement("UIListLayout", {
				FillDirection = if Frame.direction == "horizontal" then Enum.FillDirection.Horizontal else Enum.FillDirection.Vertical,
				SortOrder = Enum.SortOrder.LayoutOrder,
				Padding = UDim.new(0, UseSemanticTokensModuleResult.iconOnlyMenuItemGap)
			})
		}
		
		for Index, Item in Frame.items do
			Data[`MenuItem-{Item.id}`] = UseResult({
				item = Item,
				isActive = if Item.type == "divider" then nil elseif Item.isActive == nil then Item.id == Frame.activeItemId else Item.isActive,
				onItemActivated = Frame.onItemActivated,
				index = Index
			})
		end
		return Data
	end, {
		Frame.items,
		Frame.activeItemId,
		Frame.onItemActivated,
		Frame.direction,
		UseResult
	})
	
	return ReactModule.createElement(FoundationModule.View, {
		tag = "auto-xy radius-circle padding-xsmall",
		backgroundStyle = UseSemanticTokensModuleResult.menuBackgroundStyle,
		ref = Ref,
		Visible = #Frame.items > 0,
		LayoutOrder = Frame.LayoutOrder,
		onAbsoluteSizeChanged = Frame.onAbsoluteSizeChanged,
		Position = Frame.Position
	}, UseMemoResult)
end))