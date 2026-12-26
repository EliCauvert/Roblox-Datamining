-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpClientModule = require(Parent.HttpClient)
local UrlBase = require(Parent.UrlBuilder).UrlBase
local _ = require(script.Parent.ExperienceGuidelinesStoreTypes)
local FetchFunction = HttpClientModule.fetch
local AsPromiseFunction = HttpClientModule.asPromise

return {
	fetchDetailedGuidelines = function(UniverseId, p1)
		-- upvalues: UrlBase (copy), FetchFunction (copy), AsPromiseFunction (copy)
		local p2 = p1 or {}
		
		return AsPromiseFunction((FetchFunction({
			method = "POST",
			analyticsKey = "experience-guidelines.get",
			network = p2.network,
			url = (p2.baseUrl or UrlBase.APIS) .. "/experience-guidelines-service/v1beta1/detailed-guidelines",
			body = { universeId = UniverseId },
			decode = function(p3)
				return p3
			end
		})))
	end
}