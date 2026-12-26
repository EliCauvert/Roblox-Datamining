-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local SignalsModule = require(script:FindFirstAncestor("GameDetail").Parent.Signals)
local AgeCheckUpsellDismissedDataModule = require(script.Parent.AgeCheckUpsellDismissedData)
local T = {}

local function getOrCreate(Key) --[[ Line: 15 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: T (copy), SignalsModule (copy)
	local Entry = T[Key]
	
	if not Entry then
		local Signal, Signal2 = SignalsModule.createSignal(false)
		Entry = { get = Signal, set = Signal2 }
		T[Key] = Entry
	end
	return Entry
end

return {
	getIsAgeCheckUpsellRendered = function(p1, p2)
		-- upvalues: AgeCheckUpsellDismissedDataModule (copy), T (copy), SignalsModule (copy), getOrCreate (copy)
		if p2 == nil or p2 == "" then
			return false
		end
		if AgeCheckUpsellDismissedDataModule.getIsAgeCheckUpsellDismissed(p1) then
			return false
		end
		return getOrCreate(p2).get(p1)
	end,
	setAgeCheckUpsellRendered = function(p1, p2)
		-- upvalues: T (copy), SignalsModule (copy), getOrCreate (copy)
		if p1 == nil or p1 == "" then return end
		getOrCreate(p1).set(p2)
	end
}