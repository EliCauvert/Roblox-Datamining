-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script.Parent.Parent
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local SharedFlagsModule = require(Parent.SharedFlags)
local ActionHandlersModule = require(script.Parent.ActionHandlers)
local FFlagSignalsRegistryOwnedFanout = SharedFlagsModule.FFlagSignalsRegistryOwnedFanout

return function(p1)
	-- upvalues: FFlagSignalsRegistryOwnedFanout (copy), SignalsExperimentalModule (copy), ActionHandlersModule (copy)
	return function(Callback, _)
		-- upvalues: FFlagSignalsRegistryOwnedFanout (upval), SignalsExperimentalModule (upval), ActionHandlersModule (upval), p1 (copy)
		return function(p2)
			-- upvalues: FFlagSignalsRegistryOwnedFanout (upval), SignalsExperimentalModule (upval), ActionHandlersModule (upval), p1 (upval), Callback (copy)
			if FFlagSignalsRegistryOwnedFanout then
				local v1 = nil
				SignalsExperimentalModule.batch(function()
					-- upvalues: ActionHandlersModule (upval), p1 (upval), p2 (copy), v1 (ref), Callback (upval)
					ActionHandlersModule.handleAction(p1, p2)
					v1 = Callback(p2)
				end)
				
				return v1
			end
			local v2 = p1[p2.type]
			
			if v2 and #v2 > 0 then
				SignalsExperimentalModule.batch(function()
					-- upvalues: v2 (copy), p2 (copy), Callback (upval)
					local Enabled = true
					
					for _, Value in v2 do
						Enabled = Value(p2) and Enabled
					end
					if Enabled then
						return nil
					else
						return Callback(p2)
					end
				end)
				
				return nil
			else
				return Callback(p2)
			end
		end
	end
end