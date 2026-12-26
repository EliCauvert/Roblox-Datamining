-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local RunService = game:GetService("RunService")
local T = {}
local Methods = {
	Connect = function(_, Key)
		-- upvalues: T (copy)
		T[Key] = true
		
		return {
			Disconnect = function()
				-- upvalues: T (upval), Key (copy)
				T[Key] = nil
			end
		}
	end,
	Fire = function(_, p1)
		-- upvalues: T (copy)
		for i, _ in T do
			i(p1)
		end
	end
}

return {
	Connect = function(_, Callback)
		-- upvalues: Methods (copy), RunService (copy)
		if _G.__OTTER_MOCK_ANIMATION_STEP_SIGNAL__ then
			return Methods:Connect(Callback)
		else
			return RunService.RenderStepped:Connect(Callback)
		end
	end,
	Fire = function(_, p2)
		-- upvalues: Methods (copy)
		if _G.__OTTER_MOCK_ANIMATION_STEP_SIGNAL__ then
			Methods:Fire(p2 or 1 / 60)
		else
			error("Cannot manually fire real animation step signal")
		end
	end
}