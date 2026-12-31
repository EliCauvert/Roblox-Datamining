local function isOnScreen(Frame: Frame): boolean
	if not Frame.Visible or not Frame:IsDescendantOf(game) then
		return false
	end
	local AbsoluteSize = Frame.AbsoluteSize
	
	if AbsoluteSize.X <= 0 or AbsoluteSize.Y <= 0 then
		return false
	end
	local AbsolutePosition = Frame.AbsolutePosition
	local NewAbsolutePosition = AbsolutePosition + AbsoluteSize
	local Parent = Frame.Parent
	while Parent ~= nil do
		if Parent:IsA("GuiObject") then
			if not Parent.Visible then
				return false
			end
			if Parent.ClipsDescendants then
				local AbsolutePosition1 = Parent.AbsolutePosition
				local NewAbsolutePosition1 = AbsolutePosition1 + Parent.AbsoluteSize
				
				if AbsolutePosition1.X >= NewAbsolutePosition.X or (AbsolutePosition.X >= NewAbsolutePosition1.X or (AbsolutePosition1.Y >= NewAbsolutePosition.Y or AbsolutePosition.Y >= NewAbsolutePosition1.Y)) then
					return false
				end
				AbsolutePosition = AbsolutePosition:Max(AbsolutePosition1)
				NewAbsolutePosition = NewAbsolutePosition:Min(NewAbsolutePosition1)
			end
		elseif Parent:IsA("LayerCollector") then
			local AbsolutePosition2 = Parent.AbsolutePosition
			
			if not Parent.Enabled then
				return false
			else
				local NewAbsolutePosition2 = AbsolutePosition2 + Parent.AbsoluteSize
				
				if AbsolutePosition2.X >= NewAbsolutePosition.X or (AbsolutePosition.X >= NewAbsolutePosition2.X or (AbsolutePosition2.Y >= NewAbsolutePosition.Y or AbsolutePosition.Y >= NewAbsolutePosition2.Y)) then
				end
			end
		end
		Parent = Parent.Parent
	end
	return true
end

return {
	isOnScreen = isOnScreen,
	observeFirstOnScreen = function(Frame: Frame, Callback)
		-- upvalues: isOnScreen (copy)
		local List = {}
		local List1 = {}
		local Flag = false
		
		local function _()
			-- upvalues: List1 (copy)
			for _, Connection in List1 do
				Connection:Disconnect()
			end
			table.clear(List1)
		end
		
		local function stop()
			-- upvalues: Flag (ref), List (copy), List1 (copy)
			Flag = true
			
			for _, Connection in List do
				Connection:Disconnect()
			end
			table.clear(List)
			
			for _, Connection1 in List1 do
				Connection1:Disconnect()
			end
			table.clear(List1)
		end
		
		local function evaluate()
			-- upvalues: Flag (ref), isOnScreen (upval), Frame (copy), List (copy), List1 (copy), Callback (copy)
			if Flag then return end
			local IsOnScreen = isOnScreen(Frame)
			
			if Flag or not IsOnScreen then return end
			Flag = true
			
			for _, Connection in List do
				Connection:Disconnect()
			end
			table.clear(List)
			
			for _, Connection1 in List1 do
				Connection1:Disconnect()
			end
			table.clear(List1)
			Callback()
		end
		
		local function watchAncestors()
			-- upvalues: Flag (ref), List1 (copy), Frame (copy), evaluate (copy), watchAncestors (copy), isOnScreen (upval), List (copy), Callback (copy)
			if Flag then return end
			for _, Connection in List1 do
				Connection:Disconnect()
			end
			table.clear(List1)
			local Parent = Frame.Parent
			while Parent ~= nil do
				if Parent:IsA("GuiObject") then
					table.insert(List1, Parent:GetPropertyChangedSignal("Visible"):Connect(evaluate))
					table.insert(List1, Parent:GetPropertyChangedSignal("ClipsDescendants"):Connect(watchAncestors))
					
					if Parent.ClipsDescendants then
						table.insert(List1, Parent:GetPropertyChangedSignal("AbsolutePosition"):Connect(evaluate))
						table.insert(List1, Parent:GetPropertyChangedSignal("AbsoluteSize"):Connect(evaluate))
					end
				elseif Parent:IsA("LayerCollector") then
					table.insert(List1, Parent:GetPropertyChangedSignal("Enabled"):Connect(evaluate))
					table.insert(List1, Parent:GetPropertyChangedSignal("AbsoluteSize"):Connect(evaluate))
				end
				Parent = Parent.Parent
			end
			if Flag then return end
			local IsOnScreen = isOnScreen(Frame)
			
			if not Flag then
				if not IsOnScreen then return end
				Flag = true
				
				for _, Connection1 in List do
					Connection1:Disconnect()
				end
				table.clear(List)
				
				for _, Connection2 in List1 do
					Connection2:Disconnect()
				end
				table.clear(List1)
				Callback()
			end
		end
		
		table.insert(List, Frame:GetPropertyChangedSignal("AbsolutePosition"):Connect(evaluate))
		table.insert(List, Frame:GetPropertyChangedSignal("AbsoluteSize"):Connect(evaluate))
		table.insert(List, Frame:GetPropertyChangedSignal("Visible"):Connect(evaluate))
		table.insert(List, Frame.AncestryChanged:Connect(watchAncestors))
		watchAncestors()
		
		return stop
	end,
	overlaps = function(Vector, Vector1, Vector2, Vector3): boolean
		return Vector2.X < Vector1.X and (Vector.X < Vector3.X and Vector2.Y < Vector1.Y) and Vector.Y < Vector3.Y
	end
}