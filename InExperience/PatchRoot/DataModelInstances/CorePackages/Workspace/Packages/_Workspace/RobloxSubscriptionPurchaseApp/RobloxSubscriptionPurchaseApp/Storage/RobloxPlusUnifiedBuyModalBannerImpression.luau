-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local AppStorageService = game:GetService("AppStorageService")
local Module = {
	canUseAppStorage = function()
		return game:GetEngineFeature("RobloxPlusImpressionStorageKey")
	end
}

function Module.getImpressionCount(): number
	-- upvalues: Module (copy), AppStorageService (copy)
	if Module.canUseAppStorage() then
		local Success, Result = pcall(function()
			-- upvalues: AppStorageService (upval)
			return AppStorageService:GetItem("RobloxPlusUpsellBannerUnifiedBuyModalImpressionCount")
		end)
		
		return Success and typeof(Result) == "string" and Result ~= "" and tonumber(Result) or 0
	else
		return math.huge
	end
end

function Module.incrementImpressionCount()
	-- upvalues: Module (copy), AppStorageService (copy)
	if Module.canUseAppStorage() then
		pcall(function()
			-- upvalues: Module (upval), AppStorageService (upval)
			AppStorageService:SetItem("RobloxPlusUpsellBannerUnifiedBuyModalImpressionCount", (tostring(Module.getImpressionCount() + 1)))
			AppStorageService:Flush()
		end)
	end
end

return Module