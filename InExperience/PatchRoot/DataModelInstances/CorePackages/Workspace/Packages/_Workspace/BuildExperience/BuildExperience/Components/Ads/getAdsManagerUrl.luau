-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local UrlBuilder = require(script:FindFirstAncestor("BuildExperience").Parent.UrlBuilder).UrlBuilder
local CreateAdvertise = UrlBuilder.fromString("create:advertise")
local Manage = UrlBuilder.fromString("create:advertise/manage")

local function getDefaultAdsManagerUrl()
	-- upvalues: CreateAdvertise (copy)
	return CreateAdvertise()
end

return {
	getDefaultAdsManagerUrl = getDefaultAdsManagerUrl,
	getAdsManagerUrl = function(UniverseId: number)
		-- upvalues: getDefaultAdsManagerUrl (copy), UrlBuilder (copy), Manage (copy)
		if UniverseId == nil or UniverseId <= 0 then
			return getDefaultAdsManagerUrl()
		else
			return UrlBuilder.addQueryString(Manage(), { universeId = UniverseId })
		end
	end
}