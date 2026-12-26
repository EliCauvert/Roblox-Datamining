-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.8ms ]]

local Parent = script:FindFirstAncestor("GameModels").Parent
local ResultModule = require(Parent.Result)
local TrimFunction = require(Parent.LuauPolyfill).String.trim
local _ = require(Parent.DiscoveryTypes)
local FFlagEnableTopSongsSort = require(Parent.SharedFlags).FFlagEnableTopSongsSort
local FFlagLuaAppNonSduiEmphasisTileIarcRatingIcon = require(Parent.SharedFlags).FFlagLuaAppNonSduiEmphasisTileIarcRatingIcon
local FFlagLuaAppNonSduiStandardTileIarcRatingIcon = require(Parent.SharedFlags).FFlagLuaAppNonSduiStandardTileIarcRatingIcon
local Module = {
	new = function(UniverseId, PlaceId, Name)
		-- upvalues: TrimFunction (copy)
		return {
			universeId = UniverseId,
			placeId = PlaceId,
			name = TrimFunction(Name)
		}
	end,
	_fromSharedJson = function(NewResult, p1)
		-- upvalues: FFlagLuaAppNonSduiEmphasisTileIarcRatingIcon (copy), FFlagLuaAppNonSduiStandardTileIarcRatingIcon (copy)
		NewResult.ageRecommendationDisplayName = p1.ageRecommendationDisplayName
		NewResult.minimumAge = p1.minimumAge
		NewResult.contentMaturity = p1.contentMaturity
		NewResult.playerCount = p1.playerCount
		NewResult.primaryWideAssetId = if p1.primaryMediaAsset and p1.primaryMediaAsset.wideImageAssetId then tostring(p1.primaryMediaAsset.wideImageAssetId) else nil
		NewResult.primaryWideListId = if p1.primaryMediaAsset and p1.primaryMediaAsset.wideImageListId then tostring(p1.primaryMediaAsset.wideImageListId) else nil
		NewResult.totalDownVotes = p1.totalDownVotes
		NewResult.totalUpVotes = p1.totalUpVotes
		NewResult.defaultLayoutData = p1.defaultLayoutData
		NewResult.layoutDataBySort = p1.layoutDataBySort
		
		if FFlagLuaAppNonSduiEmphasisTileIarcRatingIcon or FFlagLuaAppNonSduiStandardTileIarcRatingIcon then
			NewResult.ratingAuthority = p1.ratingAuthority
			NewResult.ageRatingDisplayText = p1.ageRatingDisplayText
			NewResult.ratingMinimizedIconContentId = p1.ratingMinimizedIconContentId
			NewResult.ratingMinimizedIconAspectRatio = p1.ratingMinimizedIconAspectRatio
			NewResult.ratingFullIconContentId = p1.ratingFullIconContentId
			NewResult.ratingFullIconAspectRatio = p1.ratingFullIconAspectRatio
		end
	end
}

function Module.mock()
	-- upvalues: Module (copy)
	local _149757 = Module.new("149757", "10395446", "test")
	Module._fromSharedJson(_149757, {
		ageRecommendationDisplayName = "Ages 13+",
		minimumAge = 13,
		contentMaturity = "moderate",
		playerCount = 5,
		totalDownVotes = 2564,
		totalUpVotes = 10970,
		primaryMediaAsset = { wideImageAssetId = "12046435434" }
	})
	_149757.creatorId = "22915773"
	_149757.creatorName = "Jaegerblox"
	_149757.defaultLayoutData = {}
	_149757.friendActivityTitle = "Friend Activity"
	_149757.friendVisitedString = "1 Friend visited"
	_149757.friendVisits = { { userId = "1894536079" } }
	_149757.layoutDataBySort = {}
	
	return _149757
end

function Module.fromGamesApi(p1)
	-- upvalues: ResultModule (copy), Module (copy)
	if type(p1.universeId) ~= "number" and type(p1.universeId) ~= "string" then
		return ResultModule.error("GameInfoModel.fromGamesApi expects universeId to be a number or a string")
	elseif type(p1.placeId) ~= "number" and type(p1.placeId) ~= "string" then
		return ResultModule.error("GameInfoModel.fromGamesApi expects placeId to be a number or a string")
	elseif type(p1.creatorId) == "number" or type(p1.creatorId) == "string" then
		local NewModule = Module.new(tostring(p1.universeId), tostring(p1.placeId), p1.name)
		Module._fromSharedJson(NewModule, p1)
		NewModule.creatorId = tostring(p1.creatorId)
		NewModule.creatorName = p1.creatorName
		
		return ResultModule.success(NewModule)
	else
		return ResultModule.error("GameInfoModel.fromGamesApi expects creatorId to be a number or a string")
	end
