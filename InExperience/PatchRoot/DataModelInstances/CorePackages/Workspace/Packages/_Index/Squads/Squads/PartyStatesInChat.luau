local Parent = script:FindFirstAncestor("Squads").Parent
local ReactModule = require(Parent.React)
local EventNamesModule = require(Parent.SquadsCore.EventNames)
local ObserveFirstOnScreen = require(script.observeFirstOnScreen).observeFirstOnScreen
local PartyStatesInChatIxpLayer = game:DefineFastString("PartyStatesInChatIxpLayer", "Social.AppChat")
local v1 = nil

local function defaultExposureLogger(LayerName)
	-- upvalues: v1 (ref)
	if v1 ~= nil or game:GetEngineFeature("EnableLogFlagLinkedUserLayerExposure") then
		local V5 = v1 or game:GetService("IXPService")
		pcall(function()
			-- upvalues: V5 (copy), LayerName (copy)
			V5:LogFlagLinkedUserLayerExposure(LayerName)
		end)
		
		return
	end
end

local Callback = defaultExposureLogger
local Callback1 = ObserveFirstOnScreen
local Flag = false
local PartyStatesInChatModule = {
	FFlagPartyStatesInChat = game:DefineFastFlag("PartyStatesInChat", false),
	FFlagPartyStatesInChatIxpEnabled = game:DefineFastFlag("PartyStatesInChatIxpEnabled", false),
	Strings = require(script.Strings),
	getIxpLayer = function()
		-- upvalues: PartyStatesInChatIxpLayer (copy)
		return PartyStatesInChatIxpLayer
	end,
	logExposure = function()
		-- upvalues: Flag (ref), Callback (ref), PartyStatesInChatIxpLayer (copy)
		if not Flag then
			Flag = true
			Callback(PartyStatesInChatIxpLayer)
			
			return
		end
	end
}

function PartyStatesInChatModule.useLogExposure(Enabled, p1)
	-- upvalues: ReactModule (copy), Flag (ref), Callback1 (ref), PartyStatesInChatModule (copy)
	local UseRefResult = ReactModule.useRef(nil)
	local P1 = p1 or UseRefResult
	local IsEnabled = Enabled ~= false
	ReactModule.useEffect(function()
		-- upvalues: P1 (copy), IsEnabled (copy), Flag (upval), Callback1 (upval), PartyStatesInChatModule (upval)
		local v2 = nil
		local Current = P1.current
		
		if IsEnabled and Current ~= nil and not Flag then
			v2 = Callback1(Current, PartyStatesInChatModule.logExposure)
		end
		return v2
	end, { IsEnabled })
	
	return P1
end

local t = {}

function PartyStatesInChatModule.getCell(): string
	-- upvalues: PartyStatesInChatModule (copy)
	return if PartyStatesInChatModule.FFlagPartyStatesInChat then "treatment" else "control"
end

function PartyStatesInChatModule.buildAnalyticsInfo(PartyState, Surface, CardVariant)
	-- upvalues: PartyStatesInChatModule (copy)
	return {
		partyState = PartyState,
		cardVariant = CardVariant,
		surface = Surface,
		partyStatesCell = PartyStatesInChatModule.getCell()
	}
end

local function _(p1, AnalyticsInfo, p2): string
	return `{AnalyticsInfo.surface}|{p1}|{p2 or ""}|{AnalyticsInfo.partyState}`
end

function PartyStatesInChatModule.logImpression(Callback: (any, any) -> (), ConversationId, AnalyticsInfo, GroupUpId)
	-- upvalues: t (ref), EventNamesModule (copy)
	if Callback == nil then return end
	local Text: string = `{AnalyticsInfo.surface}|{ConversationId}|{GroupUpId or ""}|{AnalyticsInfo.partyState}`
	
	if not t[Text] then
		t[Text] = true
		Callback(EventNamesModule.PartyStateImpression, {
			conversationId = ConversationId,
			groupUpId = GroupUpId,
			partyState = AnalyticsInfo.partyState,
			cardVariant = AnalyticsInfo.cardVariant,
			surface = AnalyticsInfo.surface,
			partyStatesCell = AnalyticsInfo.partyStatesCell
		})
		
		return
	end
end

function PartyStatesInChatModule.observeImpression(p1, ConversationId, Callback, GroupUpId, Current)
	-- upvalues: t (ref), Callback1 (ref), PartyStatesInChatModule (copy)
	local CallbackResult = Callback()
	
	return if p1 == nil or Current == nil or CallbackResult == nil then nil elseif t[`{CallbackResult.surface}|{ConversationId}|{GroupUpId or ""}|{CallbackResult.partyState}`] then nil else Callback1(Current, function()
		-- upvalues: PartyStatesInChatModule (upval), p1 (copy), ConversationId (copy), Callback (copy), CallbackResult (copy), GroupUpId (copy)
		PartyStatesInChatModule.logImpression(p1, ConversationId, Callback() or CallbackResult, GroupUpId)
	end)
end

function PartyStatesInChatModule.useLogImpression(p1, p2, Current, p3, p4, Enabled)
	-- upvalues: ReactModule (copy), PartyStatesInChatModule (copy)
	local UseRefResult = ReactModule.useRef(Current)
	UseRefResult.current = Current
	local PartyState = if Current then Current.partyState else nil
	local IsEnabled = Enabled ~= false
	ReactModule.useEffect(function()
		-- upvalues: IsEnabled (copy), p2 (copy), PartyState (copy), p4 (copy), PartyStatesInChatModule (upval), p1 (copy), UseRefResult (copy), p3 (copy)
		return if IsEnabled and p2 ~= nil and PartyState ~= nil and p4 ~= nil then PartyStatesInChatModule.observeImpression(p1, p2, function()
			-- upvalues: UseRefResult (upval)
			return UseRefResult.current
		end, p3, p4.current) else nil
	end, {
		IsEnabled,
		p2,
		PartyState,
		p3,
		p1
	})
end

function PartyStatesInChatModule._setExposureLoggerForTesting(p1)
	-- upvalues: Callback (ref), defaultExposureLogger (copy)
	Callback = p1 or defaultExposureLogger
end

function PartyStatesInChatModule._setIxpServiceForTesting(p1)
	-- upvalues: v1 (ref)
	v1 = p1
end

function PartyStatesInChatModule._setOnScreenObserverForTesting(p1)
	-- upvalues: Callback1 (ref), ObserveFirstOnScreen (copy)
	Callback1 = p1 or ObserveFirstOnScreen
end

function PartyStatesInChatModule._resetForTesting()
	-- upvalues: Flag (ref), v1 (ref), Callback (ref), defaultExposureLogger (copy), Callback1 (ref), ObserveFirstOnScreen (copy), t (ref)
	Flag = false
	v1 = nil
	Callback = defaultExposureLogger
	Callback1 = ObserveFirstOnScreen
	t = {}
end

return PartyStatesInChatModule