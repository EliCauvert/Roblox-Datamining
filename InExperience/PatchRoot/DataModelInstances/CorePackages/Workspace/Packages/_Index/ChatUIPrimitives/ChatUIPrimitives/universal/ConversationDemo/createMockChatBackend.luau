-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 8.3ms ]]

local HttpService = game:GetService("HttpService")
local SignalsModule = require(script:FindFirstAncestor("ChatUIPrimitives").Parent.Signals)
local PlainTextContentModelModule = require(script.Parent.Parent.ContentKinds.PlainText.PlainTextContentModel)
local PresetContentModelModule = require(script.Parent.Parent.ContentKinds.Preset.PresetContentModel)
local EmojiContentModelModule = require(script.Parent.Parent.ContentKinds.Emoji.EmojiContentModel)
local MessageEnvelopeModelModule = require(script.Parent.Parent.MessageEnvelopeModel)
local MessageModelModule = require(script.Parent.Parent.MessageModel)
local _ = require(script.Parent.Parent.Types)
local Frozen = table.freeze({
	{ userId = "1", displayName = "Roblox" },
	{ userId = "156", displayName = "Builderman" }
})

local function incomingPlainText(Text)
	return { kind = "plainText", text = Text }
end

local function incomingPreset(PresetId, DisplayText)
	return {
		kind = "preset",
		presetId = PresetId,
		displayText = DisplayText
	}
end

local function incomingEmoji(EmojiId, Unicode)
	return { kind = "emoji", emojiId = EmojiId, unicode = Unicode }
end

local Frozen1 = table.freeze({
	"Switching to Bright blue, red team is stacked",
	"Who just bloxxed me off the tower??",
	"12 KOs and still top of the leaderboard, come get me",
	"gg! Sending you a friend request", "Where is everyone? The map is empty",
	"/regen the bridge is gone again", "Anyone on yellow want to team up?",
	"Got bloxxed by my own rocket lol", "Meet at the middle tower, bring a sword",
	"Friend request sent, let's run it back", "Changing teams, green has nobody",
	"Who keeps blowing up the house? /regen"
})
local Frozen2 = table.freeze({
	{ kind = "plainText", text = Frozen1[1] },
	{ kind = "plainText", text = Frozen1[2] },
	{ kind = "plainText", text = Frozen1[3] },
	{ kind = "plainText", text = Frozen1[4] },
	{ kind = "plainText", text = Frozen1[5] },
	{ kind = "plainText", text = Frozen1[6] },
	{ kind = "plainText", text = Frozen1[7] },
	{ kind = "plainText", text = Frozen1[8] },
	{ kind = "plainText", text = Frozen1[9] },
	{ kind = "plainText", text = Frozen1[10] },
	{ kind = "plainText", text = Frozen1[11] },
	{ kind = "plainText", text = Frozen1[12] },
	{
		kind = "preset",
		presetId = "hello",
		displayText = "Hello"
	},
	{ kind = "preset", presetId = "gg", displayText = "gg" },
	{
		kind = "emoji",
		emojiId = "party-popper",
		unicode = "🎉"
	}
})

local function acceptedSendOf(p1)
	-- upvalues: PlainTextContentModelModule (copy), PresetContentModelModule (copy), EmojiContentModelModule (copy)
	local Content = p1.contents[1]
	
	if Content == nil then
		return nil
	end
	local Draft = PlainTextContentModelModule.getDraft(Content)
	
	if Draft ~= nil then
		return if Draft.text == "" then nil else { kind = "plainText", text = Draft.text }
	end
	local Draft1 = PresetContentModelModule.getDraft(Content)
	
	if Draft1 == nil then
		local Draft2 = EmojiContentModelModule.getDraft(Content)
		
		return if Draft2 == nil then nil elseif Draft2.emojiId == "" or Draft2.unicode == "" then nil else {
			kind = "emoji",
			emojiId = Draft2.emojiId,
			unicode = Draft2.unicode
		}
	else
		return if Draft1.presetId == "" or Draft1.displayText == "" then nil else {
			kind = "preset",
			presetId = Draft1.presetId,
			displayText = Draft1.displayText
		}
	end
