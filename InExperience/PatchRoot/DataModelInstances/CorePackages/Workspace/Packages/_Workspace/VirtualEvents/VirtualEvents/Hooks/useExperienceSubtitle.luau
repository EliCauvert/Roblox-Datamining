-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local RoactUtilsModule = require(VirtualEvents.Parent.RoactUtils)
local LuaSocialLibrariesDepsModule = require(VirtualEvents.Parent.LuaSocialLibrariesDeps)
local UseLocalizationFunction = require(VirtualEvents.Parent.Localization).Hooks.useLocalization
local GetDeepValueFunction = LuaSocialLibrariesDepsModule.SocialLibraries.config({}).Dictionary.getDeepValue
local UseSelectorFunction = RoactUtilsModule.Hooks.RoactRodux.useSelector

return function(p1)
	-- upvalues: UseSelectorFunction (copy), GetDeepValueFunction (copy), UseLocalizationFunction (copy)
	local UseSelectorResult = UseSelectorFunction(function(p2)
		-- upvalues: GetDeepValueFunction (upval), p1 (copy)
		local DeepValue: number = GetDeepValueFunction(p2, "GameVotes." .. p1 .. ".upVotes")
		local DeepValue1: number = GetDeepValueFunction(p2, "GameVotes." .. p1 .. ".downVotes")
		
		return if DeepValue and DeepValue1 then math.round(100 * DeepValue / (DeepValue + DeepValue1)) else nil
	end)
	
	if UseSelectorResult ~= UseSelectorResult or not UseSelectorResult then
		local UseSelectorResult1 = UseSelectorFunction(function(p2)
			-- upvalues: p1 (copy)
			return p2.AgeRecommendations and p2.AgeRecommendations[p1]
		end)
		local AgeRecommendation = UseSelectorResult1 and (UseSelectorResult1.summary and UseSelectorResult1.summary.ageRecommendation)
		
		return AgeRecommendation and AgeRecommendation.displayNameWithHeaderShort
	else
		return UseLocalizationFunction({
			ratingPercentage = {
				"Feature.VirtualEvents.Label.Rating",
				rating = tostring(UseSelectorResult)
			}
		}).ratingPercentage
	end
end