-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local StarterGui = game:GetService("StarterGui")
local _ = require(script.Parent.types)

return {
	name = script.Name,
	alias = { "/console" },
	clientRun = function()
		-- upvalues: StarterGui (copy)
		local Success, Result = pcall(function()
			-- upvalues: StarterGui (upval)
			return StarterGui:GetCore("DevConsoleVisible")
		end)
		
		if Success then
			pcall(function()
				-- upvalues: StarterGui (upval), Result (copy)
				StarterGui:SetCore("DevConsoleVisible", not Result)
			end)
		end
		return nil
	end
}