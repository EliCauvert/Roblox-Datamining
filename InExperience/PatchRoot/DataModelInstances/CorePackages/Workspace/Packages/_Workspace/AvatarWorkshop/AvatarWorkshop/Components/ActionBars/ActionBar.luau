local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local UseTokensFunction = FoundationModule.Hooks.useTokens
local _ = FoundationModule.Enums.ButtonVariant
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local FFlagAXAvatarWorkshopPinningModule = require(AvatarWorkshop.Flags.FFlagAXAvatarWorkshopPinning)
local FFlagAvatarWorkshopGamepadSupportModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopGamepadSupport)
local BindActionShortcutModule = require(AvatarWorkshop.Utils.bindActionShortcut)
local WorkshopDialogRegistryModule = require(AvatarWorkshop.Utils.workshopDialogRegistry)
local GetBuilderIconForKeycodeFunction = FoundationModule.Utility.getBuilderIconForKeycode

local function canHandleShortcut(Current)
	-- upvalues: WorkshopDialogRegistryModule (copy)
	if WorkshopDialogRegistryModule.top() ~= nil then
		return false
	end
	local Selection = WorkshopDialogRegistryModule.getSelection()
	
	if Selection == nil then
		return not game:GetService("GuiService").MenuIsOpen
	elseif Current == nil then
		return true
	else
		local LayerCollector = Current:FindFirstAncestorWhichIsA("LayerCollector")
		
		return LayerCollector ~= nil and Selection:IsDescendantOf(LayerCollector)
	end
end

local function useActionShortcuts(Current, UseRefResult)
	-- upvalues: ReactModule (copy), BindActionShortcutModule (copy), canHandleShortcut (copy)
	local UseRefResult1 = ReactModule.useRef(Current)
	UseRefResult1.current = Current
	local List = {}
	
	for _, value in Current do
		table.insert(List, `{value.key}:{if value.keyCode then value.keyCode.Name else ""}`)
	end
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult1 (copy), BindActionShortcutModule (upval), canHandleShortcut (upval), UseRefResult (copy)
		local List = {}
		
		for _, value in UseRefResult1.current do
			local KeyCode = value.keyCode
			
			if KeyCode ~= nil then
				local Key = value.key
				table.insert(List, BindActionShortcutModule(`AvatarWorkshop{Key}`, KeyCode, function()
					-- upvalues: UseRefResult1 (upval), Key (copy)
					for _, value in UseRefResult1.current do
						if value.key == Key then
							value.onActivated()
							break
						end
					end
				end, function()
					-- upvalues: canHandleShortcut (upval), UseRefResult (upval)
					return (canHandleShortcut(UseRefResult.current))
				end))
			end
		end
		return function()
			-- upvalues: List (copy)
			for _, value in List do
				value()
			end
		end
	end, { (table.concat(List, ",")) })
end

return function(p1)
	-- upvalues: UseTokensFunction (copy), FFlagAvatarWorkshopGamepadSupportModule (copy), ReactModule (copy), FocusNavigationUtilsModule (copy), useActionShortcuts (copy), FoundationModule (copy), GetBuilderIconForKeycodeFunction (copy), FFlagAXAvatarWorkshopPinningModule (copy)
	local UseTokensResult = UseTokensFunction()
	local UseRefResult = if FFlagAvatarWorkshopGamepadSupportModule then ReactModule.useRef(nil) else nil
	local UseLastInputResult = if FFlagAvatarWorkshopGamepadSupportModule then FocusNavigationUtilsModule.useLastInputMethod() else nil
	local IsGamepad: boolean = (if FFlagAvatarWorkshopGamepadSupportModule then FocusNavigationUtilsModule.useLastInputMode() else nil) == "Focus" and UseLastInputResult == "Gamepad"
	
	if FFlagAvatarWorkshopGamepadSupportModule then
		useActionShortcuts(p1.actions, UseRefResult)
	end
	local CountActions = #p1.actions
	local SmallRatio = if CountActions > 0 then UseTokensResult.Gap.Small * (CountActions - 1) / CountActions else 0
	local Elements = {}
	
	for LayoutOrder, action in p1.actions do
		Elements[action.key] = ReactModule.createElement(FoundationModule.View, {
			tag = "row auto-y",
			Size = UDim2.new(1 / CountActions, -SmallRatio, 0, 0),
			LayoutOrder = LayoutOrder
		}, {
			Button = ReactModule.createElement(FoundationModule.Button, {
				text = action.text,
				onActivated = action.onActivated,
				variant = action.variant,
				size = FoundationModule.Enums.ButtonSize.Medium,
				fillBehavior = FoundationModule.Enums.FillBehavior.Fill,
				testId = action.testId,
				icon = if IsGamepad and action.keyCode then GetBuilderIconForKeycodeFunction(action.keyCode) else nil
			})
		})
	end
	return if FFlagAXAvatarWorkshopPinningModule and p1.trailing ~= nil then ReactModule.createElement(FoundationModule.View, {
		tag = "row gap-small size-full-0 auto-y",
		ref = if FFlagAvatarWorkshopGamepadSupportModule then UseRefResult else nil
	}, {
		Actions = ReactModule.createElement(FoundationModule.View, { tag = "row fill gap-small auto-y", LayoutOrder = 1 }, Elements),
		Trailing = ReactModule.createElement(FoundationModule.View, { tag = "auto-xy", LayoutOrder = 2 }, p1.trailing)
	}) else ReactModule.createElement(FoundationModule.View, {
		tag = "row gap-small size-full-0 auto-y",
		ref = if FFlagAvatarWorkshopGamepadSupportModule then UseRefResult else nil
	}, Elements)
end