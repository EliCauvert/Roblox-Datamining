-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local WhatsNew = script:FindFirstAncestor("WhatsNew")
local ConstantsModule = require(WhatsNew.Constants)
local EntryStorageModule = require(script.Parent.EntryStorage)
local _ = require(WhatsNew.Types)
local Players = game:GetService("Players")

local function getAccountAgeDays() --[[ Line: 18 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Players (copy)
	local LocalPlayer = Players.LocalPlayer
	
	return if LocalPlayer == nil then math.huge else LocalPlayer.AccountAge
end

return {
	createResolveDeps = function(p1)
		-- upvalues: Players (copy), EntryStorageModule (copy), ConstantsModule (copy), getAccountAgeDays (copy)
		local p2 = p1 or {}
		local AccountAgeDays = p2.accountAgeDays
		
		if not AccountAgeDays then
			AccountAgeDays = getAccountAgeDays()
		end
		return {
			storage = EntryStorageModule.getEntries(),
			onboardingEligible = AccountAgeDays < ConstantsModule.OnboardingAccountAge,
			currentTime = p2.currentTime or DateTime.now().UnixTimestamp
		}
	end
}