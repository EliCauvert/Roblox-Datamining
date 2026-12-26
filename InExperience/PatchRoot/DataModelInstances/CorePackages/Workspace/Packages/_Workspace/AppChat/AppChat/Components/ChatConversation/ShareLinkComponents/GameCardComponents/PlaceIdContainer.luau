-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local FFlagLuaAppDefaultHttpRetry = require(Parent.SharedFlags).FFlagLuaAppDefaultHttpRetry
local CryoModule = require(Parent.Cryo)
local ReactModule = require(Parent.React)
local MemoFunction = ReactModule.memo
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local GetPlaceDetailsStoreFunction = require(Parent.DataHydration.PlaceDetails).getPlaceDetailsStore
local DataStatus = require(Parent.DataHydration).DataStatus
local Logger = require(Parent.Loggers).Logger
local PlaceIdContainer1 = Logger.new(Logger, "PlaceIdContainer")
local GameCardGroupableModule = require(script.Parent.GameCardGroupable)
local GameCardContainerModule = require(script.Parent.GameCardContainer)
local GameCardErrorModule = require(script.Parent.GameCardError)
local GameAssetCardModule = require(script.Parent.GameAssetCard)
local _ = require(AppChat.Components.ChatConversation.Grouping.MessageGroupShape)
local FFlagAppChatInvalidGameLinkCardModule = require(AppChat.Flags.FFlagAppChatInvalidGameLinkCard)
local HttpRequestModule = require(Parent.HttpRequest)
local Data = {
	networkImpl = HttpRequestModule.config({
		requestFunction = function(p1, p2, p3)
			-- upvalues: PlaceIdContainer1 (copy), HttpRequestModule (copy)
			PlaceIdContainer1:info("Fetching: {}", string.format("[ requestMethod = %q, url = %q ]", p2, p1))
			
			return HttpRequestModule.requestFunctions.HttpRbxApi(p1, p2, p3)
		end,
		maxRetryCount = if FFlagLuaAppDefaultHttpRetry then game:DefineFastInt("PlaceIdContainerHttpRetryCount", 4) else nil
	})
}

local function usePlaceUniverseId(PlaceId)
	-- upvalues: GetPlaceDetailsStoreFunction (copy), ReactModule (copy), UseSignalStateFunction (copy), DataStatus (copy)
	local PlaceDetailsStore = GetPlaceDetailsStoreFunction(false)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: PlaceDetailsStore (copy), PlaceId (copy)
		return PlaceDetailsStore.getAndFetchPlaceDetails(PlaceId)
	end, { PlaceDetailsStore, PlaceId })
	local UseSignalStateResult = UseSignalStateFunction(UseMemoResult.data)
	local UseSignalStateResult1 = UseSignalStateFunction(UseMemoResult.status)
	local UniverseId = if UseSignalStateResult then UseSignalStateResult.universeId else nil
	
	return UniverseId, UseSignalStateResult1 == DataStatus.Failed or UseSignalStateResult1 == DataStatus.Ready and UniverseId == nil
end

function PlaceIdContainer(p1)
	-- upvalues: CryoModule (copy), Data (copy), usePlaceUniverseId (copy), ReactModule (copy), GameAssetCardModule (copy), FFlagAppChatInvalidGameLinkCardModule (copy), GameCardErrorModule (copy), GameCardGroupableModule (copy), GameCardContainerModule (copy)
	local JoinResult = CryoModule.Dictionary.join(Data, p1)
	local UsePlaceUniverseIdResult, UsePlaceUniverseIdResult2 = usePlaceUniverseId(JoinResult.placeId)
	
	if not UsePlaceUniverseIdResult and JoinResult.groupShape then
		return ReactModule.createElement(GameAssetCardModule, {
			isLoading = true,
			isError = FFlagAppChatInvalidGameLinkCardModule and UsePlaceUniverseIdResult2,
			groupShape = JoinResult.groupShape,
			mediaRef = JoinResult.mediaRef
		})
	elseif UsePlaceUniverseIdResult then
		return ReactModule.createElement(GameCardContainerModule, CryoModule.Dictionary.join(JoinResult, { universeId = UsePlaceUniverseIdResult }))
	elseif FFlagAppChatInvalidGameLinkCardModule and UsePlaceUniverseIdResult2 then
		return ReactModule.createElement(GameCardErrorModule, {})
	else
		return ReactModule.createElement(GameCardGroupableModule, { isLoading = true, gameName = "", gameThumbnail = "" })
	end
end

return MemoFunction(PlaceIdContainer)