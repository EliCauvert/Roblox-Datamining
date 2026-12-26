-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.9ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local FFlagBuildExperienceMonetizationNativeUIModule = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationNativeUI)
local FFlagBuildExperienceDeveloperProductContextModule = require(BuildExperience.Flags.FFlagBuildExperienceDeveloperProductContext)
local FFlagBuildChatAttachmentTelemetryModule = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)
local GetBuildPromptDraftStoreModule = require(BuildExperience.Stores.GetBuildPromptDraftStore)
local ChatTypesModule = require(script.Parent.chatTypes)
local _ = require(BuildExperience.Telemetry.attachmentTelemetry)

return function(UniverseId, SessionId, Callback, Callback1, Enabled, Current, p1)
	-- upvalues: GetBuildPromptDraftStoreModule (copy), SignalsReactModule (copy), FFlagBuildExperienceDeveloperProductContextModule (copy), ReactModule (copy), FFlagBuildExperienceMonetizationNativeUIModule (copy), FFlagBuildChatAttachmentTelemetryModule (copy), ChatTypesModule (copy)
	local BuildPromptDraftStoreModule = GetBuildPromptDraftStoreModule()
	local UseSignalStateResult = SignalsReactModule.useSignalState(BuildPromptDraftStoreModule.getPendingDraft)
	local v1 = nil
	
	if FFlagBuildExperienceDeveloperProductContextModule then
		local UseRefResult = ReactModule.useRef(Current)
		UseRefResult.current = Current
		v1 = UseRefResult
	end
	ReactModule.useEffect(function()
		-- upvalues: FFlagBuildExperienceMonetizationNativeUIModule (upval), Enabled (copy), BuildPromptDraftStoreModule (copy), UseSignalStateResult (copy), UniverseId (copy), SessionId (copy), FFlagBuildExperienceDeveloperProductContextModule (upval), v1 (ref), FFlagBuildChatAttachmentTelemetryModule (upval), ChatTypesModule (upval), p1 (copy), Callback (copy), Callback1 (copy)
		if FFlagBuildExperienceMonetizationNativeUIModule and (Enabled == false or BuildPromptDraftStoreModule.getPendingDraft() ~= UseSignalStateResult) then return end
		if UseSignalStateResult == nil or UseSignalStateResult.universeId ~= UniverseId or UseSignalStateResult.sessionId ~= nil and UseSignalStateResult.sessionId ~= SessionId or not FFlagBuildExperienceDeveloperProductContextModule and UseSignalStateResult.resourceAttachments ~= nil then return end
		if FFlagBuildExperienceDeveloperProductContextModule and UseSignalStateResult.resourceAttachments ~= nil then
			local Current = if v1 == nil then nil else v1.current
			
			if Current == nil then return end
			local T = if FFlagBuildChatAttachmentTelemetryModule then {} else nil
			
			if FFlagBuildChatAttachmentTelemetryModule then
				for _, ResourceAttachment in UseSignalStateResult.resourceAttachments do
					local ResourceAttachmentUri = ChatTypesModule.getResourceAttachmentUri(ResourceAttachment)
					
					if Current.findComposerResourceAttachmentIndexByUri(ResourceAttachmentUri) ~= nil then
						T[ResourceAttachmentUri] = true
					end
				end
			end
			Current.clearComposerResourceAttachments()
			
			for _, ResourceAttachment1 in UseSignalStateResult.resourceAttachments do
				if Current.findComposerResourceAttachmentIndexByUri(ChatTypesModule.getResourceAttachmentUri(ResourceAttachment1)) == nil then
					if FFlagBuildChatAttachmentTelemetryModule then
						Current.addComposerResourceAttachment(ResourceAttachment1, p1, T[ChatTypesModule.getResourceAttachmentUri(ResourceAttachment1)] == true)
					else
						Current.addComposerResourceAttachment(ResourceAttachment1)
					end
				end
			end
		end
		Callback(UseSignalStateResult.text)
		
		if UseSignalStateResult.autoSend ~= true or Callback1 ~= nil and Callback1() then
			BuildPromptDraftStoreModule.consumeDraft(UniverseId, SessionId)
		end
	end, if FFlagBuildExperienceMonetizationNativeUIModule then {
		UseSignalStateResult or false, BuildPromptDraftStoreModule,
		UniverseId or false, SessionId or false, Callback, Callback1 or false,
		Enabled ~= false
	} else {
		UseSignalStateResult, BuildPromptDraftStoreModule, UniverseId, SessionId,
		Callback, Callback1
	})
end