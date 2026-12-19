local function pathFrom(Parent, Parent1)
	local List = {}
	local Parent2 = Parent1
	while Parent2 ~= nil and Parent2 ~= Parent do
		table.insert(List, 1, Parent2)
		Parent2 = Parent2.Parent
	end
	return List
end

return {
	stackingProblems = function(p1, List)
		-- upvalues: pathFrom (copy)
		local List1 = {}
		local t = {}
		
		for i, value in List do
			t[i] = pathFrom(p1, value)
		end
		for i1 = 1, #List - 1 do
			for i2 = i1 + 1, #List do
				local Entry = t[i1]
				local Entry1 = t[i2]
				local Count = 1
				while Entry[Count] ~= nil and Entry[Count] == Entry1[Count] do
					Count += 1
				end
				local Entry2 = Entry[Count]
				local Entry3 = Entry1[Count]
				
				if Entry2 == nil or Entry3 == nil then
					table.insert(List1, `tile {i1} and tile {i2}: one contains the other`)
				elseif Entry2:IsA("GuiObject") and Entry3:IsA("GuiObject") then
					local ZIndex = Entry2.ZIndex
					local ZIndex1 = Entry3.ZIndex
					
					if ZIndex <= ZIndex1 then
						table.insert(List1, `tile {i1} does not draw above tile {i2}: siblings {Entry2.Name} (ZIndex {ZIndex}) and {Entry3.Name} (ZIndex {ZIndex1}) under {Entry2.Parent.Name}`)
					end
				else
					table.insert(List1, `tile {i1} and tile {i2}: siblings {Entry2.Name}, {Entry3.Name} are not GuiObjects`)
				end
			end
		end
		return List1
	end,
	gridTiles = function(Object)
		local List = {}
		
		for _, UIGridLayout in Object:GetDescendants() do
			if UIGridLayout:IsA("UIGridLayout") then
				for _, Gui in UIGridLayout.Parent:GetChildren() do
					if Gui:IsA("GuiObject") then
						table.insert(List, Gui)
					end
				end
			end
		end
		table.sort(List, function(A, B): boolean
			return A.LayoutOrder < B.LayoutOrder
		end)
		
		return List
	end
}