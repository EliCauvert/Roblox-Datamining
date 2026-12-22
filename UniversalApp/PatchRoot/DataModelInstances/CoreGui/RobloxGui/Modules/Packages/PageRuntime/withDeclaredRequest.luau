local Parent = script:FindFirstAncestor("PageRuntime").Parent
local PageRuntimeErrorsModule = require(Parent.PageRuntime.Generated.PageRuntimeErrors)
local BuildPageRequestModule = require(script.Parent.buildPageRequest)
local CommitPageSessionModule = require(script.Parent.commitPageSession)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local ReadHostFlagsModule = require(script.Parent.readHostFlags)

return function(p1, RouteParameters, p2)
	-- upvalues: ReadHostFlagsModule (copy), GetRuntimeHostFunction (copy), BuildPageRequestModule (copy), CommitPageSessionModule (copy), PageRuntimeErrorsModule (copy)
	local RequestOptions = p1.requestOptions
	
	if RequestOptions == nil then
		return p2
	else
		local config = {
			readScopeField = nil,
			ownedFields = nil,
			routeParameters = RouteParameters,
			flags = ReadHostFlagsModule,
			systemInfo = function()
				-- upvalues: GetRuntimeHostFunction (upval)
				return GetRuntimeHostFunction().device.systemInfo()
			end,
			popPrefetchSessionId = function(p3)
				-- upvalues: GetRuntimeHostFunction (upval)
				return GetRuntimeHostFunction().prefetch.popPendingSessionId(p3)
			end
		}
		local SessionId = nil
		local v1 = nil
		local Commit = if RequestOptions.session then RequestOptions.session.commit else nil
		
		return table.freeze({
			encoding = p2.encoding,
			encodeRequest = function(_, _, _, p3)
				-- upvalues: BuildPageRequestModule (upval), RequestOptions (copy), config (copy), SessionId (ref)
				local PageRequestModule = BuildPageRequestModule(RequestOptions, config, {
					nextPage = false,
					cause = p3.cause,
					refresh = p3.refresh,
					input = p3.input,
					item = if p3.item then p3.item.key else nil
				})
				SessionId = PageRequestModule.sessionId
				
				return { request = PageRequestModule.fields }
			end,
			decode = p2.decode,
			apply = function(p3, p4)
				-- upvalues: v1 (ref), p2 (copy)
				v1 = p3
				
				return (p2.apply(p3, p4))
			end,
			snapshot = p2.snapshot,
			recover = p2.recover,
			onSettled = function(p3)
				-- upvalues: Commit (copy), v1 (ref), CommitPageSessionModule (upval), RequestOptions (copy), SessionId (ref), PageRuntimeErrorsModule (upval)
				if Commit ~= nil and p3.isOk then
					local v2 = if typeof(v1) == "table" then v1[Commit.requestIdField] else nil
					CommitPageSessionModule(RequestOptions.session, if typeof(v2) == "string" then v2 else nil, SessionId, function(p4)
						-- upvalues: PageRuntimeErrorsModule (upval)
						PageRuntimeErrorsModule.report("sessionCommit", tostring(p4), { source = "PageRuntime.withDeclaredRequest" })
					end)
					
					return
				end
			end
		})
	end
end