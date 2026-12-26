-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local Url = require(Parent.Http).Url
local _ = require(Parent.LuauPolyfill)
local MakeAXResponseHandlerModule = require(AvatarExperienceCatalog.Utils.makeAXResponseHandler)
local NormalizeFaeStatusModule = require(script.Parent.normalizeFaeStatus)
local ConstantsModule = require(script.Parent.constants)

return {
	getFaeStatus = function(Callback)
		-- upvalues: Url (copy), MakeAXResponseHandlerModule (copy), NormalizeFaeStatusModule (copy), ConstantsModule (copy)
		local Get, Get2 = Callback(`{Url.APIS_URL}access-management/v1/feature-access?{Url:makeQueryString({
			featureNames = "ShowFaeUpsellInMarketplace,AllowFaeItemToBeClaimed",
			nameSpace = "avatar_marketplace_user_journey/MarketplaceUserJourney"
		})}`, "GET")
		
		return MakeAXResponseHandlerModule(Get, NormalizeFaeStatusModule, {
			modelMismatchCounter = ConstantsModule.FETCH_FAE_STATUS_MODEL_MISMATCH_COUNTER_NAME,
			latencyCounter = ConstantsModule.FETCH_FAE_STATUS_LATENCY_COUNTER_NAME
		}), Get2
	end
}