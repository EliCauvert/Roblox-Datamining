-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.1ms ]]

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local CryoModule = require(Parent.Cryo)
local ReactModule = require(Parent.React)
local MomentsCommonModule = require(Parent.MomentsCommon)
local GetCreationFlowStoreModule = require(MomentsCreation.Stores.GetCreationFlowStore)
local MomentsDraftStorageModule = require(MomentsCreation.Storage.MomentsDraftStorage)
local FireAnalyticsEventModule = require(MomentsCreation.Analytics.fireAnalyticsEvent)
local MakeCreationEventFieldsModule = require(MomentsCreation.Analytics.makeCreationEventFields)
local CreationFlowStateModule = require(MomentsCreation.Enums.CreationFlowState)
local FailureReasonModule = require(MomentsCreation.Enums.FailureReason)
local _ = require(MomentsCreation.Types.CreationFlowTypes)
local FFlagMomentsCommentsCreatorControlModule = require(MomentsCreation.Flags.FFlagMomentsCommentsCreatorControl)
local FFlagMomentsTTSDraftRestoreModule = require(MomentsCreation.Flags.FFlagMomentsTTSDraftRestore)
local FFlagMomentsTTSVoiceSelectorModule = require(MomentsCreation.Flags.FFlagMomentsTTSVoiceSelector)
local DefaultCreationToolsModule = require(MomentsCreation.Tools.defaultCreationTools)
local VoiceToolModule = require(MomentsCreation.Tools.voiceTool)
local VoiceCatalogModule = require(MomentsCreation.Components.Voice.voiceCatalog)
local EventNames = MomentsCommonModule.Analytics.EventNames
local SessionManager = MomentsCommonModule.Analytics.SessionManager
local FunnelEventNames = MomentsCommonModule.Analytics.FunnelEventNames

local function withCreationSession(p1)
	-- upvalues: SessionManager (copy), FunnelEventNames (copy), CryoModule (copy), MakeCreationEventFieldsModule (copy)
	return CryoModule.Dictionary.join(p1, MakeCreationEventFieldsModule.makeCreationBaseFields((SessionManager.getSessionId(FunnelEventNames.FunnelTypes.CreationFlow))))
end

local function withAvailableVoice(Tbl) --[[ Line: 55 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: FFlagMomentsTTSVoiceSelectorModule (copy), VoiceCatalogModule (copy)
	if FFlagMomentsTTSVoiceSelectorModule and VoiceCatalogModule.getVoiceById(Tbl.voiceId) ~= nil then
		return Tbl
	else
		local Copy = table.clone(Tbl)
		Copy.voiceId = VoiceCatalogModule.getDefaultVoiceId()
		
		return Copy
	end
end

return function(p1, p2)
	-- upvalues: GetCreationFlowStoreModule (copy), ReactModule (copy), MomentsDraftStorageModule (copy), FireAnalyticsEventModule (copy), EventNames (copy), FailureReasonModule (copy), FFlagMomentsCommentsCreatorControlModule (copy), FFlagMomentsTTSDraftRestoreModule (copy), DefaultCreationToolsModule (copy), VoiceToolModule (copy), FFlagMomentsTTSVoiceSelectorModule (copy), VoiceCatalogModule (copy), CreationFlowStateModule (copy), withCreationSession (copy), withAvailableVoice (copy)
	local CreationFlowStoreModule = GetCreationFlowStoreModule(false)
	ReactModule.useEffect(function()
		-- upvalues: p2 (copy), CreationFlowStoreModule (copy), p1 (copy), MomentsDraftStorageModule (upval), FireAnalyticsEventModule (upval), EventNames (upval), FailureReasonModule (upval), FFlagMomentsCommentsCreatorControlModule (upval), FFlagMomentsTTSDraftRestoreModule (upval), DefaultCreationToolsModule (upval), VoiceToolModule (upval), FFlagMomentsTTSVoiceSelectorModule (upval), VoiceCatalogModule (upval), CreationFlowStateModule (upval), withCreationSession (upval), withAvailableVoice (upval)
		if p2 then return end
		if CreationFlowStoreModule.getSelectedCapture(false) ~= nil or next(CreationFlowStoreModule.getEditsMap(false)) ~= nil then return end
		if p1 == nil then return end
		local LoadResult, LoadResult2 = MomentsDraftStorageModule.load()
		
		if LoadResult2 ~= nil then
			FireAnalyticsEventModule(EventNames.DraftRestoreFailedEvent, { reason = LoadResult2 })
			
			return
		end
		if LoadResult == nil then return end
		local v1 = nil
		
		for i, Value in p1.getCaptures(false) do
			if Value.LocalId == LoadResult.captureRef.localId then
				v1 = Value
				break
			end
		end
		if v1 == nil then
			MomentsDraftStorageModule.clear()
			FireAnalyticsEventModule(EventNames.DraftRestoreFailedEvent, { reason = FailureReasonModule.CaptureDeleted })
			
			return
		end
		CreationFlowStoreModule.onSelectedCaptureUpdated(v1)
		CreationFlowStoreModule.updateDescription(LoadResult.description or "")
		
		if FFlagMomentsCommentsCreatorControlModule then
			CreationFlowStoreModule.updateCommentsEnabled(LoadResult.commentsEnabled ~= false)
		end
		for i, Edit in pairs(LoadResult.edits) do
			if not FFlagMomentsTTSDraftRestoreModule or i ~= "voice" then
				CreationFlowStoreModule.setCommittedEdit(i, Edit)
			end
		end
		if FFlagMomentsTTSDraftRestoreModule and LoadResult.edits.voice ~= nil and table.find(DefaultCreationToolsModule, VoiceToolModule) ~= nil then
			local Voice = LoadResult.edits.voice
			local WithAvailableVoiceResult = withAvailableVoice(Voice)
			CreationFlowStoreModule.setCommittedEdit("voice", WithAvailableVoiceResult)
			CreationFlowStoreModule.setPendingRestoredVoice(WithAvailableVoiceResult)
		end
		CreationFlowStoreModule.updateCurrentState(CreationFlowStateModule.Preview)
		FireAnalyticsEventModule(EventNames.DraftRestoreSucceededEvent, withCreationSession({}))
	end, { CreationFlowStoreModule, p1, p2 })
end