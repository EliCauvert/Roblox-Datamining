-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy)
	local BindableEvent = Instance.new("BindableEvent")
	local Data = {
		FullscreenChanged = {
			Connect = function(_, Callback)
				-- upvalues: BindableEvent (copy)
				return BindableEvent.Event:Connect(Callback)
			end,
			GoFullscreen = function()
				-- upvalues: BindableEvent (copy)
				BindableEvent:Fire(true)
			end
		}
	}
	setmetatable(Data, { __index = Module })
	
	return Data
end

function Module:InFullScreen(): boolean
	return false
end

return Module