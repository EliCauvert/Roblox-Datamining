-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local ContentProvider = game:GetService("ContentProvider")
local Parent = script:FindFirstAncestor("GameJoinCard").Parent
local DataHydrationModule = require(Parent.DataHydration)
local DataStatus = DataHydrationModule.DataStatus
local GetGameMediaStoreFunction = DataHydrationModule.Game.getGameMediaStore
local GameMediaImageType = require(Parent.DiscoveryTypes).GameMediaImageType
local SignalsModule = require(Parent.Signals)
local FoundationModule = require(Parent.Foundation)
local GetRbxThumbFunction = FoundationModule.Utility.getRbxThumb
local ThumbnailType = FoundationModule.Enums.ThumbnailType
local ThumbnailSize = FoundationModule.Enums.ThumbnailSize
local BannerImageConstantsModule = require(script.Parent.BannerImageConstants)
local FFlagMobileGameJoinCardThumbnailModule = require(script.Parent.Flags.FFlagMobileGameJoinCardThumbnail)

local function preloadFirstImage(DataResult)
	-- upvalues: GameMediaImageType (copy), BannerImageConstantsModule (copy), ContentProvider (copy)
	if not DataResult then return end
	for _, Value in DataResult do
		if Value.assetTypeId == GameMediaImageType.Image and Value.imageId then
			local Formatted = string.format("rbxthumb://type=Asset&id=%s&w=%d&h=%d", tostring(Value.imageId), BannerImageConstantsModule.DEFAULT_BANNER_WIDTH, BannerImageConstantsModule.DEFAULT_BANNER_HEIGHT)
			task.spawn(function()
				-- upvalues: ContentProvider (upval), Formatted (copy)
				pcall(function()
					-- upvalues: ContentProvider (upval), Formatted (upval)
					ContentProvider:PreloadAsync({ Formatted })
				end)
			end)
			break
		end
	end
end

local function prefetchUniverseMedia(p1)
	-- upvalues: GetGameMediaStoreFunction (copy), DataStatus (copy), preloadFirstImage (copy), SignalsModule (copy)
	local AndFetchGameMedia = GetGameMediaStoreFunction(false).getAndFetchGameMedia(p1)
	local StatusResult = AndFetchGameMedia.status(false)
	
	if StatusResult == DataStatus.NotReady then
		local Callback = nil
		Callback = SignalsModule.createEffect(function(p2)
			-- upvalues: AndFetchGameMedia (copy), DataStatus (upval), Callback (ref), preloadFirstImage (upval)
			local StatusResult = AndFetchGameMedia.status(p2)
			
			if StatusResult == DataStatus.NotReady then return end
			if Callback then
				Callback()
				Callback = nil
			end
			if StatusResult == DataStatus.Ready then
				preloadFirstImage(AndFetchGameMedia.data(false))
			end
		end)
		
		return
	end
	if StatusResult == DataStatus.Ready then
		preloadFirstImage(AndFetchGameMedia.data(false))
	end
end

local function preloadGameThumbnail(p1, p2)
	-- upvalues: ContentProvider (copy), GetRbxThumbFunction (copy), ThumbnailType (copy), ThumbnailSize (copy)
	local p3 = p2 or ContentProvider
	local RbxThumb = GetRbxThumbFunction(ThumbnailType.GameIcon, p1, ThumbnailSize.Medium)
	task.spawn(function()
		-- upvalues: p3 (copy), RbxThumb (copy)
		pcall(function()
			-- upvalues: p3 (upval), RbxThumb (upval)
			p3:PreloadAsync({ RbxThumb })
		end)
	end)
end

return function(List, p1)
	-- upvalues: FFlagMobileGameJoinCardThumbnailModule (copy), ContentProvider (copy), GetRbxThumbFunction (copy), ThumbnailType (copy), ThumbnailSize (copy), prefetchUniverseMedia (copy)
	if not List then return end
	for _, Value in List do
		if Value.universeId and Value.universeId ~= "" then
			if FFlagMobileGameJoinCardThumbnailModule then
				local p2 = p1 or ContentProvider
				local RbxThumb = GetRbxThumbFunction(ThumbnailType.GameIcon, tostring(Value.universeId), ThumbnailSize.Medium)
				task.spawn(function()
					-- upvalues: p2 (copy), RbxThumb (copy)
					pcall(function()
						-- upvalues: p2 (upval), RbxThumb (upval)
						p2:PreloadAsync({ RbxThumb })
					end)
				end)
			end
			prefetchUniverseMedia((tostring(Value.universeId)))
		end
	end
end