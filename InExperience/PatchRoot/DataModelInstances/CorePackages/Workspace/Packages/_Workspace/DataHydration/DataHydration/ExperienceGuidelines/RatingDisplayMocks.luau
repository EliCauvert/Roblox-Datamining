-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpService = game:GetService("HttpService")
local HttpClientModule = require(Parent.HttpClient)
local _ = require(script.Parent.ExperienceGuidelinesStoreTypes)

local function bodyOf(p1) --[[ Line: 58 | Recovered 1 call inlined by the compiler ]]
	local Body = p1.body
	assert(typeof(Body) == "string", "rating display mock expects a JSON string body")
	
	return Body
end

return {
	PEGI_7 = {
		sourceType = "RATING_SOURCE_TYPE_RA",
		source = "PEGI",
		rating = "PEGI 7",
		tier = "RATING_TIER_NON_MATURE",
		fullIconVariant = {
			contentId = "rbxassetid://0",
			widthPx = 64,
			heightPx = 78,
			aspectRatio = 0.82,
			contentSource = "CONTENT_SOURCE_ASSETS_REGISTRY"
		},
		minimizedIconVariant = {
			contentId = "rbxassetid://0",
			widthPx = 24,
			heightPx = 29,
			aspectRatio = 0.82,
			contentSource = "CONTENT_SOURCE_ASSETS_REGISTRY"
		},
		localizedDescriptorStrings = { "Mild Violence" },
		iarc = {
			raid = 2,
			ageId = 7,
			productId = "0-00000000",
			interactiveElementsStrings = { "In-Game Purchases" }
		}
	},
	CONTENT_MATURITY_MODERATE = {
		sourceType = "RATING_SOURCE_TYPE_CONTENT_MATURITY",
		source = "Roblox",
		rating = "Moderate",
		tier = "RATING_TIER_MATURE",
		fullIconVariant = {
			contentId = "rbxassetid://0",
			widthPx = 64,
			heightPx = 64,
			aspectRatio = 1,
			contentSource = "CONTENT_SOURCE_ASSETS_REGISTRY"
		},
		minimizedIconVariant = {
			contentId = "rbxassetid://0",
			widthPx = 24,
			heightPx = 24,
			aspectRatio = 1,
			contentSource = "CONTENT_SOURCE_ASSETS_REGISTRY"
		},
		localizedDescriptorStrings = { "Moderate Violence" },
		contentMaturity = { creatorOverrides = "" }
	},
	createRatingDisplayMockNetwork = function(p1)
		-- upvalues: HttpService (copy), HttpClientModule (copy), bodyOf (copy)
		local function ratingFor(UniverseId) --[[ Line: 68 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: p1 (copy)
			local Tbl = p1[UniverseId]
			
			if Tbl == nil then
				return nil
			else
				local Copy = table.clone(Tbl)
				Copy.universeId = UniverseId
				
				return Copy
			end
		end
		
		return HttpClientModule.createMockNetwork({
			routes = {
				{
					pattern = "/v2beta1/batch-rating-display",
					respond = function(p2)
						-- upvalues: HttpService (upval), p1 (copy), ratingFor (copy), bodyOf (upval)
						local DisplayRating = {}
						local BodyOfResult = bodyOf(p2)
						
						for _, UniverseId in HttpService:JSONDecode(BodyOfResult).universeIds do
							local RatingForResult = ratingFor(UniverseId)
							if RatingForResult then
								table.insert(DisplayRating, RatingForResult)
							end
						end
						return { displayRating = DisplayRating }
					end
				}
			}
		})
	end
}