-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpClientModule = require(Parent.HttpClient)
local UrlBase = require(Parent.UrlBuilder).UrlBase
local _ = require(script.Parent.ExperienceGuidelinesStoreTypes)
local FetchFunction = HttpClientModule.fetch
local AsPromiseFunction = HttpClientModule.asPromise

return {
	fetchBatchRatingDisplay = function(UniverseIds, p1)
		-- upvalues: FetchFunction (copy), UrlBase (copy), AsPromiseFunction (copy)
		local p2 = p1 or {}
		
		return AsPromiseFunction((FetchFunction({
			method = "POST",
			analyticsKey = "experience-guidelines.rating-display.batch-get",
			network = p2.network,
			url = (p2.baseUrl or UrlBase.APIS) .. "/experience-guidelines-service/v2beta1/batch-rating-display",
			body = { universeIds = UniverseIds },
			decode = function(p3)
				-- upvalues: UniverseIds (copy)
				local T = {}
				
				for _, UniverseId in UniverseIds do
					T[tostring(UniverseId)] = {}
				end
				for _, DisplayRating in p3.displayRating or {} do
					local Text = tostring((tonumber(DisplayRating.universeId)))
					
					if T[Text] ~= nil then
						T[Text] = { displayRating = DisplayRating }
					end
				end
				return T
			end
		})))
	end
}