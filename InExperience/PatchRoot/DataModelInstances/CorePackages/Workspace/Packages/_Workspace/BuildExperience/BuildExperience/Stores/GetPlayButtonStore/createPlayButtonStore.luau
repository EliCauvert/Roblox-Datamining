-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local _ = require(BuildExperience.Chat.chatTypes)
local _ = require(BuildExperience.PromptQueue.PromptQueueUiTypes)
local FFlagBuildExperienceInGameShellComposer = require(Parent.SharedFlags).FFlagBuildExperienceInGameShellComposer
local FFlagBuildExperienceComposerDictationModule = require(BuildExperience.Flags.FFlagBuildExperienceComposerDictation)

return function()
	-- upvalues: SignalsModule (copy), FFlagBuildExperienceInGameShellComposer (copy), FFlagBuildExperienceComposerDictationModule (copy), SignalsReactModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(false)
	local Signal1, Signal2_1 = SignalsModule.createSignal(nil)
	local Signal3, Signal2_2 = SignalsModule.createSignal(nil)
	local GetComposerDraftText = nil
	local SetComposerDraftText = nil
	local GetComposerAttachmentCount = nil
	local SetComposerAttachmentCount = nil
	local GetPromptQueue = nil
	local SetPromptQueue = nil
	
	if FFlagBuildExperienceInGameShellComposer then
		GetComposerDraftText, SetComposerDraftText = SignalsModule.createSignal("")
		GetComposerAttachmentCount, SetComposerAttachmentCount = SignalsModule.createSignal(0)
		GetPromptQueue, SetPromptQueue = SignalsModule.createSignal(nil)
	end
	local GetIsDictationRequested = nil
	local SetIsDictationRequested: ((any) -> ())? = nil
	
	if FFlagBuildExperienceComposerDictationModule then
		local Signal2_3 = nil
		GetIsDictationRequested, Signal2_3 = SignalsModule.createSignal(false)
		local Count = 0
		
		SetIsDictationRequested = function(p1)
			-- upvalues: Count (ref), Signal2_3 (ref)
			Count += 1
			Signal2_3(p1)
			
			if p1 then
				local Count1: number = Count
				task.delay(3, function()
					-- upvalues: Count (upval), Count1 (copy), Signal2_3 (upval)
					if Count == Count1 then
						Signal2_3(false)
					end
				end)
			end
		end
	end
	return {
		getIsActive = Signal,
		useIsActive = function()
			-- upvalues: SignalsReactModule (upval), Signal (copy)
			return SignalsReactModule.useSignalState(Signal)
		end,
		setIsActive = Signal2,
		getResumeTarget = Signal1,
		useResumeTarget = function()
			-- upvalues: SignalsReactModule (upval), Signal1 (copy)
			return SignalsReactModule.useSignalState(Signal1)
		end,
		setResumeTarget = Signal2_1,
		getPendingResourceAttachment = Signal3,
		setPendingResourceAttachment = Signal2_2,
		getComposerDraftText = GetComposerDraftText,
		setComposerDraftText = SetComposerDraftText,
		getComposerAttachmentCount = GetComposerAttachmentCount,
		setComposerAttachmentCount = SetComposerAttachmentCount,
		getPromptQueue = GetPromptQueue,
		setPromptQueue = SetPromptQueue,
		getIsDictationRequested = GetIsDictationRequested,
		setIsDictationRequested = SetIsDictationRequested
	}
end