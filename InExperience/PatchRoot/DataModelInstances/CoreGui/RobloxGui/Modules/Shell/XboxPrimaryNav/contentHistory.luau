-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local GetFFlagXboxFixPrimaryNavABEventsModule = require(game:GetService("CoreGui"):FindFirstChild("RobloxGui"):FindFirstChild("Modules"):FindFirstChild("Shell").Flags.GetFFlagXboxFixPrimaryNavABEvents)

local function contentHistory()
	-- upvalues: GetFFlagXboxFixPrimaryNavABEventsModule (copy)
	local LastSelectedContent = nil
	
	return {
		setLastSelectedContent = function(_, Value)
			-- upvalues: LastSelectedContent (ref)
			LastSelectedContent = Value
		end,
		getLastContentName = function(_)
			-- upvalues: GetFFlagXboxFixPrimaryNavABEventsModule (upval), LastSelectedContent (ref)
			local Success, Result = pcall(function()
				-- upvalues: GetFFlagXboxFixPrimaryNavABEventsModule (upval), LastSelectedContent (upval)
				if GetFFlagXboxFixPrimaryNavABEventsModule() then
					return LastSelectedContent:GetId()
				else
					return LastSelectedContent:GetName()
				end
			end)
			
			if not Success then return end
			return Result
		end
	}
end

return (contentHistory())