-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.6ms ]]

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
local CorePackages = game:GetService("CorePackages")
local FoundationModule = require(CorePackages.Packages.Foundation)
local ReactModule = require(CorePackages.Packages.React)
local UseLocalizationFunction = require(CorePackages.Workspace.Packages.Localization).Hooks.useLocalization
local DropdownReportMenuItemModule = require(AbuseReportMenu.Components.MenuItems.DropdownReportMenuItem)
local ButtonReportMenuItemModule = require(AbuseReportMenu.Components.MenuItems.ButtonReportMenuItem)
local FreeCommentsMenuItemModule = require(AbuseReportMenu.Components.MenuItems.FreeCommentsMenuItem)
local ModalBasedSelectorMenuItemModule = require(AbuseReportMenu.Components.MenuItems.ModalBasedSelectorMenuItem)
local _ = require(AbuseReportMenu.Components.Types)
local ConstantsModule = require(AbuseReportMenu.Components.Constants)
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local FFlagHideShortcutsOnReportDropdownModule = require(AbuseReportMenu.Flags.FFlagHideShortcutsOnReportDropdown)
local FFlagReportFocusNavIEMButtonsModule = require(AbuseReportMenu.Flags.FFlagReportFocusNavIEMButtons)

return function(p1, p2, p3, List1, IsSmallPortraitViewport)
	-- upvalues: UseLocalizationFunction (copy), ConstantsModule (copy), FFlagHideShortcutsOnReportDropdownModule (copy), ReactModule (copy), FFlagReportFocusNavIEMButtonsModule (copy), FreeCommentsMenuItemModule (copy), ButtonReportMenuItemModule (copy), FoundationModule (copy), ButtonVariant (copy), DropdownReportMenuItemModule (copy), ModalBasedSelectorMenuItemModule (copy)
	local Elements = {}
	local UseLocalizationResult = UseLocalizationFunction(ConstantsModule.localizationKeys)
	local UseResult = if FFlagHideShortcutsOnReportDropdownModule then ReactModule.useCallback(function(p4)
		-- upvalues: p3 (copy)
		if p3.onDropdownMenuOpenChange then
			p3.onDropdownMenuOpenChange(p4)
		end
	end, { p3.onDropdownMenuOpenChange }) else nil
	local UseRefResult = if FFlagReportFocusNavIEMButtonsModule then ReactModule.useRef(nil) else nil
	
	if FFlagReportFocusNavIEMButtonsModule then
		ReactModule.useEffect(function()
			-- upvalues: p3 (copy), UseRefResult (copy)
			if p3.setLastSelectableObjects and UseRefResult.current then
				p3.setLastSelectableObjects({ UseRefResult.current })
			end
		end, { UseRefResult, p3.setLastSelectableObjects })
	end
	local List = List1
	
	if FFlagReportFocusNavIEMButtonsModule then
		List = {}
		
		for _, Value in List1 do
			if Value.getIsVisible(p1) then
				table.insert(List, Value)
			end
		end
	end
	for LayoutOrder, Value in List do
		if FFlagReportFocusNavIEMButtonsModule or Value.getIsVisible(p1) then
			local ComponentType = Value.componentType
			local ComponentName = Value.componentName
			
			if ComponentType ~= "generic" then
				if ComponentType == "freeComments" then
					Elements[ComponentName] = ReactModule.createElement(FreeCommentsMenuItemModule, {
						layoutOrder = LayoutOrder,
						comment = p1.comment,
						placeholderText = UseLocalizationResult.ReportCommentPlaceholder,
						menuContainerWidth = p3.menuWidth,
						isSmallPortraitViewport = IsSmallPortraitViewport,
						onUpdate = function(p4)
							-- upvalues: Value (copy), p1 (copy), p2 (copy), p3 (copy)
							Value.onUpdate(p4, p1, p2, p3)
						end,
						ref = if FFlagReportFocusNavIEMButtonsModule and LayoutOrder == #List then UseRefResult else nil
					})
				elseif ComponentType == "button" then
					local IconSrc = Value.getIconSrc(p3)
					Elements[ComponentName] = ReactModule.createElement(ButtonReportMenuItemModule, {
						label = if Value.fieldLabel == "" then Value.fieldLabel else UseLocalizationResult[Value.fieldLabel],
						button = ReactModule.createElement(FoundationModule.Button, {
							variant = if Value.variant == "primary" then ButtonVariant.SubEmphasis else ButtonVariant.Subtle,
							text = UseLocalizationResult[Value.getButtonLabel(p3)],
							icon = if IconSrc == "" then nil else IconSrc,
							width = UDim.new(1, 0),
							isDisabled = Value.getIsDisabled ~= nil and Value.getIsDisabled(p1, p3),
							onActivated = function()
								-- upvalues: Value (copy), p1 (copy), p2 (copy), p3 (copy)
								Value.onClick(p1, p2, p3)
							end,
							ref = if FFlagReportFocusNavIEMButtonsModule and LayoutOrder == #List then UseRefResult else nil
						}),
						menuContainerWidth = p3.menuWidth,
						layoutOrder = LayoutOrder,
						isSmallPortraitViewport = IsSmallPortraitViewport
					})
				elseif ComponentType == "dropdown" then
					Elements[ComponentName] = ReactModule.createElement(DropdownReportMenuItemModule, {
						label = UseLocalizationResult[Value.fieldLabel],
						placeholderText = UseLocalizationResult.ChooseOne,
						layoutOrder = LayoutOrder,
						onSelect = function(p4)
							-- upvalues: Value (copy), p1 (copy), p2 (copy), p3 (copy)
							Value.onUpdateSelectedOption(p4, p1, p2, p3)
						end,
						onMenuOpenChange = UseResult,
						menuContainerWidth = p3.menuWidth,
						readonlyValue = UseLocalizationResult[Value.readonlyValue],
						selections = Value.getMenuItems(p1),
						isSmallPortraitViewport = IsSmallPortraitViewport,
						minHeight = if IsSmallPortraitViewport then 0 else ConstantsModule.MenuItemHeight,
						ref = if FFlagReportFocusNavIEMButtonsModule and LayoutOrder == #List then UseRefResult else nil
					})
				elseif ComponentType == "modalSelector" then
					Elements[ComponentName] = ReactModule.createElement(ModalBasedSelectorMenuItemModule, {
						label = UseLocalizationResult[Value.fieldLabel],
						layoutOrder = LayoutOrder,
						onSelect = function(Label, SubLabel, Identifier)
							-- upvalues: Value (copy), p1 (copy), p2 (copy), p3 (copy)
							Value.onUpdateSelectedOption({
								label = Label,
								subLabel = SubLabel,
								identifier = Identifier
							}, p1, p2, p3)
						end,
						onMenuOpenChange = UseResult,
						menuContainerWidth = p3.menuWidth,
						selectorHeight = ConstantsModule.MenuItemHeight,
						selectedValue = Value.getSelectedValue and (UseLocalizationResult[Value.getSelectedValue(p1)] or Value.getSelectedValue(p1)) or nil,
						selections = Value.getMenuItems(p1, UseLocalizationResult),
						viewportHeight = p3.viewportDimension.height,
						viewportWidth = p3.viewportDimension.width,
						isSmallPortraitViewport = IsSmallPortraitViewport,
						placeholderText = UseLocalizationResult.ChooseOne,
						ref = if FFlagReportFocusNavIEMButtonsModule and LayoutOrder == #List then UseRefResult else nil
					})
				end
			end
		end
	end
	return Elements
end