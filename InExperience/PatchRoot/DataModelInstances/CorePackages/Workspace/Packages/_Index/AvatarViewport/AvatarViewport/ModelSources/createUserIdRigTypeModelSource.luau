-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Players = game:GetService("Players")
local _ = require(script.Parent.Parent.Types)
local FinishModelSetupModule = require(script.Parent.finishModelSetup)

return function(p1, RigType)
	-- upvalues: Players (copy), FinishModelSetupModule (copy)
	return function(p2)
		-- upvalues: p1 (copy), Players (upval), RigType (copy), FinishModelSetupModule (upval)
		local Number: number? = tonumber(p1)
		
		if not Number then
			return nil
		end
		local Success, Result = pcall(function()
			-- upvalues: Players (upval), Number (copy), RigType (upval)
			return Players:CreateHumanoidModelFromDescriptionAsync(Players:GetHumanoidDescriptionFromUserIdAsync(Number), RigType)
		end)
		
		if p2.isCancelled() then
			if Success and Result then
				Result:Destroy()
			end
			return nil
		elseif Success and Result then
			return FinishModelSetupModule(Result)
		else
			return nil
		end
	end
end