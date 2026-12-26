-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.8ms ]]

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local ReactModule = require(Parent.React)
local AppBloxModule = require(Parent.AppBlox)
local OverflowMenu = AppBloxModule.OverflowMenu
local GetOverflowMenuSignalStoreFunction = AppBloxModule.getOverflowMenuSignalStore
local UseBackButtonBindingFunction = require(Parent.SduiSharedUtilities).useBackButtonBinding
local UseUidRefStringFunction = require(Parent.SduiCoreSystem).useUidRefString
local _ = require(Parent.SduiCompat)
local FoundationModule = require(Parent.Foundation)
local FFlagLuaAppSduiGameTileFeedback = require(Parent.SharedFlags).FFlagLuaAppSduiGameTileFeedback
local FFlagSduiOverflowMenuHideWhenEmpty = require(Parent.SharedFlags).FFlagSduiOverflowMenuHideWhenEmpty

local function addMenuItemTelemetry(List)
	local List1 = {}
	
	for _, Value in List do
		if typeof(Value.id) == "string" and Value.id ~= "" then
			table.insert(List1, Value.id)
		end
	end
	local Joined = table.concat(List1, ",")
	local List2 = {}
	
	for _, Value in List do
		if Value.onActivated and typeof(Value.id) == "string" and Value.id ~= "" then
			local Copy = table.clone(Value)
			
			function Copy:onActivated(_, _)
				-- upvalues: Value (copy), Joined (copy)
				Value.onActivated(nil, nil, { menuItemId = Value.id, availableMenuItemIds = Joined })
			end
			
			table.insert(List2, Copy)
		else
			table.insert(List2, Value)
		end
	end
	return List2
end

return ReactModule.memo(function(p1)
	-- upvalues: UseUidRefStringFunction (copy), FFlagLuaAppSduiGameTileFeedback (copy), ReactModule (copy), addMenuItemTelemetry (copy), GetOverflowMenuSignalStoreFunction (copy), UseBackButtonBindingFunction (copy), FFlagSduiOverflowMenuHideWhenEmpty (copy), FoundationModule (copy), OverflowMenu (copy)
	local UseUidRefStringResult = UseUidRefStringFunction()
	local MenuKey = if FFlagLuaAppSduiGameTileFeedback and p1.menuKey then p1.menuKey else `sdui-overflow-menu-{UseUidRefStringResult.current}`
	local AnchorPoint = p1.anchorPoint or Vector2.new(0, 0)
	local Position = p1.position or UDim2.new(0, 0, 0, 0)
	local NoHasOverflowButton = nil
	local NoShouldShowAnchor = nil
	
	if FFlagLuaAppSduiGameTileFeedback then
		NoHasOverflowButton = p1.hasOverflowButton == nil or p1.hasOverflowButton
		NoShouldShowAnchor = p1.shouldShowAnchor == nil or p1.shouldShowAnchor
	end
	local UseMemoResult = if FFlagLuaAppSduiGameTileFeedback then ReactModule.useMemo(function()
		-- upvalues: p1 (copy), addMenuItemTelemetry (upval)
		return if p1.includeMenuItemTelemetry then addMenuItemTelemetry(p1.items) else p1.items
	end, { p1.items, p1.includeMenuItemTelemetry }) else nil
	local UseBackButtonBindingResult = UseBackButtonBindingFunction((ReactModule.useCallback(function()
		-- upvalues: GetOverflowMenuSignalStoreFunction (upval), MenuKey (copy)
		GetOverflowMenuSignalStoreFunction().closeMenu(MenuKey)
	end, { MenuKey })))
	local UseMemoResult1 = if FFlagLuaAppSduiGameTileFeedback then UseMemoResult else p1.items
	local Count = 0
	
	for _ in UseMemoResult1 do
		Count += 1
	end
	if Count ~= #UseMemoResult1 then
		local List = {}
		
		for _, Value in UseMemoResult1 do
			table.insert(List, Value)
		end
		UseMemoResult1 = List
	end
	if FFlagSduiOverflowMenuHideWhenEmpty and #UseMemoResult1 == 0 then
		return nil
	end
	local HasLayoutOrder = p1.layoutOrder ~= nil
	local Data = {
		anchorPoint = if HasLayoutOrder then nil else AnchorPoint,
		anchorPosition = if HasLayoutOrder then nil else Position,
		menuItems = UseMemoResult1,
		menuKey = MenuKey,
		buttonVariant = p1.buttonVariant,
		buttonIconSize = p1.buttonSize,
		buttonIcon = p1.buttonIcon,
		buttonIconBackgroundStyle = p1.buttonIconBackgroundStyle,
		menuItemSize = p1.menuItemSize,
		popoverAlign = p1.popoverAlign,
		popoverSide = p1.popoverSide,
		menuWidth = p1.menuWidth,
		hasOverflowButton = not FFlagLuaAppSduiGameTileFeedback or NoHasOverflowButton,
		shouldShowAnchor = not FFlagLuaAppSduiGameTileFeedback or NoShouldShowAnchor,
		buttonIsCircular = p1.buttonIsCircular,
		buttonTag = p1.buttonTag,
		setFocusRef = if FFlagLuaAppSduiGameTileFeedback and p1.setFocusRef then p1.setFocusRef else UseBackButtonBindingResult,
		onMenuOpenChanged = if FFlagLuaAppSduiGameTileFeedback then p1.onMenuOpenChanged else nil,
		zIndex = if FFlagLuaAppSduiGameTileFeedback then p1.zIndex else nil
	}
	
	if HasLayoutOrder then
		return ReactModule.createElement(FoundationModule.View, { tag = "auto-xy", LayoutOrder = p1.layoutOrder }, {
			OverflowMenu = ReactModule.createElement(OverflowMenu, Data)
		})
	else
		return ReactModule.createElement(OverflowMenu, Data)
	end
end)