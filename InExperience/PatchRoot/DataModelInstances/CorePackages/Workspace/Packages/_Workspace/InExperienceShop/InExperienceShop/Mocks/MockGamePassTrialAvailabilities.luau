-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local PromiseModule = require(InExperienceShop.Parent.Promise)
local _ = require(InExperienceShop.Types)
local T = {}
local T1 = {}
local T2 = {}

return {
	fetchGamePassTrialAvailabilities = function(_)
		-- upvalues: T (copy), T1 (copy), T2 (copy), PromiseModule (copy)
		local Config = { available = {}, active = {}, redeemed = {} }
		
		for _, Value in T do
			Config.available[Value] = true
		end
		for _, Value1 in T1 do
			Config.active[Value1] = true
		end
		for _, Value2 in T2 do
			Config.redeemed[Value2.gamePassId] = { gamePassId = Value2.gamePassId, endTime = Value2.endTime }
		end
		return PromiseModule.resolve(Config)
	end
}