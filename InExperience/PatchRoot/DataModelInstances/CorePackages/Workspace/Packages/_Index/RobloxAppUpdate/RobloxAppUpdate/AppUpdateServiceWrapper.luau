-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local PromiseModule = require(script:FindFirstAncestor("RobloxAppUpdate").Parent.Promise)
local Module = {}
Module.__index = Module

function Module.new(_appUpdate)
	-- upvalues: Module (copy)
	local Data = { _appUpdate = _appUpdate }
	setmetatable(Data, Module)
	
	return Data
end

function Module.checkForUpdate(p1)
	-- upvalues: PromiseModule (copy)
	return PromiseModule.new(function(Callback: (any) -> (), _)
		-- upvalues: p1 (copy)
		local Success, Result = pcall(function()
			-- upvalues: p1 (upval), Callback (copy)
			p1._appUpdate:CheckForUpdate(function(AppUpdateStatus)
				-- upvalues: Callback (upval)
				Callback({ appUpdateStatus = AppUpdateStatus })
			end)
		end)
		
		if not Success then
			Callback({ errorMessage = Result })
		end
	end)
end

function Module:performManagedUpdate()
	self._appUpdate:PerformManagedUpdate()
end

function Module:canPerformBinaryUpdate()
	return self._appUpdate:CanPerformBinaryUpdate()
end

return Module