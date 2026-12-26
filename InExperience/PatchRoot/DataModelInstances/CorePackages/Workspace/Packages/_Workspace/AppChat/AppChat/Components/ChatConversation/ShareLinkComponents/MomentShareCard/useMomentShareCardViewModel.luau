-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.3ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local _ = require(Parent.MomentsTypes)
local RoactUtilsModule = require(Parent.RoactUtils)
local UserProfilesModule = require(Parent.UserProfiles)
local _ = require(script.Parent.MomentShareCardView)
local MomentDetailsStatusModule = require(script.Parent.MomentDetailsStatus)
local BuildMomentShareCardMediaModule = require(script.Parent.buildMomentShareCardMedia)
local GetMomentShareCardCornerRadiiModule = require(script.Parent.getMomentShareCardCornerRadii)
local ResolveMomentShareCardMetadataTextModule = require(script.Parent.resolveMomentShareCardMetadataText)
local UseExperienceNameModule = require(script.Parent.useExperienceName)
local UseIsMomentsViewingEligibleModule = require(script.Parent.useIsMomentsViewingEligible)
local UseMomentDetailsModule = require(script.Parent.useMomentDetails)
local UseMomentShareCardVideoFrameModule = require(script.Parent.useMomentShareCardVideoFrame)
local ConstantsModule = require(AppChat.Constants)
local FFlagAppChatMomentShareCardLoadingSkeletonsModule = require(AppChat.Flags.FFlagAppChatMomentShareCardLoadingSkeletons)
local FFlagAppChatMomentShareCardEdgeCasesModule = require(AppChat.Flags.FFlagAppChatMomentShareCardEdgeCases)
local FFlagAppChatUseUserProfileHydrationModule = require(AppChat.Flags.FFlagAppChatUseUserProfileHydration)
local UseProfileNameModule = require(AppChat.Hooks.useProfileName)
local DataStatus = require(Parent.DataHydration).DataStatus
local UseScaledValueFunction = FoundationModule.Hooks.useScaledValue
local UseAssetFetchStatusFunction = RoactUtilsModule.Hooks.useAssetFetchStatus
local UseTokensFunction = FoundationModule.Hooks.useTokens

