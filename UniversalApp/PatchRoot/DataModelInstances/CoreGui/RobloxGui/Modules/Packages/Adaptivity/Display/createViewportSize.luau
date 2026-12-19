return function(Callback)
	local Workspace = game:GetService("Workspace")
	local _Vector2 = Vector2.new(1, 1)
	local Camera = nil
	local Connection = nil
	
	local function _(Object)
		-- upvalues: Connection (ref), Camera (ref), Callback (copy)
		if Connection then
			Connection:Disconnect()
			Connection = nil
		end
		Camera = Object
		
		if Object ~= nil then
			Connection = Object:GetPropertyChangedSignal("ViewportSize"):Connect(Callback)
			
			return
		end
	end
	
	local CurrentCamera = Workspace.CurrentCamera
	
	if Connection then
		Connection:Disconnect()
		Connection = nil
	end
	Camera = CurrentCamera
	
	if CurrentCamera ~= nil then
		Connection = CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(Callback)
	end
	local Connection1 = Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
		-- upvalues: Workspace (copy), Connection (ref), Camera (ref), Callback (copy)
		local CurrentCamera = Workspace.CurrentCamera
		
		if Connection then
			Connection:Disconnect()
			Connection = nil
		end
		Camera = CurrentCamera
		
		if CurrentCamera ~= nil then
			Connection = CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(Callback)
		end
		Callback()
	end)
	
	return {
		read = function()
			-- upvalues: Camera (ref), _Vector2 (ref)
			if Camera then
				local ViewportSize = Camera.ViewportSize
				
				if ViewportSize.X > 1 and ViewportSize.Y > 1 then
					_Vector2 = ViewportSize
				end
			end
			return _Vector2
		end,
		destroy = function()
			-- upvalues: Connection1 (copy), Connection (ref), Camera (ref)
			Connection1:Disconnect()
			
			if Connection then
				Connection:Disconnect()
				Connection = nil
			end
			Camera = nil
		end
	}
end