end

function Module.fromExperienceApi(p1)
	-- upvalues: ResultModule (copy), Module (copy)
	if type(p1.universeId) ~= "number" and type(p1.universeId) ~= "string" then
		return ResultModule.error("Game.fromJsonData expects universeId to be a number or a string")
	elseif type(p1.rootPlaceId) == "number" or type(p1.rootPlaceId) == "string" then
		local NewModule = Module.new(tostring(p1.universeId), tostring(p1.rootPlaceId), p1.name)
		Module._fromSharedJson(NewModule, p1)
		
		return ResultModule.success(NewModule)
	else
		return ResultModule.error("Game.fromJsonData expects placeId to be a number or a string")
	end
end

function Module.fromOmniApi(p1)
	-- upvalues: ResultModule (copy), Module (copy)
	if type(p1.universeId) ~= "number" and type(p1.universeId) ~= "string" then
		return ResultModule.error("DiscoveryGame.fromJsonData expects universeId to be a number or a string")
	elseif type(p1.rootPlaceId) == "number" or type(p1.rootPlaceId) == "string" then
		local NewModule = Module.new(tostring(p1.universeId), tostring(p1.rootPlaceId), p1.name)
		Module._fromSharedJson(NewModule, p1)
		NewModule.friendActivityTitle = p1.friendActivityTitle
		NewModule.friendVisitedString = p1.friendVisitedString
		NewModule.friendVisits = p1.friendVisits
		NewModule.navigationUniverseId = if p1.navigationUid then tostring(p1.navigationUid) else nil
		
		return ResultModule.success(NewModule)
	else
		return ResultModule.error("DiscoveryGame.fromJsonData expects rootPlaceId to be a number or a string")
	end
end

function Module.fromOmniAutocompleteApi(p1)
	-- upvalues: ResultModule (copy), Module (copy)
	if type(p1.universeId) ~= "number" and type(p1.universeId) ~= "string" then
		return ResultModule.error("GameInfoModel.fromOmniAutocompleteApi expects universeId to be a number or a string")
	elseif type(p1.rootPlaceId) == "number" or type(p1.rootPlaceId) == "string" then
		local NewModule = Module.new(tostring(p1.universeId), tostring(p1.rootPlaceId), p1.name)
		Module._fromSharedJson(NewModule, p1)
		
		return ResultModule.success(NewModule)
	else
		return ResultModule.error("GameInfoModel.fromOmniAutocompleteApi expects placeId to be a number or a string")
	end
end

function Module.fromSearchApi(p1)
	-- upvalues: ResultModule (copy), Module (copy)
	if type(p1.universeId) ~= "number" and type(p1.universeId) ~= "string" then
		return ResultModule.error("GameInfoModel.fromSearchApi expects universeId to be a number or a string")
	elseif type(p1.rootPlaceId) ~= "number" and type(p1.rootPlaceId) ~= "string" then
		return ResultModule.error("GameInfoModel.fromSearchApi expects rootPlaceId to be a number or a string")
	elseif type(p1.creatorId) == "number" or type(p1.creatorId) == "string" then
		local NewModule = Module.new(tostring(p1.universeId), tostring(p1.rootPlaceId), p1.name)
		Module._fromSharedJson(NewModule, p1)
		NewModule.creatorId = tostring(p1.creatorId)
		NewModule.creatorName = p1.creatorName
		
		return ResultModule.success(NewModule)
	else
		return ResultModule.error("GameInfoModel.fromSearchApi expects creatorId to be a number or a string")
	end
end

if FFlagEnableTopSongsSort then
	function Module.fromMusicDiscoveryApi(p1)
		-- upvalues: ResultModule (copy), Module (copy)
		if type(p1.universeId) ~= "number" and type(p1.universeId) ~= "string" then
			return ResultModule.error("GameInfoModel.fromMusicDiscoveryApi expects universeId to be a number or a string")
		elseif type(p1.rootPlaceId) == "number" or type(p1.rootPlaceId) == "string" then
			local NewModule = Module.new(tostring(p1.universeId), tostring(p1.rootPlaceId), p1.name)
			NewModule.playerCount = p1.playerCount
			NewModule.totalDownVotes = p1.downVotes
			NewModule.totalUpVotes = p1.upVotes
			
			return ResultModule.success(NewModule)
		else
			return ResultModule.error("GameInfoModel.fromMusicDiscoveryApi expects rootPlaceId to be a number or a string")
		end
	end
end
return Module