local AssetService = game:GetService("AssetService")
local AvatarCreationService = game:GetService("AvatarCreationService")
local ExperienceAuthService = game:GetService("ExperienceAuthService")
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local CorePackages = game:GetService("CorePackages")
local SignalsExperimentalModule = require(CorePackages.Packages.SignalsExperimental)
local Parent = script.Parent
local FFlagUseSignalsForPublishAssetPromptModule = require(Parent.Flags.FFlagUseSignalsForPublishAssetPrompt)
local _ = require(Parent.Stores.GetIECPublishPromptStore.createIECPublishPromptStore)
local OpenPublishAssetPromptModule = require(Parent.Thunks.OpenPublishAssetPrompt)
local OpenPublishAvatarPromptModule = require(Parent.Thunks.OpenPublishAvatarPrompt)
local OpenPublishAvatarAssetPromptModule = require(Parent.Thunks.OpenPublishAvatarAssetPrompt)
local OpenPublishMakeupLookPromptModule = require(Parent.Thunks.OpenPublishMakeupLookPrompt)
local OpenResultModalModule = require(Parent.Thunks.OpenResultModal)
local SetHumanoidModelModule = require(Parent.Actions.SetHumanoidModel)
local SetAccessoryInstanceModule = require(Parent.Actions.SetAccessoryInstance)
local SetPriceInRobuxModule = require(Parent.Actions.SetPriceInRobux)
local OpenValidationErrorModalModule = require(Parent.Actions.OpenValidationErrorModal)
local PublishAssetAnalytics = require(CorePackages.Workspace.Packages.PurchasePrompt).PublishAssetAnalytics
local FFlagIECClosePromptOnTimeoutModule = require(Parent.Flags.FFlagIECClosePromptOnTimeout)
local PromptImportAnimationClipFromVideoAsyncEnabledEngineFeature = game:GetEngineFeature("PromptImportAnimationClipFromVideoAsyncEnabled")

local function updateModelAttachmentsWithWrapDeformers(DeserializeAvatarModelResult)
	-- upvalues: RobloxReplicatedStorage (copy)
	DeserializeAvatarModelResult.Parent = RobloxReplicatedStorage
	
	for _, Part in DeserializeAvatarModelResult:GetChildren() do
		if Part:IsA("MeshPart") then
			local WrapDeformer = Part:FindFirstChildWhichIsA("WrapDeformer")
			
			if WrapDeformer then
				for _, Attachment in Part:GetChildren() do
					if Attachment:IsA("Attachment") then
						Attachment.CFrame = WrapDeformer:GetDeformedCFrameAsync(Attachment.CFrame)
					end
				end
			end
		end
	end
end

local function setAnalyticsItemDetails(p1)
	-- upvalues: PublishAssetAnalytics (copy)
	if p1.instanceToPublish or p1.serializedInstance then
		PublishAssetAnalytics.setItemDetails(PublishAssetAnalytics.ItemType.Asset, p1.assetType.Name)
		
		return
	end
	if p1.outfitToPublish then
		PublishAssetAnalytics.setItemDetails(PublishAssetAnalytics.ItemType.Outfit, Enum.OutfitType.Avatar.Name)
		
		return
	end
	if p1.makeupLookToPublish then
		PublishAssetAnalytics.setItemDetails(PublishAssetAnalytics.ItemType.Outfit, Enum.OutfitType.Makeup.Name)
		
		return
	end
	if p1.accessoryToPublish then
		PublishAssetAnalytics.setItemDetails(PublishAssetAnalytics.ItemType.Asset, p1.accessoryType.Name)
	end
end

