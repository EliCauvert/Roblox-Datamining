-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("RobloxAppHooks").Parent
local ExperienceService = require(Parent.ExperienceService).ExperienceService
local ReactModule = require(Parent.React)

return function(p1)
	-- upvalues: ReactModule (copy), ExperienceService (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(p1 or false)
	ReactModule.useEffect(function()
		-- upvalues: ExperienceService (upval), UseStateResult2 (copy)
		local Connections = {
			ExperienceService:RegisterForExperienceJoin(function()
				-- upvalues: UseStateResult2 (upval)
				UseStateResult2(true)
			end),
			ExperienceService:RegisterForExperienceLeave(function()
				-- upvalues: UseStateResult2 (upval)
				UseStateResult2(false)
			end)
		}
		
		return function()
			-- upvalues: Connections (copy)
			for _, Connection in Connections do
				if Connection and Connection.Disconnect then
					Connection:Disconnect()
				end
			end
		end
	end, {})
	
	return UseStateResult
end