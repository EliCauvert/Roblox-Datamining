-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local HttpService = game:GetService("HttpService")
local FoundationModule = require(Parent.Foundation)
local GetRbxThumbFunction = FoundationModule.Utility.getRbxThumb
local ThumbnailType = FoundationModule.Enums.ThumbnailType

local function getMediaContentUri(AssetId, CaptureType, p1): string --[[ Line: 23 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: AppChat (copy)
	local AssetId1: string = `rbxassetid://{AssetId}`
	
	return if CaptureType == Enum.CaptureType.Video and p1 ~= nil then if require(AppChat.Flags.FFlagAppChatMomentShareCardPermissionContextFix) and game.GameId == 0 then `{AssetId1}&accessContext={p1}` else `{AssetId1}&accessContext={p1}&permissionContext=ignoreUniverse` else AssetId1
end

return function(p1)
	-- upvalues: HttpService (copy), GetRbxThumbFunction (copy), ThumbnailType (copy), AppChat (copy), getMediaContentUri (copy)
	local AssetId: number = p1.assetId
	local CaptureType = p1.captureType
	
	if AssetId == nil or CaptureType == nil then
		return nil
	else
		local AssetAccessContext = p1.assetAccessContext
		local v1 = if AssetAccessContext == nil or AssetAccessContext == "" then nil else HttpService:UrlEncode(AssetAccessContext)
		local Content1 = if AssetId > 0 then Content.fromUri(if v1 == nil then GetRbxThumbFunction(ThumbnailType.Asset, AssetId) else `{GetRbxThumbFunction(ThumbnailType.Asset, AssetId)}&accessContext={v1}`) else nil
		
		return {
			content = Content.fromUri(getMediaContentUri(AssetId, CaptureType, v1)),
			posterContent = Content1,
			captureType = CaptureType
		}
	end
end