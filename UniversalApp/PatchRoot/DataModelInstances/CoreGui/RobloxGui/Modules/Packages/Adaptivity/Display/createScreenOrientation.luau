return function(Callback, Object)
	local PlayerGui = nil
	local Connection = nil
	local ChildAddedConnection = nil
	
	local function _(Object)
		-- upvalues: PlayerGui (ref), Connection (ref), Callback (copy)
		PlayerGui = Object
		Connection = Object:GetPropertyChangedSignal("CurrentScreenOrientation"):Connect(Callback)
	end
	
	local Connection1 = nil
	
	local _ = function(Object)
		-- upvalues: PlayerGui (ref), Connection (ref), Callback (copy), ChildAddedConnection (ref)
		local PlayerGui1 = Object:FindFirstChildOfClass("PlayerGui")
		
		if PlayerGui1 then
			PlayerGui = PlayerGui1
			Connection = PlayerGui1:GetPropertyChangedSignal("CurrentScreenOrientation"):Connect(Callback)
			
			return
		else
			ChildAddedConnection = Object.ChildAdded:Connect(function(Child)
				-- upvalues: ChildAddedConnection (upval), PlayerGui (upval), Connection (upval), Callback (upval)
				if Child:IsA("PlayerGui") then
					if ChildAddedConnection then
						ChildAddedConnection:Disconnect()
					end
					ChildAddedConnection = nil
					PlayerGui = Child
					Connection = Child:GetPropertyChangedSignal("CurrentScreenOrientation"):Connect(Callback)
					Callback()
				end
			end)
		end
	end
	
	local LocalPlayer = Object.LocalPlayer
	
	if LocalPlayer then
		local PlayerGui1 = LocalPlayer:FindFirstChildOfClass("PlayerGui")
		
		if PlayerGui1 then
			PlayerGui = PlayerGui1
			Connection = PlayerGui1:GetPropertyChangedSignal("CurrentScreenOrientation"):Connect(Callback)
		else
			ChildAddedConnection = LocalPlayer.ChildAdded:Connect(function(Child)
				-- upvalues: ChildAddedConnection (ref), PlayerGui (ref), Connection (ref), Callback (copy)
				if Child:IsA("PlayerGui") then
					if ChildAddedConnection then
						ChildAddedConnection:Disconnect()
					end
					ChildAddedConnection = nil
					PlayerGui = Child
					Connection = Child:GetPropertyChangedSignal("CurrentScreenOrientation"):Connect(Callback)
					Callback()
				end
			end)
		end
	else
		Connection1 = Object:GetPropertyChangedSignal("LocalPlayer"):Connect(function()
			-- upvalues: Object (copy), Connection1 (ref), PlayerGui (ref), Connection (ref), Callback (copy), ChildAddedConnection (ref)
			local LocalPlayer = Object.LocalPlayer
			
			if LocalPlayer == nil then return end
			if Connection1 then
				Connection1:Disconnect()
			end
			Connection1 = nil
			local PlayerGui1 = LocalPlayer:FindFirstChildOfClass("PlayerGui")
			
			if PlayerGui1 then
				PlayerGui = PlayerGui1
				Connection = PlayerGui1:GetPropertyChangedSignal("CurrentScreenOrientation"):Connect(Callback)
			else
				ChildAddedConnection = LocalPlayer.ChildAdded:Connect(function(Child)
					-- upvalues: ChildAddedConnection (upval), PlayerGui (upval), Connection (upval), Callback (upval)
					if Child:IsA("PlayerGui") then
						if ChildAddedConnection then
							ChildAddedConnection:Disconnect()
						end
						ChildAddedConnection = nil
						PlayerGui = Child
						Connection = Child:GetPropertyChangedSignal("CurrentScreenOrientation"):Connect(Callback)
						Callback()
					end
				end)
			end
			Callback()
		end)
	end
	return {
		read = function()
			-- upvalues: PlayerGui (ref)
			return if PlayerGui then PlayerGui.CurrentScreenOrientation else nil
		end,
		destroy = function()
			-- upvalues: Connection1 (ref), Connection (ref), ChildAddedConnection (ref)
			if Connection1 then
				Connection1:Disconnect()
				Connection1 = nil
			end
			if Connection then
				Connection:Disconnect()
				Connection = nil
			end
			if ChildAddedConnection then
				ChildAddedConnection:Disconnect()
				ChildAddedConnection = nil
			end
		end
	}
end