return function(Frame)
	-- upvalues: UseMomentDetailsModule (copy), UseScaledValueFunction (copy), ConstantsModule (copy), UseTokensFunction (copy), FFlagAppChatMomentShareCardEdgeCasesModule (copy), UseIsMomentsViewingEligibleModule (copy), FFlagAppChatUseUserProfileHydrationModule (copy), UseProfileNameModule (copy), UserProfilesModule (copy), ResolveMomentShareCardMetadataTextModule (copy), UseExperienceNameModule (copy), MomentDetailsStatusModule (copy), DataStatus (copy), FFlagAppChatMomentShareCardLoadingSkeletonsModule (copy), ReactModule (copy), BuildMomentShareCardMediaModule (copy), UseMomentShareCardVideoFrameModule (copy), UseAssetFetchStatusFunction (copy), GetMomentShareCardCornerRadiiModule (copy)
	local UseMomentDetailsModuleResult = UseMomentDetailsModule(Frame.momentId, Frame.targetIdType)
	local Status = UseMomentDetailsModuleResult.status
	local UseScaledValueResult = UseScaledValueFunction(ConstantsModule.GameCard.THUMBNAIL_WIDTH)
	local UseTokensResult = UseTokensFunction()
	local NoFFlagAppChatMomentShareCardEdgeCasesModule = not FFlagAppChatMomentShareCardEdgeCasesModule or UseIsMomentsViewingEligibleModule()
	local NoNoFFlagAppChatMomentShareCardEdgeCasesModule: boolean = FFlagAppChatMomentShareCardEdgeCasesModule and not NoFFlagAppChatMomentShareCardEdgeCasesModule
	local CreatorId = UseMomentDetailsModuleResult.creatorId
	local UseUserProfilesFetchResult = nil
	local v1 = nil
	
	if FFlagAppChatUseUserProfileHydrationModule then
		v1 = UseProfileNameModule(if CreatorId then tostring(CreatorId) else nil)
	else
		UseUserProfilesFetchResult = UserProfilesModule.Hooks.useUserProfilesFetch({
			userIds = if CreatorId then { (tostring(CreatorId)) } else {},
			query = UserProfilesModule.Queries.userProfilesCombinedNameAndUsernameByUserIds
		})
	end
	local Username = if FFlagAppChatUseUserProfileHydrationModule then v1.username elseif CreatorId and UseUserProfilesFetchResult.data then UserProfilesModule.Selectors.getUsernameFromId(UseUserProfilesFetchResult.data, CreatorId) else nil
	local ResolveMomentShareCardMetadataTextModuleResult = ResolveMomentShareCardMetadataTextModule(UseMomentDetailsModuleResult.description, nil, nil)
	local ResolveMomentShareCardMetadataTextModuleResult1 = ResolveMomentShareCardMetadataTextModule(nil, UseMomentDetailsModuleResult.experienceName, nil)
	local UseExperienceNameModuleResult = UseExperienceNameModule(UseMomentDetailsModuleResult.universeId, ResolveMomentShareCardMetadataTextModuleResult == nil and ResolveMomentShareCardMetadataTextModuleResult1 == nil)
	local ResolveMomentShareCardMetadataTextModuleResult2 = ResolveMomentShareCardMetadataTextModule(ResolveMomentShareCardMetadataTextModuleResult, ResolveMomentShareCardMetadataTextModuleResult1, UseExperienceNameModuleResult.name)
	local IsStatusMatch = Status == MomentDetailsStatusModule.Loading
	local IsStatusMatch1: boolean = if FFlagAppChatUseUserProfileHydrationModule then CreatorId ~= nil and v1.status == DataStatus.NotReady else CreatorId ~= nil and (UseUserProfilesFetchResult.loading == true or UseUserProfilesFetchResult.isRetrying == true)
	local IsStatusMatch2: boolean = FFlagAppChatMomentShareCardLoadingSkeletonsModule and (Username == nil and (IsStatusMatch or IsStatusMatch1))
	local IsStatusMatch3 = FFlagAppChatMomentShareCardLoadingSkeletonsModule and (ResolveMomentShareCardMetadataTextModuleResult2 == nil and (IsStatusMatch or UseExperienceNameModuleResult.isLoading))
	local AssetId = UseMomentDetailsModuleResult.assetId
	local CaptureType = UseMomentDetailsModuleResult.captureType
	local AssetAccessContext = UseMomentDetailsModuleResult.assetAccessContext
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: NoNoFFlagAppChatMomentShareCardEdgeCasesModule (copy), Status (copy), MomentDetailsStatusModule (upval), BuildMomentShareCardMediaModule (upval), AssetId (copy), CaptureType (copy), AssetAccessContext (copy)
		if NoNoFFlagAppChatMomentShareCardEdgeCasesModule or Status ~= MomentDetailsStatusModule.Ready then
			return nil
		else
			return BuildMomentShareCardMediaModule({
				assetId = AssetId,
				captureType = CaptureType,
				assetAccessContext = AssetAccessContext
			})
		end
	end, {
		NoNoFFlagAppChatMomentShareCardEdgeCasesModule,
		Status,
		AssetId,
		CaptureType,
		AssetAccessContext
	})
	local IsCaptureTypeMatch: boolean = UseMemoResult ~= nil and UseMemoResult.captureType == Enum.CaptureType.Video
	local UseMomentShareCardVideoFrameModuleResult = UseMomentShareCardVideoFrameModule(if UseMemoResult == nil or UseMemoResult.captureType ~= Enum.CaptureType.Video then nil else UseMemoResult.content)
	local UseMomentShareCardVideoFrameModuleResult1 = if UseMemoResult == nil then nil elseif IsCaptureTypeMatch then UseMomentShareCardVideoFrameModuleResult else UseMemoResult.posterContent
	local IsUseAssetFetchStatusResultMatch = UseAssetFetchStatusFunction(if IsCaptureTypeMatch or UseMomentShareCardVideoFrameModuleResult1 == nil then nil else UseMomentShareCardVideoFrameModuleResult1.Uri) == Enum.AssetFetchStatus.Success
	local HasUseMomentShareCardVideoFrameModuleResult: boolean = if IsCaptureTypeMatch then UseMomentShareCardVideoFrameModuleResult ~= nil else IsUseAssetFetchStatusResultMatch
	local Size500 = UseTokensResult.Size.Size_500
	local OpenMomentsDeepLinkFunction = Frame.openMomentsDeepLink
	
	return {
		status = if NoNoFFlagAppChatMomentShareCardEdgeCasesModule then MomentDetailsStatusModule.Locked else UseMomentDetailsModuleResult.status,
		mediaSize = UseScaledValueResult,
		hasMedia = not NoNoFFlagAppChatMomentShareCardEdgeCasesModule and (Status == MomentDetailsStatusModule.Loading or UseMemoResult ~= nil),
		isVideo = IsCaptureTypeMatch,
		playIconStyle = UseTokensResult.Color.Content.Emphasis,
		posterContent = UseMomentShareCardVideoFrameModuleResult1,
		isPosterLoaded = HasUseMomentShareCardVideoFrameModuleResult,
		cornerRadii = ReactModule.useMemo(function()
			-- upvalues: GetMomentShareCardCornerRadiiModule (upval), Frame (copy), Size500 (copy)
			return GetMomentShareCardCornerRadiiModule(Frame.isStartOfGroup, Frame.isIncoming, Size500)
		end, { Frame.isStartOfGroup, Frame.isIncoming, Size500 }),
		username = Username,
		metadataText = ResolveMomentShareCardMetadataTextModuleResult2,
		isUsernameLoading = IsStatusMatch2,
		isMetadataLoading = IsStatusMatch3,
		onActivated = ReactModule.useCallback(function()
			-- upvalues: NoNoFFlagAppChatMomentShareCardEdgeCasesModule (copy), OpenMomentsDeepLinkFunction (copy), UseMomentDetailsModuleResult (copy), MomentDetailsStatusModule (upval), Frame (copy)
			if NoNoFFlagAppChatMomentShareCardEdgeCasesModule then return end
			if OpenMomentsDeepLinkFunction and UseMomentDetailsModuleResult.status == MomentDetailsStatusModule.Ready then
				OpenMomentsDeepLinkFunction(Frame.momentId, Frame.targetIdType)
			end
		end, {
			NoNoFFlagAppChatMomentShareCardEdgeCasesModule,
			OpenMomentsDeepLinkFunction,
			UseMomentDetailsModuleResult.status,
			Frame.momentId,
			Frame.targetIdType
		}),
		selectable = not NoNoFFlagAppChatMomentShareCardEdgeCasesModule and (Status == MomentDetailsStatusModule.Ready and OpenMomentsDeepLinkFunction ~= nil),
		LayoutOrder = Frame.LayoutOrder
	}
end