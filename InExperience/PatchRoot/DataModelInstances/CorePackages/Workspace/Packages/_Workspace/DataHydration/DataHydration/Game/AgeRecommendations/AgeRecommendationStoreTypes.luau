-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local _ = require(DataHydration.DataHydrationTypes)
local TModule = require(Parent.t)
local InterfaceResult = TModule.interface({
	displayName = TModule.optional(TModule.string),
	displayNameWithHeaderShort = TModule.optional(TModule.string),
	igrsRating = TModule.optional(TModule.string),
	igrsRatingDisplayMessage = TModule.optional(TModule.string),
	minimumAgeDisplay = TModule.optional(TModule.string)
})

return {
	ageRecommendationResponseValidator = TModule.interface({
		ageRecommendationDetails = TModule.interface({
			summary = TModule.interface({ ageRecommendation = TModule.optional(InterfaceResult) })
		})
	})
}