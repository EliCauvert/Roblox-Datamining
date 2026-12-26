-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script:FindFirstAncestor("SocialExperienceJoin").Parent
local CryoModule = require(Parent.Cryo)
local SignalsModule = require(Parent.Signals)
local CreateSignalFunction = SignalsModule.createSignal
local Computed = SignalsModule.createComputed(function(_)
	-- upvalues: CreateSignalFunction (copy), CryoModule (copy)
	local Signal, Signal2 = CreateSignalFunction({})
	local Signal1, Signal2_1 = CreateSignalFunction(nil)
	
	return {
		getPlayabilityEntries = Signal,
		getUserSettings = Signal1,
		setPlayabilityEntry = function(p1, p2)
			-- upvalues: Signal (copy), Signal2 (copy), CryoModule (upval)
			if p1 and p1 ~= "" then
				Signal2(CryoModule.Dictionary.join(Signal(false), { [p1] = p2 }))
			end
		end,
		setUserSettings = function(p1)
			-- upvalues: Signal2_1 (copy)
			Signal2_1(p1)
		end,
		clearPlayabilityEntry = function(p1)
			-- upvalues: Signal (copy), Signal2 (copy), CryoModule (upval)
			if not p1 or p1 == "" then return end
			local SignalResult = Signal(false)
			
			if SignalResult[p1] ~= nil then
				Signal2(CryoModule.Dictionary.join(SignalResult, { [p1] = CryoModule.None }))
			end
		end,
		clearCache = function(p1)
			-- upvalues: Signal (copy), Signal2 (copy), CryoModule (upval), Signal2_1 (copy)
			if p1 and p1 ~= "" then
				Signal2(CryoModule.Dictionary.join(Signal(false), { [p1] = CryoModule.None }))
			else
				Signal2({})
			end
			Signal2_1(nil)
		end
	}
end)

return {
	get = function()
		-- upvalues: Computed (copy)
		return Computed(false)
	end
}