end

return {
	incomingIntervalSeconds = 2,
	welcomeText = "Welcome to Crossroads! Type /regen if someone wrecks the map.",
	create = function(UserId, p1)
		-- upvalues: SignalsModule (copy), MessageModelModule (copy), MessageEnvelopeModelModule (copy), Frozen (copy), acceptedSendOf (copy), HttpService (copy), Frozen2 (copy)
		local Data = { displayName = "You", userId = UserId }
		local _Random = Random.new()
		
		local function nextInteger(p2, p3)
			-- upvalues: p1 (copy), _Random (copy)
			local _Random1 = if p1 then p1.random else nil
			
			if _Random1 then
				return _Random1:NextInteger(p2, p3)
			else
				return _Random:NextInteger(p2, p3)
			end
		end
		
		local function pick(Frozen) --[[ Line: 192 | Recovered 5 calls inlined by the compiler ]]
			-- upvalues: p1 (copy), _Random (copy)
			local CountFrozen = #Frozen
			local _Random1 = if p1 then p1.random else nil
			
			return Frozen[if _Random1 then _Random1:NextInteger(1, CountFrozen) else _Random:NextInteger(1, CountFrozen)]
		end
		
		local Signal, Signal2 = SignalsModule.createSignal({})
		local Tbl = {}
		local Largest = 0
		
		local function nowMs()
			-- upvalues: p1 (copy)
			local GetNowMs = if p1 then p1.getNowMs else nil
			
			if GetNowMs then
				return GetNowMs()
			else
				return DateTime.now().UnixTimestampMillis
			end
		end
		
		local function appendEnvelope(IncomingResult) --[[ Line: 210 | Recovered 5 calls inlined by the compiler ]]
			-- upvalues: Signal (copy), Signal2 (copy)
			local Copy = table.clone(Signal(false))
			table.insert(Copy, IncomingResult)
			Signal2(Copy)
		end
		
		local function nextTimestamp(): number
			-- upvalues: Largest (ref), p1 (copy)
			local GetNowMs = if p1 then p1.getNowMs else nil
			Largest = math.max(if GetNowMs then GetNowMs() else DateTime.now().UnixTimestampMillis, Largest + 1)
			
			return Largest
		end
		
		local function messageFromText(p2, Author, SentAtUnixMilliseconds)
			-- upvalues: MessageModelModule (upval), Largest (ref), p1 (copy)
			local FromPlainTextFunction = MessageModelModule.fromPlainText
			local T = {}
			local SentAtUnixMilliseconds1: number = SentAtUnixMilliseconds
			
			if not SentAtUnixMilliseconds1 then
				local GetNowMs = if p1 then p1.getNowMs else nil
				Largest = math.max(if GetNowMs then GetNowMs() else DateTime.now().UnixTimestampMillis, Largest + 1)
				SentAtUnixMilliseconds1 = Largest
			end
			T.sentAtUnixMilliseconds = SentAtUnixMilliseconds1
			T.author = Author
			
			return FromPlainTextFunction(p2, T)
		end
		
		local function messageFromAcceptedSend(p2, Author, Largest1)
			-- upvalues: Largest (ref), p1 (copy), MessageModelModule (upval)
			local T = {}
			local SentAtUnixMilliseconds: number = Largest1
			
			if not SentAtUnixMilliseconds then
				local GetNowMs = if p1 then p1.getNowMs else nil
				Largest = math.max(if GetNowMs then GetNowMs() else DateTime.now().UnixTimestampMillis, Largest + 1)
				SentAtUnixMilliseconds = Largest
			end
			T.sentAtUnixMilliseconds = SentAtUnixMilliseconds
			T.author = Author
			
			if p2.kind == "preset" then
				return MessageModelModule.fromPreset(p2.presetId, p2.displayText, T)
			elseif p2.kind == "emoji" then
				return MessageModelModule.fromEmoji(p2.emojiId, p2.unicode, T)
			else
				return MessageModelModule.fromPlainText(p2.text, T)
			end
		end
		
		local function appendMessage(p2)
			-- upvalues: MessageEnvelopeModelModule (upval), Signal (copy), Signal2 (copy), appendEnvelope (copy)
			local IncomingResult = MessageEnvelopeModelModule.incoming(p2)
			appendEnvelope(IncomingResult)
		end
		
		
		
		local PickResult = pick(Frozen)
		local FromPlainTextFunction = MessageModelModule.fromPlainText
		local GetNowMs = if p1 then p1.getNowMs else nil
		Largest = math.max(if GetNowMs then GetNowMs() else DateTime.now().UnixTimestampMillis, Largest + 1)
		appendEnvelope((MessageEnvelopeModelModule.incoming((FromPlainTextFunction("Welcome to Crossroads! Type /regen if someone wrecks the map.", { sentAtUnixMilliseconds = Largest, author = PickResult })))))
		
		local function replaceEnvelope(Guid, Callback)
			-- upvalues: Signal (copy), Signal2 (copy)
			local SignalResult = Signal(false)
			local Copy = table.clone(SignalResult)
			
			for i, Value in SignalResult do
				if Value.stableId == Guid then
					Copy[i] = Callback(Value)
					Signal2(Copy)
					break
				end
			end
		end
		
		local function pushIncoming()
			-- upvalues: Frozen2 (upval), p1 (copy), _Random (copy), Frozen (upval), messageFromAcceptedSend (copy), MessageEnvelopeModelModule (upval), Signal (copy), Signal2 (copy), pick (copy), appendEnvelope (copy)
			local PickResult = pick(Frozen2)
			local MessageFromAcceptedSendResult = messageFromAcceptedSend(PickResult, pick(Frozen))
			local IncomingResult = MessageEnvelopeModelModule.incoming(MessageFromAcceptedSendResult)
			appendEnvelope(IncomingResult)
		end
		
		return {
			getMessageEnvelopes = Signal,
			sendMessageDraft = function(p2)
				-- upvalues: acceptedSendOf (upval), HttpService (upval), Largest (ref), p1 (copy), MessageEnvelopeModelModule (upval), Data (copy), Signal (copy), Signal2 (copy), Tbl (copy), replaceEnvelope (copy), messageFromAcceptedSend (copy), appendEnvelope (copy)
				local AcceptedSendOfResult = acceptedSendOf(p2)
				
				if AcceptedSendOfResult ~= nil then
					local Guid = HttpService:GenerateGUID(false)
					local GetNowMs = if p1 then p1.getNowMs else nil
					Largest = math.max(if GetNowMs then GetNowMs() else DateTime.now().UnixTimestampMillis, Largest + 1)
					local Largest1: number = Largest
					local DeliveryOutcome = if p1 then p1.deliveryOutcome else nil
					local DeliveryDelaySeconds = if p1 then p1.deliveryDelaySeconds else nil
					local SendingResult = MessageEnvelopeModelModule.sending(Guid, p2, Data, Largest1)
					appendEnvelope(SendingResult)
					local DeferredThread = nil
					
					local function resolveDelivery()
						-- upvalues: Tbl (upval), DeferredThread (ref), replaceEnvelope (upval), Guid (copy), p1 (upval), DeliveryOutcome (copy), MessageEnvelopeModelModule (upval), messageFromAcceptedSend (upval), AcceptedSendOfResult (copy), Data (upval), Largest1 (copy)
						Tbl[DeferredThread] = nil
						replaceEnvelope(Guid, function(p3)
							-- upvalues: p1 (upval), DeliveryOutcome (upval), MessageEnvelopeModelModule (upval), messageFromAcceptedSend (upval), AcceptedSendOfResult (upval), Data (upval), Largest1 (upval)
							if p3.direction ~= "outgoing" or p3.payload.kind ~= "draft" or p3.delivery.state ~= "sending" then
								return p3
							end
							local GetNowMs = if p1 then p1.getNowMs else nil
							local Largest = math.max(if GetNowMs then GetNowMs() else DateTime.now().UnixTimestampMillis, p3.delivery.attemptedAtUnixMilliseconds)
							
							if DeliveryOutcome == "fail" then
								return MessageEnvelopeModelModule.failed(p3, Largest)
							else
								return MessageEnvelopeModelModule.acknowledged(p3, messageFromAcceptedSend(AcceptedSendOfResult, Data, Largest1), Largest)
							end
						end)
					end
					
					DeferredThread = if DeliveryDelaySeconds == nil then task.defer(resolveDelivery) else task.delay(DeliveryDelaySeconds, resolveDelivery)
					Tbl[DeferredThread] = true
				end
			end,
			startIncomingTraffic = function()
				-- upvalues: Frozen2 (upval), p1 (copy), _Random (copy), Frozen (upval), messageFromAcceptedSend (copy), MessageEnvelopeModelModule (upval), Signal (copy), Signal2 (copy), pick (copy), appendEnvelope (copy)
				local Flag = false
				local DelayedThread = nil
				
				local function scheduleNext()
					-- upvalues: DelayedThread (ref), Flag (ref), Frozen2 (upval), p1 (upval), _Random (upval), Frozen (upval), messageFromAcceptedSend (upval), MessageEnvelopeModelModule (upval), Signal (upval), Signal2 (upval), scheduleNext (copy), pick (upval), appendEnvelope (upval)
					DelayedThread = task.delay(2, function()
						-- upvalues: DelayedThread (upval), Flag (upval), Frozen2 (upval), p1 (upval), _Random (upval), Frozen (upval), messageFromAcceptedSend (upval), MessageEnvelopeModelModule (upval), Signal (upval), Signal2 (upval), scheduleNext (upval), pick (upval), appendEnvelope (upval)
						DelayedThread = nil
						
						if not Flag then
							local PickResult = pick(Frozen2)
							local MessageFromAcceptedSendResult = messageFromAcceptedSend(PickResult, pick(Frozen))
							local IncomingResult = MessageEnvelopeModelModule.incoming(MessageFromAcceptedSendResult)
							appendEnvelope(IncomingResult)
							scheduleNext()
						end
					end)
				end
				
				DelayedThread = task.delay(2, function()
					-- upvalues: DelayedThread (ref), Flag (ref), Frozen2 (upval), p1 (upval), _Random (upval), Frozen (upval), messageFromAcceptedSend (upval), MessageEnvelopeModelModule (upval), Signal (upval), Signal2 (upval), scheduleNext (copy)
					DelayedThread = nil
					
					if not Flag then
						local PickResult = pick(Frozen2)
						local MessageFromAcceptedSendResult = messageFromAcceptedSend(PickResult, pick(Frozen))
						local IncomingResult = MessageEnvelopeModelModule.incoming(MessageFromAcceptedSendResult)
						appendEnvelope(IncomingResult)
						scheduleNext()
					end
				end)
				
				return function()
					-- upvalues: Flag (ref), DelayedThread (ref)
					Flag = true
					
					if DelayedThread ~= nil then
						task.cancel(DelayedThread)
						DelayedThread = nil
					end
				end
			end,
			destroy = function()
				-- upvalues: Tbl (copy)
				for i in Tbl do
					task.cancel(i)
				end
				table.clear(Tbl)
			end
		}
	end,
	senderPool = Frozen,
	incomingLines = Frozen1,
	incomingContents = Frozen2
}