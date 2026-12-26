-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local ServerTriggeredModals = script:FindFirstAncestor("ServerTriggeredModals")
local SharedFlagsModule = require(ServerTriggeredModals.Parent.SharedFlags)
local SendPromptModalSkippedEventModule = require(ServerTriggeredModals.sendPromptModalSkippedEvent)
local _ = require(ServerTriggeredModals.SduiV2.Types.PromptEntry)
local FFlagPromptsImpressionUsesTitle = SharedFlagsModule.FFlagPromptsImpressionUsesTitle
local Reason = {
	AlreadyShown = "alreadyShown",
	NotFocused = "notFocused",
	IncompleteEntry = "incompleteEntry",
	LegacyMetadata = "legacyMetadata"
}
local T = {}
local T1 = {}

local function getModalType(p1) --[[ Line: 26 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: FFlagPromptsImpressionUsesTitle (copy)
	return (if FFlagPromptsImpressionUsesTitle then p1.title else p1.robloxComponentType) or ""
end

local function log(Reason1, EntryPoint, p1)
	-- upvalues: FFlagPromptsImpressionUsesTitle (copy), T (ref), Reason (copy), T1 (ref), SendPromptModalSkippedEventModule (copy), getModalType (copy)
	local Identifier = p1.identifier or ""
	local ModalType = getModalType(p1)
	local Entry = T[EntryPoint]
	
	if Reason1 == Reason.AlreadyShown and Entry ~= nil and p1.identifier ~= nil and Entry.identifier == p1.identifier then return end
	local Text = EntryPoint .. "|" .. Identifier .. "|" .. ModalType .. "|" .. Reason1
	
	if not T1[Text] then
		T1[Text] = true
		SendPromptModalSkippedEventModule({
			reason = Reason1,
			modalId = Identifier,
			modalType = ModalType,
			entryPoint = EntryPoint,
			shownByModalId = Entry and Entry.identifier or "",
			shownByModalType = Entry and (if FFlagPromptsImpressionUsesTitle then Entry.title else Entry.robloxComponentType) or ""
		})
	end
end

return {
	Reason = Reason,
	log = log,
	logAll = function(Reason, EntryPoint, List)
		-- upvalues: log (copy)
		for _, Value in List do
			log(Reason, EntryPoint, Value)
		end
	end,
	markShown = function(Key, p1)
		-- upvalues: T (ref)
		if T[Key] == nil then
			T[Key] = p1
		end
	end,
	resetForTests = function()
		-- upvalues: T (ref), T1 (ref)
		T = {}
		T1 = {}
	end
}