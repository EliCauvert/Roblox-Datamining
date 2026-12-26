-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local CryoModule = require(Parent.Cryo)
local SignalsModule = require(Parent.Signals)
local CreateComputedFunction = SignalsModule.createComputed
local GetSubscribedScheduledSquadsFunction = require(SquadsCore.NetworkRequests).getSubscribedScheduledSquads
local GetScheduledSquadStatusFunction = require(SquadsCore.NetworkRequests).getScheduledSquadStatus
local _ = require(SquadsCore.Types)

return function()
	-- upvalues: SignalsModule (copy), CreateComputedFunction (copy), GetSubscribedScheduledSquadsFunction (copy), CryoModule (copy), GetScheduledSquadStatusFunction (copy)
	local Signal, Signal2 = SignalsModule.createSignal({})
	local Signal1, Signal2_1 = SignalsModule.createSignal({})
	
	local function v9(p1) --[[ Line: 44 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Signal1 (copy), Signal2_1 (copy), CryoModule (upval)
		Signal2_1(CryoModule.Dictionary.join(Signal1(false), { [p1.scheduledGroupUpId] = p1 }))
	end
	
	return {
		getSubscribedScheduledSquads = CreateComputedFunction(function(p1)
			-- upvalues: Signal (copy)
			return Signal(p1)
		end),
		getScheduledSquadsStatus = CreateComputedFunction(function(p1)
			-- upvalues: Signal1 (copy)
			return Signal1(p1)
		end),
		fetchSubscribedScheduledSquads = function()
			-- upvalues: GetSubscribedScheduledSquadsFunction (upval), Signal2 (copy)
			GetSubscribedScheduledSquadsFunction(function(p1)
				-- upvalues: Signal2 (upval)
				Signal2(p1)
			end, nil)
		end,
		fetchAndCacheScheduledSquadStatus = function(p1, Callback)
			-- upvalues: GetScheduledSquadStatusFunction (upval), Signal1 (copy), Signal2_1 (copy), CryoModule (upval), v9 (copy)
			GetScheduledSquadStatusFunction(p1, function(p2)
				-- upvalues: Signal1 (upval), Signal2_1 (upval), CryoModule (upval), Callback (copy), v9 (upval)
				v9(p2)
				
				if Callback then
					Callback()
				end
			end, function()
				-- upvalues: Callback (copy)
				if Callback then
					Callback()
				end
			end)
		end
	}
end