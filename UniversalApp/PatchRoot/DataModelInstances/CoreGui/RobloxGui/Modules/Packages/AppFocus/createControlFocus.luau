local Parent = script:FindFirstAncestor("AppFocus").Parent
local SignalsModule = require(Parent.Signals)
local GetInputStoreModule = require(Parent.Adaptivity.Input.getInputStore)
local CreateFocusManagerModule = require(script.Parent.createFocusManager)
local SelectionModule = require(Parent.AppFocus.Selection)

local function menuRootOf(p1)
	local v1 = p1
	local Parent = p1.Parent
	while Parent ~= nil and Parent:IsA("GuiObject") do
		v1 = Parent
		
		if v1.Name == "Menu" then
			return v1
		end
		Parent = Parent.Parent
	end
	return v1
end

local function selectedMark(Gui)
	for _, Label in Gui:GetDescendants() do
		if Label.Name == "Check" and Label:IsA("TextLabel") then
			return Label
		end
	end
	return nil
end

local function targetOf(Root)
	-- upvalues: selectedMark (copy), SelectionModule (copy)
	local SelectedMarkResult = selectedMark(Root)
	while SelectedMarkResult ~= nil and SelectedMarkResult ~= Root do
		if SelectedMarkResult:IsA("GuiObject") and SelectedMarkResult.Selectable then
			return SelectedMarkResult
		end
		SelectedMarkResult = SelectedMarkResult.Parent
	end
	return SelectionModule.firstSelectable(Root) or Root
end

return function(p2, p3)
	-- upvalues: CreateFocusManagerModule (copy), SignalsModule (copy), GetInputStoreModule (copy), SelectionModule (copy), menuRootOf (copy), targetOf (copy)
	local P3 = p2 or CreateFocusManagerModule.getFocusManager()
	local Signal, Signal2 = SignalsModule.createSignal(0)
	local OpenScopeResult = nil
	local v2 = nil
	local EngageControlResult = nil
	local Flag = false
	
	local function _()
		-- upvalues: OpenScopeResult (ref)
		local OpenScopeResult1 = OpenScopeResult
		
		if OpenScopeResult1 ~= nil then
			OpenScopeResult = nil
			OpenScopeResult1.close()
		end
	end
	
	return table.freeze({
		onControlRef = function(p4)
			-- upvalues: v2 (ref), EngageControlResult (ref), Flag (ref), P3 (copy)
			v2 = p4
			
			if p4 == nil then
				local Callback: () -> () = EngageControlResult
				
				if Callback ~= nil then
					EngageControlResult = nil
					Callback()
					
					return
				end
			elseif Flag then
				Flag = false
				P3.requestFocus(p4)
			end
		end,
		onMenuScroller = function(p4)
			-- upvalues: OpenScopeResult (ref), menuRootOf (upval), P3 (copy), targetOf (upval), Flag (ref), Signal2 (copy), Signal (copy)
			local OpenScopeResult1 = OpenScopeResult
			
			if OpenScopeResult1 ~= nil then
				OpenScopeResult = nil
				OpenScopeResult1.close()
			end
			if p4 ~= nil then
				p4.Selectable = false
				local MenuRootOfResult = menuRootOf(p4)
				OpenScopeResult = P3.openScope({
					isModal = true,
					autoFocus = true,
					root = MenuRootOfResult,
					targets = function()
						-- upvalues: targetOf (upval), MenuRootOfResult (copy)
						return { targetOf(MenuRootOfResult), MenuRootOfResult }
					end,
					onBack = function()
						-- upvalues: Flag (upval), Signal2 (upval), Signal (upval)
						return function(): boolean
							-- upvalues: Flag (upval), Signal2 (upval), Signal (upval)
							Flag = true
							Signal2(Signal(false) + 1)
							
							return true
						end
					end
				})
				
				return
			end
		end,
		instanceKey = Signal,
		onCaptureStarted = function()
			-- upvalues: EngageControlResult (ref), P3 (copy), p3 (copy), GetInputStoreModule (upval), v2 (ref), SelectionModule (upval)
			local Callback: () -> () = EngageControlResult
			
			if Callback ~= nil then
				EngageControlResult = nil
				Callback()
			end
			local Selection = P3.getSelection(false)
			local LastInputMethod = (p3 or GetInputStoreModule()).getLastInputMethod(false)
			
			if LastInputMethod ~= "Mouse" and LastInputMethod ~= "Touch" and v2 ~= nil and Selection ~= nil and SelectionModule.isInside(Selection, v2) then
				EngageControlResult = P3.engageControl(Selection)
			end
		end,
		onCaptureEnded = function()
			-- upvalues: EngageControlResult (ref)
			local Callback: () -> () = EngageControlResult
			
			if Callback ~= nil then
				EngageControlResult = nil
				Callback()
			end
		end,
		destroy = function()
			-- upvalues: OpenScopeResult (ref), EngageControlResult (ref)
			local OpenScopeResult1 = OpenScopeResult
			
			if OpenScopeResult1 ~= nil then
				OpenScopeResult = nil
				OpenScopeResult1.close()
			end
			local Callback: () -> () = EngageControlResult
			
			if Callback ~= nil then
				EngageControlResult = nil
				Callback()
			end
		end
	})
end