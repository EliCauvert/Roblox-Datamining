-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local Module = {}
Module.__index = Module

function Module.new(p1)
	-- upvalues: Module (copy)
	local Meta = setmetatable({}, Module)
	Meta.maxTokens = p1.maxTokens
	Meta.refillRate = p1.refillRate
	Meta.refillIntervalSeconds = p1.refillIntervalSeconds
	Meta.currentTokens = p1.initialTokens or p1.maxTokens
	Meta.lastRefillTime = tick()
	
	if Meta.maxTokens < Meta.currentTokens then
		Meta.currentTokens = Meta.maxTokens
	end
	return Meta
end

function Module:refill()
	local CurrentTime = tick()
	local CurrentTimeDelta = CurrentTime - self.lastRefillTime
	
	if CurrentTimeDelta < 0 then
		self.lastRefillTime = CurrentTime
		
		return
	end
	local FlooredCurrentTimeDelta = math.floor(CurrentTimeDelta / self.refillIntervalSeconds)
	
	if FlooredCurrentTimeDelta > 0 then
		self.currentTokens = math.min(self.maxTokens, self.currentTokens + FlooredCurrentTimeDelta * self.refillRate)
		self.lastRefillTime += FlooredCurrentTimeDelta * self.refillIntervalSeconds
	end
end

function Module:consume(p1): boolean
	local p2 = p1 or 1
	self:refill()
	
	if p2 <= self.currentTokens then
		self.currentTokens -= p2
		
		return true
	else
		return false
	end
end

function Module:getAvailableTokens()
	self:refill()
	
	return self.currentTokens
end

function Module:getMaxTokens()
	return self.maxTokens
end

function Module:hasTokensAvailable(): boolean
	return self:getAvailableTokens() > 0
end

function Module:reset()
	self.currentTokens = self.maxTokens
	self.lastRefillTime = tick()
end

function Module:toString(): string
	self:refill()
	
	return string.format("TokenBucketRateLimiter{tokens=%d/%d, refillRate=%d/%ds, nextRefillIn=%.1fs}", self.currentTokens, self.maxTokens, self.refillRate, self.refillIntervalSeconds, self.refillIntervalSeconds - (tick() - self.lastRefillTime) % self.refillIntervalSeconds)
end

return Module