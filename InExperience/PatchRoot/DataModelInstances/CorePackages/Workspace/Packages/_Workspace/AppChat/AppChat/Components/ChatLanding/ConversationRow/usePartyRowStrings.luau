local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ReactModule = require(Parent.React)
local LocalizationRoactContext = require(Parent.Localization).LocalizationRoactContext
local PartyStatesInChat = require(Parent.Squads).PartyStatesInChat
local LoggerModule = require(AppChat.Logger)
local _ = require(script.Parent.resolvePartyRowState)
local Key = PartyStatesInChat.Strings.PartyInvited.key
local Key1 = PartyStatesInChat.Strings.PartyOngoing.key
local Key2 = PartyStatesInChat.Strings.Party.key
local t = {}

local function tryFormat(UseContextResult, Key)
	-- upvalues: t (copy), LoggerModule (copy)
	if UseContextResult == nil then
		return nil
	end
	local Success, Result = pcall(function()
		-- upvalues: UseContextResult (copy), Key (copy)
		return UseContextResult:Format(Key)
	end)
	
	if Success and Result ~= "" then
		return Result
	end
	if not t[Key] then
		t[Key] = true
		LoggerModule:warning("ConversationRow: no translation for {}", Key)
	end
	return nil
end

return function()
	-- upvalues: ReactModule (copy), LocalizationRoactContext (copy), tryFormat (copy), Key2 (copy), Key (copy), Key1 (copy)
	local UseContextResult = ReactModule.useContext(LocalizationRoactContext)
	
	return ReactModule.useMemo(function()
		-- upvalues: tryFormat (upval), UseContextResult (copy), Key2 (upval), Key (upval), Key1 (upval)
		local TryFormatResult = tryFormat(UseContextResult, Key2)
		
		return if TryFormatResult == nil then nil else {
			partyInvited = tryFormat(UseContextResult, Key) or TryFormatResult,
			partyOngoing = tryFormat(UseContextResult, Key1) or TryFormatResult,
			party = TryFormatResult
		}
	end, { UseContextResult })
end