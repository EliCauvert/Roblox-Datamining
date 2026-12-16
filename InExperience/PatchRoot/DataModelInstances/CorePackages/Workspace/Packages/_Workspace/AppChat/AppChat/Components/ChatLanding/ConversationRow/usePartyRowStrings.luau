local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ReactModule = require(Parent.React)
local LocalizationRoactContext = require(Parent.Localization).LocalizationRoactContext
local LoggerModule = require(AppChat.Logger)
local _ = require(script.Parent.resolvePartyRowState)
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
	-- upvalues: ReactModule (copy), LocalizationRoactContext (copy), tryFormat (copy)
	local UseContextResult = ReactModule.useContext(LocalizationRoactContext)
	
	return ReactModule.useMemo(function()
		-- upvalues: tryFormat (upval), UseContextResult (copy)
		local FeatureSquadsLabelParty = tryFormat(UseContextResult, "Feature.Squads.Label.Party")
		
		return if FeatureSquadsLabelParty == nil then nil else {
			partyInvited = tryFormat(UseContextResult, "Feature.Chat.Label.PartyInvited") or FeatureSquadsLabelParty,
			partyOngoing = tryFormat(UseContextResult, "Feature.Chat.Label.PartyOngoing") or FeatureSquadsLabelParty,
			party = FeatureSquadsLabelParty
		}
	end, { UseContextResult })
end