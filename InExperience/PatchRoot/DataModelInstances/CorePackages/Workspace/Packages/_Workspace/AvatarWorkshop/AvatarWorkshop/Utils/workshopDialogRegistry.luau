local GuiService = game:GetService("GuiService")
local List = {}
local Tbl = {}
local v1 = nil
local Flag = false

local function IsGamepadActive(): boolean
	return false
end

local function _(p1): boolean
	return p1:FindFirstAncestorWhichIsA("LayerCollector") ~= nil
end

local function restoreOpener()
	-- upvalues: Flag (ref), List (copy), Tbl (copy), v1 (ref), GuiService (copy), IsGamepadActive (ref)
	Flag = false
	
	if #List > 0 then
		for i in table.clone(Tbl) do
			i()
		end
		return
	else
		local SelectedCoreObject = v1
		v1 = nil
		
		if SelectedCoreObject and SelectedCoreObject:FindFirstAncestorWhichIsA("LayerCollector") ~= nil then
			local SelectedCoreObject1 = GuiService.SelectedCoreObject
			local v2 = nil
			
			if SelectedCoreObject1 == nil or SelectedCoreObject1:FindFirstAncestorWhichIsA("LayerCollector") == nil then
				v2 = nil
			else
				v2 = SelectedCoreObject1
			end
			if v2 == nil and IsGamepadActive() then
				GuiService.SelectedCoreObject = SelectedCoreObject
				
				return
			end
		end
		for i1 in table.clone(Tbl) do
			i1()
		end
	end
end

local _ = function(Gui): boolean
	return Gui:IsA("GuiObject") and (Gui.Selectable and (Gui.Visible and not Gui.Name:find("Close")))
end

return {
	register = function(Dialog, OnClose)
		-- upvalues: List (copy), Flag (ref), GuiService (copy), v1 (ref), Tbl (copy), restoreOpener (copy)
		local config = { dialog = Dialog, onClose = OnClose }
		
		if #List == 0 and not Flag then
			local SelectedCoreObject = GuiService.SelectedCoreObject
			local SelectedCoreObject1 = if SelectedCoreObject == nil then nil elseif SelectedCoreObject:FindFirstAncestorWhichIsA("LayerCollector") ~= nil then SelectedCoreObject else nil
			v1 = if SelectedCoreObject1 == nil or Dialog:IsAncestorOf(SelectedCoreObject1) then nil else SelectedCoreObject1
		end
		table.insert(List, config)
		
		for i in table.clone(Tbl) do
			i()
		end
		return function()
			-- upvalues: List (upval), config (copy), Flag (upval), restoreOpener (upval), Tbl (upval)
			local FoundIndex: number? = table.find(List, config)
			
			if FoundIndex then
				table.remove(List, FoundIndex)
				
				if #List == 0 and not Flag then
					Flag = true
					task.defer(restoreOpener)
				end
				for i in table.clone(Tbl) do
					i()
				end
			end
		end
	end,
	top = function()
		-- upvalues: List (copy)
		return List[#List]
	end,
	focusFirstControl = function(Object)
		-- upvalues: GuiService (copy)
		for _, Gui in Object:GetDescendants() do
			if Gui:IsA("GuiObject") and (Gui.Selectable and (Gui.Visible and not Gui.Name:find("Close"))) then
				GuiService.SelectedCoreObject = Gui
				break
			end
		end
	end,
	subscribe = function(Key)
		-- upvalues: Tbl (copy)
		Tbl[Key] = true
		
		return function()
			-- upvalues: Tbl (upval), Key (copy)
			Tbl[Key] = nil
		end
	end,
	refresh = function()
		-- upvalues: Tbl (copy)
		for i in table.clone(Tbl) do
			i()
		end
	end,
	isRestoring = function()
		-- upvalues: Flag (ref)
		return Flag
	end,
	getSelection = function()
		-- upvalues: GuiService (copy)
		local SelectedCoreObject = GuiService.SelectedCoreObject
		
		if SelectedCoreObject == nil or SelectedCoreObject:FindFirstAncestorWhichIsA("LayerCollector") == nil then
			return nil
		else
			return SelectedCoreObject
		end
	end,
	setIsGamepadActive = function(Value)
		-- upvalues: IsGamepadActive (ref)
		IsGamepadActive = Value
		
		return function()
			-- upvalues: IsGamepadActive (upval), Value (copy)
			if IsGamepadActive == Value then
				IsGamepadActive = function(): boolean
					return false
				end
			end
		end
	end
}