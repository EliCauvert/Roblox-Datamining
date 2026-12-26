-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local function isOnScreen(Object): boolean
	if not Object:IsDescendantOf(game) then
		return false
	end
	local Parent = Object
	while Parent ~= nil do
		if Parent:IsA("GuiObject") and not Parent.Visible then
			return false
		end
		if Parent:IsA("LayerCollector") and not Parent.Enabled then
			return false
		end
		Parent = Parent.Parent
	end
	return true
end

return function(p1, Callback)
	-- upvalues: isOnScreen (copy)
	local Connections = {}
	local v1 = nil
	local Flag = false
	
	local function evaluate()
		-- upvalues: Flag (ref), isOnScreen (upval), p1 (copy), v1 (ref), Callback (copy)
		if Flag then return end
		local IsOnScreen = isOnScreen(p1)
		
		if IsOnScreen ~= v1 then
			v1 = IsOnScreen
			Callback(IsOnScreen)
		end
	end
	
	local function disconnectAncestors() --[[ Line: 34 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: Connections (copy)
		for _, Connection in Connections do
			Connection:Disconnect()
		end
		table.clear(Connections)
	end
	
	local function rewire()
		-- upvalues: Connections (copy), p1 (copy), evaluate (copy), Flag (ref), isOnScreen (upval), v1 (ref), Callback (copy), disconnectAncestors (copy)
		disconnectAncestors()
		local Object = p1
		while Object ~= nil do
			if Object:IsA("GuiObject") then
				table.insert(Connections, Object:GetPropertyChangedSignal("Visible"):Connect(evaluate))
			elseif Object:IsA("LayerCollector") then
				table.insert(Connections, Object:GetPropertyChangedSignal("Enabled"):Connect(evaluate))
			end
			Object = Object.Parent
		end
		if Flag then return end
		local IsOnScreen = isOnScreen(p1)
		
		if IsOnScreen ~= v1 then
			v1 = IsOnScreen
			Callback(IsOnScreen)
		end
	end
	
	local AncestryChangedConnection = p1.AncestryChanged:Connect(rewire)
	rewire()
	
	return function()
		-- upvalues: Flag (ref), AncestryChangedConnection (copy), Connections (copy), disconnectAncestors (copy)
		Flag = true
		AncestryChangedConnection:Disconnect()
		disconnectAncestors()
	end
end