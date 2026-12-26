-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

return function(...)
	local BindableEvent = Instance.new("BindableEvent")
	local Connections = { ... }
	
	local function fire(...)
		-- upvalues: Connections (copy), BindableEvent (copy)
		for i = 1, #Connections do
			Connections[i]:Disconnect()
		end
		return BindableEvent:Fire(...)
	end
	
	for i = 1, #Connections do
		Connections[i] = Connections[i]:Connect(fire)
	end
	return BindableEvent.Event:Wait()
end