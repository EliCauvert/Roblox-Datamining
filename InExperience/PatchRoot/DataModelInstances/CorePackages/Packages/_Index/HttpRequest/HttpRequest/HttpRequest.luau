-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local CryoModule = require(script:FindFirstAncestor("HttpRequest").Parent.Cryo)
local HttpService = game:GetService("HttpService")
local StatusCodeModule = require(script.Parent.StatusCode)
local HttpSessionModule = require(script.Parent.HttpSession)
local HttpResponseModule = require(script.Parent.HttpResponse)
local Set = {
	[StatusCodeModule.REQUEST_TIMEOUT] = true,
	[StatusCodeModule.SERVICE_UNAVAILABLE] = true,
	[StatusCodeModule.GATEWAY_TIMEOUT] = true
}
local Module = {}
Module.__index = Module

function Module.new(p1, Url, RequestMethod, p2)
	-- upvalues: CryoModule (copy), HttpSessionModule (copy), Module (copy)
	local p3 = p1 or {}
	local Data = {
		resolve = nil,
		reject = nil,
		retryCount = 0,
		httpRequest = nil,
		canceled = false,
		requestFunction = p3.requestFunction,
		postRequestFunction = p3.postRequestFunction,
		url = Url,
		requestMethod = RequestMethod,
		options = CryoModule.Dictionary.join(p3.defaultOptions or {}, p2 or {}),
		waitImpl = p3.waitImpl or delay,
		maxRetryCount = p3.maxRetryCount or 4,
		maxWaitTime = p3.maxWaitTime or 16,
		session = HttpSessionModule.currentSession()
	}
	setmetatable(Data, Module)
	
	return Data
end

function Module:start(Resolve, Reject)
	self.resolve = Resolve
	self.reject = Reject
	self:makeRequest()
end

function Module:processResponse(p1)
	-- upvalues: HttpService (copy), HttpResponseModule (copy)
	local Success, Result = pcall(HttpService.JSONDecode, HttpService, p1.Body)
	
	if not Success then
		self.reject(HttpResponseModule.error(Enum.HttpError.OK))
		
		return
	end
	if self.postRequestFunction then
		pcall(self.postRequestFunction, p1, {
			url = self.url,
			requestMethod = self.requestMethod,
			options = self.options,
			retryCount = self.retryCount
		})
	end
	self.resolve(HttpResponseModule.success(p1.StatusCode, Result))
end

function Module:retry(p1, Number)
	self.retryCount += 1
	
	if self.maxRetryCount < self.retryCount then
		self.reject(p1)
	else
		self:wait(Number or math.pow(2, self.retryCount))
	end
end

function Module:wait(p1)
	self.waitImpl(p1, function()
		-- upvalues: self (copy)
		self:makeRequest()
	end)
end

function Module:makeRequest()
	-- upvalues: HttpSessionModule (copy), Set (copy), StatusCodeModule (copy), HttpResponseModule (copy)
	if not self.canceled then
		self.httpRequest = self.requestFunction(self.url, self.requestMethod, self.options)
		self.httpRequest:Start(function(p1, p2)
			-- upvalues: self (copy), HttpSessionModule (upval), Set (upval), StatusCodeModule (upval), HttpResponseModule (upval)
			if self.session ~= HttpSessionModule.currentSession() then
				warn("Http request aborted", self.url)
				
				return
			end
			if p1 then
				if p2.StatusCode >= 200 and p2.StatusCode < 400 then
					self:processResponse(p2)
					
					return
				end
				if Set[p2.StatusCode] then
					self:retry(p2)
					
					return
				end
				if p2.StatusCode ~= StatusCodeModule.TOO_MANY_REQUESTS or not p2.Headers["Retry-After"] then
					self.reject(p2)
					
					return
				end
				local Number: number? = tonumber(p2.Headers["Retry-After"])
				
				if Number ~= nil and Number <= self.maxWaitTime then
					self:retry(p2, Number)
				else
					self.reject(p2)
				end
			elseif not self.canceled then
				self:retry(HttpResponseModule.error(p2.HttpError))
			end
		end)
	end
end

function Module:cancel()
	-- upvalues: HttpResponseModule (copy)
	self.canceled = true
	self.reject(HttpResponseModule.error(Enum.HttpError.Aborted))
	
	if self.httpRequest then
		self.httpRequest:Cancel()
	end
end

return Module