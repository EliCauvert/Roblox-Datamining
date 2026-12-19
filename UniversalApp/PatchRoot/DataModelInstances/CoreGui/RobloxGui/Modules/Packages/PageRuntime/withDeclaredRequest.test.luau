local Parent = script:FindFirstAncestor("PageRuntime").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JsonAdapterModule = require(script.Parent.jsonAdapter)
local WithDeclaredRequestModule = require(script.Parent.withDeclaredRequest)
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)

local function _(RequestOptions)
	return { name = "Sample", requestOptions = RequestOptions }
end

local _ = function(p1)
	local EncodeRequestFunction = p1.encodeRequest
	assert(EncodeRequestFunction, "a declared request gives the adapter an encodeRequest")
	
	return EncodeRequestFunction(nil, nil, nil, { publish = nil, refresh = false, cause = "mount" })
end

DescribeFunction("withDeclaredRequest", function()
	-- upvalues: ItFunction (copy), Callback (copy), WithDeclaredRequestModule (copy), JsonAdapterModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD send the declared route parameter and literal fields on a JSON page", function()
		-- upvalues: Callback (upval), WithDeclaredRequestModule (upval), JsonAdapterModule (upval), ExpectFunction (upval)
		Callback()
		local EncodeRequestFunction = WithDeclaredRequestModule({
			name = "Sample",
			requestOptions = {
				requestFields = {
					sortId = { routeParameter = "sortId" },
					limit = { literal = 5 }
				}
			}
		}, { sortId = "top" }, JsonAdapterModule).encodeRequest
		assert(EncodeRequestFunction, "a declared request gives the adapter an encodeRequest")
		ExpectFunction(EncodeRequestFunction(nil, nil, nil, { publish = nil, refresh = false, cause = "mount" }).request).toEqual({ sortId = "top", limit = 5 })
	end)
	ItFunction("SHOULD commit the sent session id with the response's request id when the send settles ok", function()
		-- upvalues: Callback (upval), WithDeclaredRequestModule (upval), JsonAdapterModule (upval), ExpectFunction (upval)
		Callback()
		local Config = nil
		local Count = 0
		local Text = "none"
		local config = {
			get = function()
				-- upvalues: Text (ref)
				return Text
			end,
			refresh = function(): string
				-- upvalues: Count (ref), Text (ref)
				Count += 1
				Text = `s{Count}`
				
				return Text
			end,
			adopt = function(): boolean
				return true
			end,
			getCommitted = function()
				-- upvalues: Config (ref)
				return Config
			end,
			commit = function(RequestId, SessionId): boolean
				-- upvalues: Config (ref)
				Config = { requestId = RequestId, sessionId = SessionId }
				
				return true
			end
		}
		local Sample = WithDeclaredRequestModule({
			name = "Sample",
			requestOptions = {
				requestFields = { sessionId = { session = true } },
				session = {
					rotation = "perSend",
					getStore = function()
						-- upvalues: config (copy)
						return config
					end,
					commit = { requestIdField = "requestId" }
				}
			}
		}, {}, JsonAdapterModule)
		local OnSettledFunction: (any) -> () = Sample.onSettled
		assert(OnSettledFunction, "a declared commit gives the adapter an onSettled")
		local EncodeRequestFunction = Sample.encodeRequest
		assert(EncodeRequestFunction, "a declared request gives the adapter an encodeRequest")
		ExpectFunction(EncodeRequestFunction(nil, nil, nil, { publish = nil, refresh = false, cause = "mount" }).request).toEqual({ sessionId = "s1" })
		Sample.apply({ requestId = "r1" }, nil)
		OnSettledFunction({ isOk = false })
		ExpectFunction(Config).toBeNil()
		OnSettledFunction({ isOk = true })
		ExpectFunction(Config).toEqual({ requestId = "r1", sessionId = "s1" })
	end)
end)