return function(p1)
	-- upvalues: ExperienceAuthService (copy), PromptImportAnimationClipFromVideoAsyncEnabledEngineFeature (copy), setAnalyticsItemDetails (copy), FFlagUseSignalsForPublishAssetPromptModule (copy), OpenPublishAssetPromptModule (copy), AssetService (copy), OpenPublishAvatarPromptModule (copy), OpenPublishMakeupLookPromptModule (copy), OpenPublishAvatarAssetPromptModule (copy), OpenResultModalModule (copy), AvatarCreationService (copy), SignalsExperimentalModule (copy), SetAccessoryInstanceModule (copy), SetPriceInRobuxModule (copy), updateModelAttachmentsWithWrapDeformers (copy), SetHumanoidModelModule (copy), OpenValidationErrorModalModule (copy), FFlagIECClosePromptOnTimeoutModule (copy)
	local List = {}
	table.insert(List, ExperienceAuthService.OpenAuthPrompt:Connect(function(Guid, Entry, Metadata)
		-- upvalues: PromptImportAnimationClipFromVideoAsyncEnabledEngineFeature (upval), setAnalyticsItemDetails (upval), FFlagUseSignalsForPublishAssetPromptModule (upval), p1 (copy), p1 (copy), OpenPublishAssetPromptModule (upval), AssetService (upval), OpenPublishAvatarPromptModule (upval), OpenPublishMakeupLookPromptModule (upval), OpenPublishAvatarAssetPromptModule (upval)
		local IsVideoToAnimationFlow = PromptImportAnimationClipFromVideoAsyncEnabledEngineFeature and Metadata.isVideoToAnimationFlow
		
		if #Entry == 1 and Entry[1] == Enum.ExperienceAuthScope.CreatorAssetsCreate and not IsVideoToAnimationFlow then
			setAnalyticsItemDetails(Metadata)
			
			if Metadata.instanceToPublish then
				if FFlagUseSignalsForPublishAssetPromptModule then
					p1.openPublishAssetPrompt(Metadata.instanceToPublish, Metadata.assetType, Guid, Entry)
					
					return
				else
					p1:dispatch(OpenPublishAssetPromptModule(Metadata.instanceToPublish, Metadata.assetType, Guid, Entry))
					
					return
				end
			elseif Metadata.serializedInstance then
				local DeserializeInstanceResult = AssetService:DeserializeInstance(Metadata.serializedInstance)
				
				if FFlagUseSignalsForPublishAssetPromptModule then
					p1.openPublishAssetPrompt(DeserializeInstanceResult, Metadata.assetType, Guid, Entry)
					
					return
				else
					p1:dispatch(OpenPublishAssetPromptModule(DeserializeInstanceResult, Metadata.assetType, Guid, Entry))
					
					return
				end
			elseif Metadata.outfitToPublish then
				if FFlagUseSignalsForPublishAssetPromptModule then
					p1.openPublishAvatarPrompt(Guid, Entry)
					
					return
				else
					p1:dispatch(OpenPublishAvatarPromptModule(Guid, Entry))
					
					return
				end
			elseif Metadata.makeupLookToPublish then
				local MakeupEntries = Metadata.makeupEntries
				
				if FFlagUseSignalsForPublishAssetPromptModule then
					p1.openPublishMakeupLookPrompt(Guid, Entry, MakeupEntries)
					
					return
				else
					p1:dispatch(OpenPublishMakeupLookPromptModule(Guid, Entry, MakeupEntries))
					
					return
				end
			elseif Metadata.accessoryToPublish then
				local AccessoryType = Metadata.accessoryType
				
				if FFlagUseSignalsForPublishAssetPromptModule then
					p1.openPublishAvatarAssetPrompt(AccessoryType, Guid, Entry)
					
					return
				end
				p1:dispatch(OpenPublishAvatarAssetPromptModule(AccessoryType, Guid, Entry))
			end
		end
	end))
	table.insert(List, AssetService.OpenPublishResultModal:Connect(function(ResultType)
		-- upvalues: FFlagUseSignalsForPublishAssetPromptModule (upval), p1 (copy), p1 (copy), OpenResultModalModule (upval)
		if FFlagUseSignalsForPublishAssetPromptModule then
			p1.openResultModal(ResultType)
			
			return
		else
			p1:dispatch(OpenResultModalModule(ResultType))
		end
	end))
	
	local function checkNewEventsExist()
		-- upvalues: AvatarCreationService (upval)
		return AvatarCreationService.UgcValidationSuccess and AvatarCreationService.UgcValidationFailure
	end
	
	if pcall(checkNewEventsExist) then
		table.insert(List, AvatarCreationService.UgcValidationSuccess:Connect(function(Guid, SerializedModel, Price)
			-- upvalues: FFlagUseSignalsForPublishAssetPromptModule (upval), p1 (copy), p1 (copy), AvatarCreationService (upval), SignalsExperimentalModule (upval), SetAccessoryInstanceModule (upval), SetPriceInRobuxModule (upval), updateModelAttachmentsWithWrapDeformers (upval), SetHumanoidModelModule (upval)
			local IsPublishAvatarAsset = nil
			local IsGuidMatch = nil
			if FFlagUseSignalsForPublishAssetPromptModule then
				local PromptType = p1.getPromptType(false)
				IsPublishAvatarAsset = PromptType == "PublishAvatarAsset" or PromptType == "PublishMakeupLook"
				IsGuidMatch = p1.getGuid(false) == Guid
			else
				local State = p1:getState()
				IsPublishAvatarAsset = State and (State.promptRequest.promptInfo.promptType == "PublishAvatarAsset" or State.promptRequest.promptInfo.promptType == "PublishMakeupLook")
				IsGuidMatch = State and State.promptRequest.promptInfo.guid == Guid
			end
			if IsPublishAvatarAsset then
				local DeserializeAvatarModelResult = AvatarCreationService:DeserializeAvatarModel(SerializedModel)
				
				if FFlagUseSignalsForPublishAssetPromptModule then
					SignalsExperimentalModule.batch(function()
						-- upvalues: p1 (upval), DeserializeAvatarModelResult (copy), Price (copy)
						p1.setAccessoryInstance(DeserializeAvatarModelResult)
						
						if Price then
							p1.setPriceInRobux(Price)
						end
					end)
					
					return
				end
				p1:dispatch(SetAccessoryInstanceModule(DeserializeAvatarModelResult))
				
				if Price then
					p1:dispatch(SetPriceInRobuxModule(Price))
				end
				return
			elseif IsGuidMatch then
				local DeserializeAvatarModelResult1 = AvatarCreationService:DeserializeAvatarModel(SerializedModel)
				updateModelAttachmentsWithWrapDeformers(DeserializeAvatarModelResult1)
				
				if FFlagUseSignalsForPublishAssetPromptModule then
					SignalsExperimentalModule.batch(function()
						-- upvalues: p1 (upval), DeserializeAvatarModelResult1 (copy), Price (copy)
						p1.setHumanoidModel(DeserializeAvatarModelResult1)
						p1.setPriceInRobux(Price)
					end)
					
					return
				end
				p1:dispatch(SetHumanoidModelModule(DeserializeAvatarModelResult1))
				p1:dispatch(SetPriceInRobuxModule(Price))
			end
		end))
	end
	if pcall(checkNewEventsExist) then
		table.insert(List, AvatarCreationService.UgcValidationFailure:Connect(function(Guid, ErrorMessage)
			-- upvalues: FFlagUseSignalsForPublishAssetPromptModule (upval), p1 (copy), p1 (copy), OpenValidationErrorModalModule (upval)
			local IsGuidMatch = nil
			if FFlagUseSignalsForPublishAssetPromptModule then
				IsGuidMatch = p1.getGuid(false) == Guid
			else
				local State = p1:getState()
				IsGuidMatch = State and State.promptRequest.promptInfo.guid == Guid
			end
			if IsGuidMatch then
				if FFlagUseSignalsForPublishAssetPromptModule then
					p1.openValidationErrorModal(ErrorMessage)
					
					return
				end
				p1:dispatch(OpenValidationErrorModalModule(ErrorMessage))
			end
		end))
	end
	if FFlagIECClosePromptOnTimeoutModule then
		table.insert(List, AvatarCreationService.PromptCreationTimedOut:Connect(function(Guid)
			-- upvalues: FFlagUseSignalsForPublishAssetPromptModule (upval), p1 (copy), p1 (copy), OpenValidationErrorModalModule (upval)
			if not FFlagUseSignalsForPublishAssetPromptModule then
				local State = p1:getState()
				
				if State and State.promptRequest.promptInfo.guid == Guid then
					p1:dispatch(OpenValidationErrorModalModule("Creation request timed out", true))
				end
			elseif p1.getGuid(false) == Guid then
				p1.openValidationErrorModal("Creation request timed out", true)
				
				return
			end
		end))
	end
	return List
end