-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local TopicContentsRodux = script:FindFirstAncestor("TopicContentsRodux")
local TopicContentsEntryModelModule = require(TopicContentsRodux.TopicContentsEntryModel)
local Parent = TopicContentsRodux.Parent
local DiscoveryTypesModule = require(Parent.DiscoveryTypes)
local OmniRecommendationsContentType = DiscoveryTypesModule.OmniRecommendationsContentType
local GameCollectionItemType = DiscoveryTypesModule.GameCollectionItemTypes.GameCollectionItemType
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local FFlagLuaAppEnableNxMRoduxApportioning = require(Parent.SharedFlags).FFlagLuaAppEnableNxMRoduxApportioning
local FFlagLuaAppEnableOneByTwoTileFunnelTelemetry = require(Parent.SharedFlags).FFlagLuaAppEnableOneByTwoTileFunnelTelemetry
local FFlagLuaAppEnableFlexibleFeatureTileVariants = require(Parent.SharedFlags).FFlagLuaAppEnableFlexibleFeatureTileVariants
local FFlagLuaAppDropUnsupportedTwoByOneAdLinks = require(Parent.SharedFlags).FFlagLuaAppDropUnsupportedTwoByOneAdLinks
local Module = {
	new = function()
		return {
			entries = {},
			rowsRequested = 0,
			hasMoreRows = false,
			nextPageExclusiveStartId = 0,
			updatedTimestamp = nil,
			nextPageToken = ""
		}
	end
}

function Module.mock()
	-- upvalues: Module (copy), TopicContentsEntryModelModule (copy)
	local NewModule = Module.new()
	NewModule.entries = { TopicContentsEntryModelModule.mock() }
	NewModule.rowsRequested = 1
	NewModule.hasMoreRows = false
	NewModule.nextPageExclusiveStartId = 0
	NewModule.updatedTimestamp = nil
	NewModule.nextPageToken = ""
	
	return NewModule
end

function Module.fromData(p1)
	return {
		entries = p1.entries,
		rowsRequested = p1.rowsRequested,
		hasMoreRows = p1.hasMoreRows,
		nextPageExclusiveStartId = p1.nextPageExclusiveStartId,
		updatedTimestamp = p1.updatedTimestamp,
		nextPageToken = if p1.nextPageToken then p1.nextPageToken else ""
	}
end

function Module.fromContentList(List, Callback, Callback1, UpdatedTimestamp, p1)
	-- upvalues: Module (copy), TopicContentsEntryModelModule (copy), FFlagLuaAppEnableOneByTwoTileFunnelTelemetry (copy), FFlagLuaAppEnableNxMRoduxApportioning (copy), GameCollectionItemType (copy), DiscoveryEventErrorLogger (copy), OmniRecommendationsContentType (copy), FFlagLuaAppDropUnsupportedTwoByOneAdLinks (copy), FFlagLuaAppEnableFlexibleFeatureTileVariants (copy)
	local NewModule = Module.new()
	NewModule.updatedTimestamp = UpdatedTimestamp
	NewModule.entries = {}
	NewModule.hasMoreRows = false
	
	if List then
		for _, Value in ipairs(List) do
			if NewModule.hasMoreRows then
				return NewModule
			end
			TopicContentsEntryModelModule.fromOmniRecommendations(Value, if FFlagLuaAppEnableOneByTwoTileFunnelTelemetry then p1 else nil):match(function(p2)
				-- upvalues: FFlagLuaAppEnableNxMRoduxApportioning (upval), GameCollectionItemType (upval), DiscoveryEventErrorLogger (upval), OmniRecommendationsContentType (upval), FFlagLuaAppDropUnsupportedTwoByOneAdLinks (upval), FFlagLuaAppEnableFlexibleFeatureTileVariants (upval), NewModule (copy), Value (copy), Callback (copy), Callback1 (copy)
				if FFlagLuaAppEnableNxMRoduxApportioning and p2.componentType == GameCollectionItemType.OneByTwoTile and (not p2.primaryVideoAssetId or not p2.primaryImageAssetId) then
					DiscoveryEventErrorLogger.reportError("TopicContentsModel_OneByTwoTileMissingAssets", "OneByTwoTile entry dropped: missing primaryVideoAssetId or primaryImageAssetId", {
						contentType = tostring(p2.contentType),
						hasVideo = p2.primaryVideoAssetId ~= nil,
						hasImage = p2.primaryImageAssetId ~= nil
					})
					
					return
				end
				if FFlagLuaAppEnableNxMRoduxApportioning and p2.contentType == OmniRecommendationsContentType.AdLink then
					if not p2.clickoutUrl or p2.clickoutUrl == "" then
						DiscoveryEventErrorLogger.reportError("TopicContentsModel_AdLinkMissingClickoutUrl", "AdLink entry dropped: missing clickoutUrl")
						
						return
					end
					if FFlagLuaAppDropUnsupportedTwoByOneAdLinks and not FFlagLuaAppEnableFlexibleFeatureTileVariants and p2.componentType == GameCollectionItemType.TwoByOneTile then
						DiscoveryEventErrorLogger.reportError("TopicContentsModel_TwoByOneAdLinkUnsupported", "AdLink entry dropped: this client can't render 2x1 AdLinks")
						
						return
					end
					if p2.universeId ~= nil then
						DiscoveryEventErrorLogger.reportError("TopicContentsModel_AdLinkUnexpectedUniverseId", "AdLink entry unexpectedly has universe ID")
					end
					table.insert(NewModule.entries, p2)
				else
					local CallbackResult = Callback(Value.contentType)
					
					if CallbackResult ~= nil then
						local CallbackResult1 = Callback1(p2, CallbackResult)
						
						if CallbackResult1 ~= nil then
							table.insert(NewModule.entries, CallbackResult1)
							
							return
						end
						NewModule.hasMoreRows = true
					end
				end
			end):matchError(function(p2)
				warn(p2)
			end)
		end
	end
	return NewModule
end

return Module