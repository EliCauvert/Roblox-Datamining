local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local Parent1 = Components.Parent
local GetInputStoreModule = require(Parent.Adaptivity.Input.getInputStore)
local GetFocusManagerFunction = require(Parent.AppFocus.createFocusManager).getFocusManager
local SelectionModule = require(Parent.AppFocus.Selection)
local InputHandlersModule = require(Parent.InputHandlers)
local TypedTutilsModule = require(Parent.TypedTutils.TypedTutils)
local EventMapResult = require(Parent.Adaptivity.Input.actionMap).eventMap({ "OpenQuickMenu" })

return function(p1, p2, Callback)
	-- upvalues: Parent1 (copy), TypedTutilsModule (copy), GetInputStoreModule (copy), GetFocusManagerFunction (copy), InputHandlersModule (copy), EventMapResult (copy), SelectionModule (copy)
	local function onMenuOpenChanged(p3)
		-- upvalues: p1 (copy), Parent1 (upval)
		local PeekInputsResult = p1.peekInputs()
		require(Parent1.GameTileOverflowMenuAnalytics).sendGameTileOverflowMenuAction({
			universeId = PeekInputsResult.universeId or "",
			sortId = PeekInputsResult.collectionId,
			contentType = PeekInputsResult.contentType,
			actionType = if p3 then "GameTileOverflowMenuClosed" else "GameTileOverflowMenuOpened"
		}, PeekInputsResult.appPage)
	end
	
	local OverflowMenu = p1.tethered("overflowMenu", { onOpenChanged = onMenuOpenChanged })
	local v1 = nil
	local Menu = {
		key = OverflowMenu.key,
		isOpen = OverflowMenu.isOpen,
		toggle = OverflowMenu.toggle,
		close = OverflowMenu.close,
		closeSilently = OverflowMenu.closeSilently,
		ref = function(p3)
			-- upvalues: v1 (ref), OverflowMenu (copy)
			v1 = p3
			OverflowMenu.ref(p3)
		end
	}
	
	local function openMenu()
		-- upvalues: OverflowMenu (copy), onMenuOpenChanged (copy)
		if OverflowMenu.isOpen(false) then
			onMenuOpenChanged(false)
			
			return
		else
			OverflowMenu.toggle()
		end
	end
	
	local v2 = nil
	
	local function _()
		-- upvalues: v2 (ref)
		local Callback: () -> () = v2
		v2 = nil
		
		if Callback then
			Callback()
		end
	end
	
	local function closeMenuIfSelectionLeft()
		-- upvalues: p2 (copy), OverflowMenu (copy), GetFocusManagerFunction (upval), v1 (ref), SelectionModule (upval)
		if p2.isSelected(false) or not OverflowMenu.isOpen(false) then return end
		local Selection = GetFocusManagerFunction().getSelection(false)
		local GuiObjectResult = p2.guiObject(false)
		local v3 = v1
		
		if GuiObjectResult ~= nil and Selection ~= nil and not SelectionModule.isInside(Selection, GuiObjectResult) and not SelectionModule.isInside(Selection, v3) then
			OverflowMenu.closeSilently()
		end
	end
	
	return {
		state = TypedTutilsModule.shallowMemo(function(p3)
			-- upvalues: Callback (copy), p2 (copy), OverflowMenu (copy), GetInputStoreModule (upval), Menu (copy)
			if not Callback(p3) or p2.isHidden(p3) then
				return nil
			end
			local IsMouseOver = p2.isMouseOver(p3)
			local IsSelected = p2.isSelected(p3)
			local IsOpen = OverflowMenu.isOpen(p3)
			
			if IsMouseOver or IsSelected or IsOpen then
				local IsPointer = GetInputStoreModule().getLastInput(p3) == "Pointer"
				
				return if IsMouseOver and not IsOpen and IsPointer then {
					isDirectActionApplicable = true,
					hasOverflowButton = true,
					shouldShowAnchor = true,
					menu = Menu
				} else {
					isDirectActionApplicable = false,
					hasOverflowButton = IsPointer,
					shouldShowAnchor = IsMouseOver,
					menu = Menu
				}
			else
				return nil
			end
		end),
		openMenu = openMenu,
		closeSilently = function()
			-- upvalues: OverflowMenu (copy)
			OverflowMenu.closeSilently()
		end,
		refreshKey = function()
			-- upvalues: v2 (ref), p2 (copy), Callback (copy), GetFocusManagerFunction (upval), InputHandlersModule (upval), openMenu (copy), EventMapResult (upval)
			local Callback1: () -> () = v2
			v2 = nil
			
			if Callback1 then
				Callback1()
			end
			local GuiObjectResult = p2.guiObject(false)
			
			if p2.isSelected(false) and GuiObjectResult ~= nil and Callback(false) and not p2.isHidden(false) then
				local Service = GetFocusManagerFunction().service
				local OnReleaseResult = InputHandlersModule.onRelease(openMenu)
				Service:registerEventMap(GuiObjectResult, EventMapResult)
				Service:registerEventHandler(GuiObjectResult, "OpenQuickMenu", OnReleaseResult)
				
				v2 = function()
					-- upvalues: Service (copy), GuiObjectResult (copy), OnReleaseResult (copy), EventMapResult (upval)
					Service:deregisterEventHandler(GuiObjectResult, "OpenQuickMenu", OnReleaseResult)
					Service:deregisterEventMap(GuiObjectResult, EventMapResult)
				end
				
				return
			end
		end,
		onSelectionLost = function()
			-- upvalues: OverflowMenu (copy), p1 (copy), closeMenuIfSelectionLeft (copy)
			if OverflowMenu.isOpen(false) then
				p1.defer(function()
					-- upvalues: p1 (upval), closeMenuIfSelectionLeft (upval)
					if p1.attached(false) then
						closeMenuIfSelectionLeft()
					end
				end)
			end
		end,
		onTouchLongPress = function()
			-- upvalues: p1 (copy), OverflowMenu (copy), onMenuOpenChanged (copy)
			local PeekInputsResult = p1.peekInputs()
			local TriggerFeedbackFunction: (any, any, any, any) -> () = PeekInputsResult.triggerFeedback
			
			if TriggerFeedbackFunction and not OverflowMenu.isOpen(false) then
				TriggerFeedbackFunction("TileLongPress", "Press", PeekInputsResult.appPage, {
					universeId = PeekInputsResult.universeId or "",
					sortId = PeekInputsResult.collectionId
				})
			end
			if OverflowMenu.isOpen(false) then
				onMenuOpenChanged(false)
				
				return
			else
				OverflowMenu.toggle()
			end
		end,
		stop = function()
			-- upvalues: v2 (ref), OverflowMenu (copy)
			local Callback: () -> () = v2
			v2 = nil
			
			if Callback then
				Callback()
			end
			if OverflowMenu.isOpen(false) then
				OverflowMenu.closeSilently()
			end
		end
	}
end