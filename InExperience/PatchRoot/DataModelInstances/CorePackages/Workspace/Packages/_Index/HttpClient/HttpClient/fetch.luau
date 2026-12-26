-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.5ms ]]

local _ = require(script.Parent.types)
local CreateRequestModule = require(script.Parent.createRequest)
local CreateRequestInternalNetworkModule = require(script.Parent.createRequestInternalNetwork)
local WithRetryModule = require(script.Parent.withRetry)
local DecodersModule = require(script.Parent.decoders)
local EncodersModule = require(script.Parent.encoders)
local IsSuccessFunction = require(script.Parent.httpStatus).isSuccess
local StatusCodeActionsModule = require(script.Parent.statusCodeActions)
local v1 = nil

local function defaultNetwork() --[[ Line: 16 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: v1 (ref), WithRetryModule (copy), CreateRequestInternalNetworkModule (copy)
	if v1 == nil then
		v1 = WithRetryModule(CreateRequestInternalNetworkModule())
	end
	return v1
end

local function pickNetwork(p1)
	-- upvalues: WithRetryModule (copy), CreateRequestInternalNetworkModule (copy), v1 (ref), defaultNetwork (copy)
	local Network = p1.network
	
	if typeof(p1.retry) == "table" then
		return WithRetryModule(Network or CreateRequestInternalNetworkModule(), p1.retry)
	end
	if Network ~= nil then
		return Network
	end
	if p1.retry == false then
		return CreateRequestInternalNetworkModule()
	end
	return defaultNetwork()
end

local function asBuffer(ResponseBody)
	if typeof(ResponseBody) == "buffer" then
		return ResponseBody
	else
		return buffer.fromstring(ResponseBody or "")
	end
end

local function buildProtobufDecoder(p1)
	-- upvalues: IsSuccessFunction (copy), asBuffer (copy)
	return function(p2)
		-- upvalues: IsSuccessFunction (upval), p1 (copy), asBuffer (upval)
		if IsSuccessFunction(p2.statusCode) then
			return p1(asBuffer(p2.responseBody)), nil, nil
		else
			return nil, `http {p2.statusCode}`, p2.statusCode
		end
	end
end

local function resolveStatusCodeActions(StatusCodeActions) --[[ Line: 55 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: StatusCodeActionsModule (copy)
	local SnapshotResult = StatusCodeActionsModule.snapshot()
	
	if SnapshotResult == nil then
		return StatusCodeActions
	end
	if StatusCodeActions ~= nil then
		for i, StatusCodeAction in StatusCodeActions do
			SnapshotResult[i] = StatusCodeAction
		end
	end
	return SnapshotResult
end

return function(p1)
	-- upvalues: EncodersModule (copy), IsSuccessFunction (copy), asBuffer (copy), DecodersModule (copy), CreateRequestModule (copy), WithRetryModule (copy), CreateRequestInternalNetworkModule (copy), v1 (ref), StatusCodeActionsModule (copy), defaultNetwork (copy), resolveStatusCodeActions (copy)
	local ResponseEncoding = p1.responseEncoding or "json"
	local XProtobuf = if (p1.requestEncoding or "json") == "protobuf" then EncodersModule.encodeRaw("application/x-protobuf") else nil
	local DecodeLegacyJsonResult = nil
	
	if ResponseEncoding == "protobuf" then
		local DecodeFunction = p1.decode
		
		DecodeLegacyJsonResult = function(p2)
			-- upvalues: IsSuccessFunction (upval), DecodeFunction (copy), asBuffer (upval)
			if IsSuccessFunction(p2.statusCode) then
				return DecodeFunction(asBuffer(p2.responseBody)), nil, nil
			else
				return nil, `http {p2.statusCode}`, p2.statusCode
			end
		end
	else
		DecodeLegacyJsonResult = if p1.legacy then DecodersModule.decodeLegacyJson(p1.decode) else DecodersModule.decodeJson(p1.decode)
	end
	local T = {}
	local Network = p1.network
	local WithRetryModuleResult = nil
	
	if typeof(p1.retry) == "table" then
		WithRetryModuleResult = WithRetryModule(Network or CreateRequestInternalNetworkModule(), p1.retry)
	elseif Network == nil then
		if p1.retry == false then
			WithRetryModuleResult = CreateRequestInternalNetworkModule()
		else
			WithRetryModuleResult = defaultNetwork()
		end
	else
		WithRetryModuleResult = Network
	end
	T.networkImpl = WithRetryModuleResult
	T.method = p1.method
	T.url = p1.url
	T.body = p1.body
	T.headers = p1.headers
	T.encode = XProtobuf
	T.decode = DecodeLegacyJsonResult
	T.analyticsKey = p1.analyticsKey
	T.analytics = p1.analytics
	local StatusCodeActions = p1.statusCodeActions
	local ResolveStatusCodeActionsResult = resolveStatusCodeActions(StatusCodeActions)
	T.statusCodeActions = ResolveStatusCodeActionsResult
	T.onMessage = p1.onMessage
	T.priority = p1.priority
	
	return CreateRequestModule(T)
end