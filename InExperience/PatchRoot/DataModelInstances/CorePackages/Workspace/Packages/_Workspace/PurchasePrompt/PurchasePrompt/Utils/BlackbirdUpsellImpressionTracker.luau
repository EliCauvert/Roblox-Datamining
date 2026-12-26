-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local BlackbirdUpsellBannerMaxSessionImpressions = game:DefineFastInt("BlackbirdUpsellBannerMaxSessionImpressions", 50)
local MemStorageService = game:GetService("MemStorageService")
local Module = {
	getImpressionCount = function(): number
		-- upvalues: MemStorageService (copy)
		local Success, Result = pcall(function()
			-- upvalues: MemStorageService (upval)
			return MemStorageService:GetItem("BlackbirdUpsellBannerImpressionCount")
		end)
		
		return Success and Result and Result ~= "" and tonumber(Result) or 0
	end
}

function Module.incrementImpressionCount()
	-- upvalues: Module (copy), MemStorageService (copy)
	local ImpressionCount = Module.getImpressionCount()
	pcall(function()
		-- upvalues: MemStorageService (upval), ImpressionCount (copy)
		MemStorageService:SetItem("BlackbirdUpsellBannerImpressionCount", (tostring(ImpressionCount + 1)))
	end)
end

function Module.hasReachedMaxImpressions(): boolean
	-- upvalues: BlackbirdUpsellBannerMaxSessionImpressions (copy), Module (copy)
	return BlackbirdUpsellBannerMaxSessionImpressions ~= 0 and BlackbirdUpsellBannerMaxSessionImpressions <= Module.getImpressionCount()
end

return Module