-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Parent = script:FindFirstAncestor("DataHydration").Parent
local Url = require(Parent.Http).Url
local HttpClientModule = require(Parent.HttpClient)
local FetchFunction = HttpClientModule.fetch
local AsPromiseFunction = HttpClientModule.asPromise
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local IXPServiceWrapper = require(Parent.IxpServiceWrapper).IXPServiceWrapper
local AppUserLayers = require(Parent.ExperimentLayers).AppUserLayers
local GameIconConstantsModule = require(script.Parent.GameIconConstants)
local SizeStringFunction = GameIconConstantsModule.sizeString
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagGetGameIconsFromThumbnailsDeliveryApiIxp = SharedFlagsModule.FFlagGetGameIconsFromThumbnailsDeliveryApiIxp
local FFlagForceGetGameIconsFromThumbnailsDeliveryApi = SharedFlagsModule.FFlagForceGetGameIconsFromThumbnailsDeliveryApi
local FIntGameIconSmallSizePx = GameIconConstantsModule.FIntGameIconSmallSizePx

local function resolveThumbnailHost()
	-- upvalues: FFlagForceGetGameIconsFromThumbnailsDeliveryApi (copy), Url (copy), FFlagGetGameIconsFromThumbnailsDeliveryApiIxp (copy), IXPServiceWrapper (copy), AppUserLayers (copy)
	if FFlagForceGetGameIconsFromThumbnailsDeliveryApi then
		return Url.THUMBNAILSDELIVERY_URL
	end
	if FFlagGetGameIconsFromThumbnailsDeliveryApiIxp then
		local LayerData = IXPServiceWrapper:GetLayerData(AppUserLayers.ServeThumbnailsFromEdge)
		
		if LayerData and LayerData.get_gamesicons_from_edge then
			return Url.THUMBNAILSDELIVERY_URL
		end
	end
	return Url.THUMBNAILS_URL
end

return function(List, p1, p2)
	-- upvalues: UrlBuilder (copy), FFlagForceGetGameIconsFromThumbnailsDeliveryApi (copy), Url (copy), FFlagGetGameIconsFromThumbnailsDeliveryApiIxp (copy), IXPServiceWrapper (copy), AppUserLayers (copy), SizeStringFunction (copy), FIntGameIconSmallSizePx (copy), FetchFunction (copy), AsPromiseFunction (copy)
	local p3 = p2 or {}
	local AddQueryStringFunction = UrlBuilder.addQueryString
	local FormatFunction = string.format
	local Str = "%sv1/games/icons"
	local ThumbnailsdeliveryUrl = nil
	
	if FFlagForceGetGameIconsFromThumbnailsDeliveryApi then
		ThumbnailsdeliveryUrl = Url.THUMBNAILSDELIVERY_URL
	else
		local Flag = false
		
		if FFlagGetGameIconsFromThumbnailsDeliveryApiIxp then
			local LayerData = IXPServiceWrapper:GetLayerData(AppUserLayers.ServeThumbnailsFromEdge)
			
			if LayerData and LayerData.get_gamesicons_from_edge then
				ThumbnailsdeliveryUrl = Url.THUMBNAILSDELIVERY_URL
			else
				Flag = true
			end
		else
			Flag = true
		end
		if Flag then
			ThumbnailsdeliveryUrl = Url.THUMBNAILS_URL
		end
	end
	return AsPromiseFunction((FetchFunction({
		method = "GET",
		analyticsKey = "games-icons.get",
		network = p3.network,
		url = AddQueryStringFunction(FormatFunction(Str, ThumbnailsdeliveryUrl), {
			format = "png",
			universeIds = table.concat(List, ","),
			size = p1 or SizeStringFunction(FIntGameIconSmallSizePx)
		}),
		decode = function(p4)
			return p4.data or {}
		end
	})))
end