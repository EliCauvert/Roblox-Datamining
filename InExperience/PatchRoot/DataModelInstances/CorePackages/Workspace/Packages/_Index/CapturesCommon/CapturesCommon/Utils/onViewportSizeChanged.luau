-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

return function(Callback: (any) -> ())
	local v1 = nil
	local Connection1 = nil
	local Connection = nil
	
	local function fireCallback(ViewportSize) --[[ Line: 6 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: v1 (ref), Callback (copy)
		if ViewportSize ~= v1 then
			v1 = ViewportSize
			Callback(ViewportSize)
		end
	end
	
	local function onViewportSizeChanged()
		-- upvalues: v1 (ref), Callback (copy), fireCallback (copy)
		local CurrentCamera = workspace.CurrentCamera
		
		if CurrentCamera then
			local ViewportSize = CurrentCamera.ViewportSize
			fireCallback(ViewportSize)
		end
	end
	
	Connection1 = workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
		-- upvalues: Connection (ref), onViewportSizeChanged (copy), v1 (ref), Callback (copy), fireCallback (copy)
		if Connection then
			Connection:Disconnect()
			Connection = nil
		end
		local CurrentCamera = workspace.CurrentCamera
		
		if CurrentCamera then
			Connection = CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(onViewportSizeChanged)
			local CurrentCamera1 = workspace.CurrentCamera
			
			if CurrentCamera1 then
				local ViewportSize = CurrentCamera1.ViewportSize
				fireCallback(ViewportSize)
			end
		end
	end)
	
	if Connection then
		Connection:Disconnect()
		Connection = nil
	end
	local CurrentCamera = workspace.CurrentCamera
	
	if CurrentCamera then
		Connection = CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(onViewportSizeChanged)
		local CurrentCamera1 = workspace.CurrentCamera
		
		if CurrentCamera1 then
			local ViewportSize = CurrentCamera1.ViewportSize
			fireCallback(ViewportSize)
		end
	end
	return function()
		-- upvalues: Connection1 (ref), Connection (ref)
		if Connection1 then
			Connection1:Disconnect()
			Connection1 = nil
		end
		if Connection then
			Connection:Disconnect()
			Connection = nil
		end
	end
end