-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local GetFFlagExpChatProtectedChatInternalAPIsFunction = require(ExpChat.Parent.SharedFlags).getFFlagExpChatProtectedChatInternalAPIs
local GetTextAndTranslationModule = require(ExpChat.getTextAndTranslation)
local IsFullyFilteredTextModule = require(script.Parent.isFullyFilteredText)

local function getMessageText(p1) --[[ Line: 29 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: GetFFlagExpChatProtectedChatInternalAPIsFunction (copy)
	return (if GetFFlagExpChatProtectedChatInternalAPIsFunction() then p1.TextInternal else p1.Text) or ""
end

local function getDisplayedText(p1) --[[ Line: 38 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: GetTextAndTranslationModule (copy)
	return GetTextAndTranslationModule(p1) or ""
end

local function trim(Text: string): string --[[ Line: 43 | Recovered 3 calls inlined by the compiler ]]
	return (string.gsub(Text, "^%s*(.-)%s*$", "%1"))
end

return function(p1)
	-- upvalues: GetFFlagExpChatProtectedChatInternalAPIsFunction (copy), IsFullyFilteredTextModule (copy), GetTextAndTranslationModule (copy), trim (copy), getMessageText (copy), getDisplayedText (copy)
	local Clock = p1.clock or os.clock
	local Flag = false
	local List = {}
	local Tbl = {}
	
	local function prune(At)
		-- upvalues: List (copy), Tbl (copy)
		for i = #List, 1, -1 do
			if At - List[i].at > 30 then
				table.remove(List, i)
			end
		end
		for i, Value in Tbl do
			if At - Value.at > 30 then
				Tbl[i] = nil
			end
		end
	end
	
	return {
		trackContinuousSend = function(Str: string)
			-- upvalues: Flag (ref), Clock (copy), prune (copy), List (copy), trim (upval)
			if not Flag then
				local ClockResult = Clock()
				prune(ClockResult)
				table.insert(List, { text = trim(Str), at = ClockResult })
			end
		end,
		onOutgoingMessage = function(p2)
			-- upvalues: Flag (ref), List (copy), GetFFlagExpChatProtectedChatInternalAPIsFunction (upval), Tbl (copy), trim (upval), getMessageText (upval)
			if Flag or #List == 0 then return end
			local TrimResult: string = trim(getMessageText(p2))
			
			for i, Value in List do
				if Value.text == TrimResult then
					table.remove(List, i)
					Tbl[p2.MessageId] = Value
					break
				end
			end
		end,
		onIncomingMessage = function(p3)
			-- upvalues: Tbl (copy), Flag (ref), IsFullyFilteredTextModule (upval), GetTextAndTranslationModule (upval), List (copy), p1 (copy), trim (upval), getDisplayedText (upval)
			local Entry = Tbl[p3.MessageId]
			
			if Entry == nil then return end
			if p3.Status == Enum.TextChatMessageStatus.Sending then return end
			Tbl[p3.MessageId] = nil
			
			if Flag or p3.Status ~= Enum.TextChatMessageStatus.Success then return end
			if IsFullyFilteredTextModule(Entry.text, trim(getDisplayedText(p3))) then
				Flag = true
				table.clear(List)
				table.clear(Tbl)
				p1.onTriggered()
			end
		end
	}
end