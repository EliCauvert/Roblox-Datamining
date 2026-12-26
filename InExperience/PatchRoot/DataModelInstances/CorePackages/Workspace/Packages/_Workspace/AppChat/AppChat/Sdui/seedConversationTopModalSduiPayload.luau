-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Parent = script:FindFirstAncestor("AppChat").Parent
local SduiSharedUtilitiesModule = require(Parent.SduiSharedUtilities)
local GetSduiApiStoreFunction = SduiSharedUtilitiesModule.getSduiApiStore
local SduiLoadTimer = SduiSharedUtilitiesModule.SduiLoadTimer
local SduiConstantsModule = require(script.Parent.SduiConstants)

local function isBlankPayload(Text: string): boolean --[[ Line: 12 | Recovered 1 call inlined by the compiler ]]
	return Text == nil or (if typeof(Text) == "string" then string.match(Text, "^%s*$") ~= nil else typeof(Text) == "table" and next(Text) == nil)
end

return function(p1: string, p2)
	-- upvalues: SduiConstantsModule (copy), GetSduiApiStoreFunction (copy), Parent (copy), SduiLoadTimer (copy), isBlankPayload (copy)
	local ConversationTopModalConfigKey = SduiConstantsModule.getConversationTopModalConfigKey(p2)
	local SduiApiStore = GetSduiApiStoreFunction()
	
	if isBlankPayload(p1) then
		SduiApiStore.clearConfigEntries(ConversationTopModalConfigKey)
	else
		local PartyChatResponse = require(Parent.ServiceContractsProto).apppageplatform.partychat.party_chat.PartyChatResponse
		SduiApiStore.seedFromDecodedResponse({
			replace = true,
			surfaceKey = SduiConstantsModule.SurfaceKey,
			configKey = ConversationTopModalConfigKey,
			decodedResponse = PartyChatResponse.jsonDecode(p1),
			loadTimer = SduiLoadTimer.createLoadTimer(SduiConstantsModule.SurfaceKey),
			apiProto = PartyChatResponse
		})
	end
end