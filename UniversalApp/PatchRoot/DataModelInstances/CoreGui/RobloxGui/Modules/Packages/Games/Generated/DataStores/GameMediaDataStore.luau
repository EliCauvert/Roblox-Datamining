local Games = script:FindFirstAncestor("Games")
local Parent = Games.Parent
local GamesRequestsModule = require(Games.Generated.GamesRequests)
local GameMediaModule = require(Games.StoreExtensions.GameMedia)

local function _(p1, p2)
	return if type(p1) == "table" then p1[p2] else nil
end

local _ = function(p1)
	return if type(p1) == "number" or type(p1) == "string" then p1 else nil
end

local _ = function(p1)
	return if type(p1) == "number" then p1 else nil
end

local _ = function(p1)
	return if type(p1) == "string" then p1 else nil
end

local function copyObject2(p1)
	if type(p1) ~= "table" then
		return nil
	end
	local ImageId = p1.imageId
	local ImageId1 = if type(ImageId) == "number" or type(ImageId) == "string" then ImageId else nil
	
	if p1.imageId ~= nil and ImageId1 == nil then
		return nil
	end
	local AssetTypeId = p1.assetTypeId
	local AssetTypeId1 = if type(AssetTypeId) == "number" then AssetTypeId else nil
	
	if p1.assetTypeId ~= nil and AssetTypeId1 == nil then
		return nil
	end
	local VideoId = p1.videoId
	local VideoId1 = if type(VideoId) == "number" or type(VideoId) == "string" then VideoId else nil
	
	if p1.videoId ~= nil and VideoId1 == nil then
		return nil
	end
	local VideoHash = p1.videoHash
	local VideoHash1 = if type(VideoHash) == "string" then VideoHash else nil
	
	if p1.videoHash == nil or VideoHash1 ~= nil then
		local VideoTitle = p1.videoTitle
		local VideoTitle1 = if type(VideoTitle) == "string" then VideoTitle else nil
		
		return if p1.videoTitle == nil or VideoTitle1 ~= nil then {
			imageId = ImageId1,
			assetTypeId = AssetTypeId1,
			videoId = VideoId1,
			videoHash = VideoHash1,
			videoTitle = VideoTitle1
		} else nil
	else
		return nil
	end
end

local function copyList4(List)
	-- upvalues: copyObject2 (copy)
	if type(List) ~= "table" then
		return nil
	end
	local List1 = {}
	
	for _, value in List do
		local CopyObjectResult = copyObject2(value)
		
		if CopyObjectResult ~= nil then
			table.insert(List1, CopyObjectResult)
		end
	end
	return List1
end

local function keepEntries(List, Callback)
	if List == nil then
		return nil
	end
	local List1 = {}
	
	for _, value in List do
		if Callback(value) then
			table.insert(List1, value)
		end
	end
	return List1
end

local _ = function(p1, p2)
	-- upvalues: keepEntries (copy), copyList4 (copy)
	return {
		items = keepEntries(copyList4(if type(p1) == "table" then p1.data else nil), p2)
	}
end

local function passBody(p1)
	return p1
end

local function fetchData(UniverseId, KeepItems)
	-- upvalues: GamesRequestsModule (copy), passBody (copy), keepEntries (copy), copyList4 (copy)
	return (GamesRequestsModule.GetGameMedia({ universeId = UniverseId }, passBody):andThen(function(Result)
		-- upvalues: GamesRequestsModule (upval), KeepItems (copy), keepEntries (upval), copyList4 (upval)
		if not Result then
			error({
				errorType = "FetchGameMediaResponseError",
				errorMessage = "Missing response body"
			})
		end
		local CheckGetGameMediaResult, CheckGetGameMediaResult2 = GamesRequestsModule.checkGetGameMedia(Result)
		
		if not CheckGetGameMediaResult then
			error({
				errorType = "FetchGameMediaResponseInvalidInterface",
				errorMessage = CheckGetGameMediaResult2 or ""
			})
		end
		return {
			items = keepEntries(copyList4(if type(Result) == "table" then Result.data else nil), KeepItems)
		}
	end))
end

local function logError(p1)
	-- upvalues: Parent (copy)
	local DiscoveryEventErrorAnalyticsModule = require(Parent.DiscoveryAnalytics.Telemetry.DiscoveryEventErrorAnalytics)
	
	if type(p1) ~= "table" then
		DiscoveryEventErrorAnalyticsModule.reportError("FetchGameMediaError", (tostring(p1)))
		
		return
	end
	local ErrorType = p1.errorType
	local ErrorMessage = p1.errorMessage
	
	if type(ErrorType) == "string" and type(ErrorMessage) == "string" then
		DiscoveryEventErrorAnalyticsModule.reportError(ErrorType, ErrorMessage, p1.customFields)
		
		return
	else
		DiscoveryEventErrorAnalyticsModule.reportError("FetchGameMediaError", (tostring(p1)))
	end
end

local CreateEntityStoreModule = require(Parent.Data.createEntityStore)

return require(Parent.Host.hostScoped)("Games.GameMedia", function(p1)
	-- upvalues: GameMediaModule (copy), logError (copy), fetchData (copy), CreateEntityStoreModule (copy)
	local NewGameMedia = GameMediaModule.create(p1)
	
	return (CreateEntityStoreModule(p1, {
		name = "Games.GameMedia",
		resolver = {
			canMultiGet = false,
			shouldReplaceItems = true,
			logError = logError
		},
		fetchData = function(UniverseId)
			-- upvalues: fetchData (upval), NewGameMedia (copy)
			return (fetchData(UniverseId, NewGameMedia.keepItems))
		end
	}))
end)