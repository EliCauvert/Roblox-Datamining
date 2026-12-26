-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local DataHydrationModule = require(Parent.DataHydration)
local MomentsTypesModule = require(Parent.MomentsTypes)
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local GetMomentDetailsStoreModule = require(AppChat.Stores.GetMomentDetailsStore)
local MomentDetailsStatusModule = require(script.Parent.MomentDetailsStatus)
local FFlagAppChatMomentShareCardEdgeCasesModule = require(AppChat.Flags.FFlagAppChatMomentShareCardEdgeCases)
local MomentStatus = MomentsTypesModule.Enums.MomentStatus
local Config = { metadata = {} }

return function(p1, p2)
	-- upvalues: GetMomentDetailsStoreModule (copy), ReactModule (copy), SignalsReactModule (copy), Config (copy), DataHydrationModule (copy), MomentDetailsStatusModule (copy), FFlagAppChatMomentShareCardEdgeCasesModule (copy), MomentStatus (copy)
	local MomentDetailsStoreModule = GetMomentDetailsStoreModule(false)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: MomentDetailsStoreModule (copy), p1 (copy), p2 (copy)
		return MomentDetailsStoreModule.getAndFetchMomentDetails(p1, p2)
	end, { MomentDetailsStoreModule, p1, p2 })
	local UseSignalStateResult = SignalsReactModule.useSignalState(UseMemoResult.data)
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(UseMemoResult.status)
	local UseSignalStateResult2 = UseSignalStateResult or Config
	local Metadata = UseSignalStateResult2.metadata
	local CreatorId = UseSignalStateResult2.creatorId
	local Description = Metadata.description
	local UniverseId = Metadata.universeId
	local ExperienceName = Metadata.experienceName
	local LikeCount = Metadata.likeCount
	local AssetId = UseSignalStateResult2.assetId
	local CaptureType = Metadata.captureType
	local AssetAccessContext = Metadata.assetAccessContext
	local IsModerated = UseSignalStateResult2.isModerated
	local Status = UseSignalStateResult2.status
	
	return ReactModule.useMemo(function()
		-- upvalues: UseSignalStateResult (copy), UseSignalStateResult1 (copy), DataHydrationModule (upval), MomentDetailsStatusModule (upval), FFlagAppChatMomentShareCardEdgeCasesModule (upval), IsModerated (copy), Status (copy), MomentStatus (upval), CreatorId (copy), Description (copy), UniverseId (copy), ExperienceName (copy), LikeCount (copy), AssetId (copy), CaptureType (copy), AssetAccessContext (copy)
		return if UseSignalStateResult == nil then if UseSignalStateResult1 == DataHydrationModule.DataStatus.Failed then { status = MomentDetailsStatusModule.Error } else { status = MomentDetailsStatusModule.Loading } elseif FFlagAppChatMomentShareCardEdgeCasesModule and (IsModerated == true or Status == MomentStatus.Deleted) then { status = MomentDetailsStatusModule.Unavailable } else {
			status = MomentDetailsStatusModule.Ready,
			creatorId = CreatorId,
			description = Description,
			universeId = UniverseId,
			experienceName = ExperienceName,
			likeCount = LikeCount,
			assetId = AssetId,
			captureType = CaptureType,
			assetAccessContext = AssetAccessContext
		}
	end, {
		UseSignalStateResult1, UseSignalStateResult ~= nil, CreatorId, Description,
		UniverseId, ExperienceName, LikeCount, AssetId, CaptureType,
		AssetAccessContext, IsModerated, Status
	})
end