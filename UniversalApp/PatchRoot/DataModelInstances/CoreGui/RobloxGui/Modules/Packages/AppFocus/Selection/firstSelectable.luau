local IsInsideModule = require(script.Parent.isInside)

local function sortsByLayoutOrder(Object): boolean
	for _, child in Object:GetChildren() do
		if (child:IsA("UIListLayout") or child:IsA("UIGridLayout") or child:IsA("UITableLayout")) and child.SortOrder == Enum.SortOrder.LayoutOrder then
			return true
		end
	end
	return false
end

local function orderedChildren(p1)
	-- upvalues: sortsByLayoutOrder (copy)
	local List = {}
	local t = {}
	
	local function collect(Gui)
		-- upvalues: List (copy), t (copy), collect (copy)
		for _, Gui1 in Gui:GetChildren() do
			if Gui1:IsA("GuiObject") then
				table.insert(List, Gui1)
				t[Gui1] = #List
			else
				collect(Gui1)
			end
		end
	end
	
	collect(p1)
	local SortsByLayoutOrderResult = sortsByLayoutOrder(p1)
	table.sort(List, function(A: Frame, B: Frame): boolean
		-- upvalues: SortsByLayoutOrderResult (copy), t (copy)
		return if A.SelectionOrder == B.SelectionOrder then if SortsByLayoutOrderResult and A.LayoutOrder ~= B.LayoutOrder then A.LayoutOrder < B.LayoutOrder else t[A] < t[B] else A.SelectionOrder < B.SelectionOrder
	end)
	
	return List
end

local function firstSelectable(p2, p3, Enabled)
	-- upvalues: IsInsideModule (copy), orderedChildren (copy), firstSelectable (copy)
	if IsInsideModule(p2, p3) or Enabled == true and not p2.Visible then
		return nil
	end
	if p2.Selectable then
		return p2
	end
	local FirstSelectableResult = nil
	for _, value in orderedChildren(p2) do
		FirstSelectableResult = firstSelectable(value, p3, Enabled)
		
		if FirstSelectableResult ~= nil then
			return FirstSelectableResult
		end
	end
	return nil
end

return firstSelectable