-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 8.1ms ]]

local HttpService = game:GetService("HttpService")
local RealtimeDelivery = script:FindFirstAncestor("RealtimeDelivery")
local HttpClientModule = require(RealtimeDelivery.Parent.HttpClient)
local UrlBase = require(RealtimeDelivery.Parent.UrlBuilder).UrlBase
local _ = require(script.Parent.RealtimeTypes)
local TopicSourceModule = require(script.Parent.TopicSource)
local Frozen = table.freeze({ maxRetries = 3, firstDelaySeconds = 1 })

local function getRetryDelaySeconds(RetryAttempts: number) --[[ Line: 49 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Frozen (copy)
	return Frozen.firstDelaySeconds * 2 ^ (RetryAttempts - 1) * (0.5 + math.random() / 2)
end

local function cancelPendingRetry(Topic) --[[ Line: 55 | Recovered 5 calls inlined by the compiler ]]
	if Topic.retryThread then
		task.cancel(Topic.retryThread)
		Topic.retryThread = nil
	end
end

local Module = {}
Module.__index = Module
local Methods = { disconnect = function() end }

local function getTopicId(Text: string) --[[ Line: 78 | Recovered 2 calls inlined by the compiler ]]
	if type(Text) == "string" then
		local Match: string? = string.match(Text, "^([^%.]+)%.")
		
		return if Match == nil or string.find(Match, "!", 1, true) == nil then nil else Match
	else
		return nil
	end
end

local function decodeDetail(p1) --[[ Line: 91 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: HttpService (copy)
	if p1 == "" then
		return {}
	else
		local Success, Result = pcall(HttpService.JSONDecode, HttpService, p1)
		
		return if Success then Result else nil
	end
end

local function requestExchange(Token, Network)
	-- upvalues: HttpClientModule (copy), UrlBase (copy)
	return HttpClientModule.asPromise(HttpClientModule.fetch({
		method = "POST",
		analyticsKey = "RealtimeDelivery.TopicTokenExchange",
		url = UrlBase.APIS .. "/topic-token-exchange-service/v1/exchange",
		body = { token = Token },
		network = Network,
		decode = function(p1)
			return p1
		end
	}))
end

local function callObserver(p1, p2, p3) --[[ Line: 113 | Recovered 1 call inlined by the compiler ]]
	local Success, Result = pcall(p2.callback, p3)
	
	if not Success then
		warn(`TopicEventReceiver: a callback for {p1} failed: {Result}`)
	end
end

local function callErrorHandler(p4, p5, p6) --[[ Line: 120 | Recovered 1 call inlined by the compiler ]]
	local OnError = p5.onError
	
	if OnError == nil then return end
	local Success, Result = pcall(OnError, p6)
	
	if not Success then
		warn(`TopicEventReceiver: an error handler for {p4} failed: {Result}`)
	end
end

function Module.new(p7, p8)
	-- upvalues: TopicSourceModule (copy), Module (copy)
	return (setmetatable({
		_source = TopicSourceModule.new(p7),
		_topics = {},
		_network = if p8 then p8.network else nil
	}, Module))
end

function Module:observeTopic(Token: string, Callback, p7)
	-- upvalues: Methods (copy), cancelPendingRetry (copy), getTopicId (copy)
	assert(type(Callback) == "function", "Expected a topic callback")
	local TopicId = getTopicId(Token)
	if TopicId == nil then
		warn("TopicEventReceiver: ignoring a malformed topic token")
		
		return Methods
	end
	if next(self._topics) == nil then
		self:_startListening()
	end
	local TrackTokenResult, TrackTokenResult2 = self:_trackToken(TopicId, Token)
	local Data = {
		callback = Callback,
		onError = if p7 then p7.onError else nil
	}
	table.insert(TrackTokenResult.observers, Data)
	cancelPendingRetry(TrackTokenResult)
	self._source:subscribe(TrackTokenResult.token, TrackTokenResult2)
	
	return {
		disconnect = function()
			-- upvalues: self (copy), TopicId (copy), TrackTokenResult (copy), Data (copy)
			self:_removeObserver(TopicId, TrackTokenResult, Data)
		end
	}
end

function Module:_startListening()
	self._source:startListening({
		onNotification = function(p7, p8)
			-- upvalues: self (copy)
			self:_dispatch(p7, p8)
		end,
		onConnected = function()
			-- upvalues: self (copy)
			self:_resubscribeAll()
		end,
		onTokenExpiry = function(p7, ShouldExchange, p8, p9)
			-- upvalues: self (copy)
			self:_onTokenExpiry(p7, ShouldExchange, p8, p9)
		end,
		onSubscriptionError = function(p7, ErrorCode, ShouldRetry)
			-- upvalues: self (copy)
			self:_onSubscriptionError(p7, ErrorCode, ShouldRetry)
		end
	})
end

function Module:_trackToken(p7, Token)
	local Topic = self._topics[p7]
	
	if Topic == nil then
		Topic = { token = Token, observers = {} }
		self._topics[p7] = Topic
		
		return Topic, nil
	elseif Topic.token == Token then
		return Topic, nil
	else
		local Token1 = Topic.token
		Topic.token = Token
		Topic.previousToken = Token1
		
		return Topic, Token1
	end
end

function Module:_removeObserver(p7, Topic, Value)
	local FoundIndex: number? = table.find(Topic.observers, Value)
	
	if FoundIndex == nil then return end
	table.remove(Topic.observers, FoundIndex)
	
	if #Topic.observers > 0 or self._topics[p7] ~= Topic then return end
	self._topics[p7] = nil
	self._source:unsubscribe(Topic.token)
	
	if next(self._topics) == nil then
		self._source:stopListening()
	end
end

function Module:_dispatch(p7, p8)
	-- upvalues: HttpService (copy), decodeDetail (copy), callObserver (copy)
	local Topic = self._topics[p7]
	
	if Topic == nil then return end
	local DecodeDetailResult = decodeDetail(p8)
	if DecodeDetailResult == nil then
		warn(`TopicEventReceiver: dropped a notification for {p7} whose detail is not valid JSON`)
		
		return
	end
	for _, Value in table.clone(Topic.observers) do
		if table.find(Topic.observers, Value) then
			callObserver(p7, Value, DecodeDetailResult)
		end
	end
end

function Module:_resubscribeAll()
	-- upvalues: cancelPendingRetry (copy)
	for _, Topic in self._topics do
		Topic.previousToken = nil
		cancelPendingRetry(Topic)
		self._source:subscribe(Topic.token)
	end
end

function Module._findCurrentTopic(p9, Token: string)
	-- upvalues: getTopicId (copy)
	local TopicId = getTopicId(Token)
	local Topic = if TopicId then p9._topics[TopicId] else nil
	
	if Topic == nil or Topic.token ~= Token then
		return nil, nil
	else
		return TopicId, Topic
	end
end

function Module:_onTokenExpiry(p9, ShouldExchange, p10, p11)
	-- upvalues: cancelPendingRetry (copy)
	local CurrentTopic, CurrentTopic2 = self:_findCurrentTopic(p9)
	
	if CurrentTopic == nil or CurrentTopic2 == nil then return end
	CurrentTopic2.previousToken = nil
	
	if p10 then
		cancelPendingRetry(CurrentTopic2)
		self._source:subscribe(p9)
	else
		if not p11 then
			self:_endTopic(CurrentTopic, CurrentTopic2, { type = "expired", shouldExchange = ShouldExchange })
			
			return
		end
		cancelPendingRetry(CurrentTopic2)
		if ShouldExchange then
			self:_exchange(CurrentTopic, CurrentTopic2)
		end
	end
end

function Module:_exchange(p9, Topic)
	-- upvalues: requestExchange (copy), cancelPendingRetry (copy)
	local Token = Topic.token
	requestExchange(Token, self._network):andThen(function(Result)
		-- upvalues: self (copy), p9 (copy), Topic (copy), Token (copy), cancelPendingRetry (upval)
		local Token1 = Result.token
		
		if self._topics[p9] ~= Topic or Topic.token ~= Token then return end
		if type(Token1) ~= "string" or Token1 == Token then return end
		Topic.token = Token1
		Topic.previousToken = Token
		cancelPendingRetry(Topic)
		self._source:subscribe(Token1, Token)
	end):catch(function(Err)
		-- upvalues: p9 (copy)
		warn(`TopicEventReceiver: token exchange for {p9} failed: {if type(Err) == "table" then Err.errorMessage else Err}`)
	end)
end

function Module:_onSubscriptionError(p10, ErrorCode, ShouldRetry)
	local CurrentTopic, CurrentTopic2 = self:_findCurrentTopic(p10)
	
	if CurrentTopic == nil or CurrentTopic2 == nil then return end
	if CurrentTopic2.previousToken then
		CurrentTopic2.token = CurrentTopic2.previousToken
		CurrentTopic2.previousToken = nil
		
		return
	end
	local ErrorInfo = {
		type = "error",
		errorCode = ErrorCode,
		shouldRetry = ShouldRetry
	}
	
	if not ShouldRetry or not self:_retrySubscribe(CurrentTopic, CurrentTopic2) then
		self:_endTopic(CurrentTopic, CurrentTopic2, ErrorInfo)
	end
end

function Module._retrySubscribe(p10, p11, Topic): boolean
	-- upvalues: Frozen (copy), getRetryDelaySeconds (copy)
	if Topic.retryThread then
		return true
	end
	local RetryAttempts = (Topic.retryAttempts or 0) + 1
	
	if Frozen.maxRetries < RetryAttempts then
		return false
	else
		Topic.retryAttempts = RetryAttempts
		Topic.retryThread = task.delay(getRetryDelaySeconds(RetryAttempts), function()
			-- upvalues: Topic (copy), p10 (copy), p11 (copy)
			Topic.retryThread = nil
			
			if p10._topics[p11] == Topic then
				p10._source:subscribe(Topic.token)
			end
		end)
		
		return true
	end
end

function Module:_endTopic(p10, p11, ErrorInfo)
	-- upvalues: callErrorHandler (copy)
	self._topics[p10] = nil
	
	if next(self._topics) == nil then
		self._source:stopListening()
	end
	for _, Value in table.clone(p11.observers) do
		if table.find(p11.observers, Value) then
			callErrorHandler(p10, Value, ErrorInfo)
		end
	end
end

return Module