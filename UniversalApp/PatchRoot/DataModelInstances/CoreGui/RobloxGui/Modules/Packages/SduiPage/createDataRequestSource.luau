local Parent = script:FindFirstAncestor("SduiPage").Parent
local BuildPageRequestModule = require(Parent.PageRuntime.buildPageRequest)
local CommitPageSessionModule = require(Parent.PageRuntime.commitPageSession)
local RouteParameterKeySuffixModule = require(Parent.PageRuntime.routeParameterKeySuffix)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local ReadHostFlagsModule = require(Parent.PageRuntime.readHostFlags)

return function(Definition, p1, p2, RouteParameters, p3, p4, Callback)
	-- upvalues: BuildPageRequestModule (copy), ReadHostFlagsModule (copy), GetRuntimeHostFunction (copy), Parent (copy), CommitPageSessionModule (copy), RouteParameterKeySuffixModule (copy)
	local v1 = nil
	local Session = p3.session
	local RequestFields = if p2 then p2.requestFields else nil
	local SessionId = nil
	
	local function buildFields(p5)
		-- upvalues: BuildPageRequestModule (upval), p3 (copy), RouteParameters (copy), ReadHostFlagsModule (upval), GetRuntimeHostFunction (upval), RequestFields (copy), SessionId (ref)
		local PageRequestModule = BuildPageRequestModule(p3, {
			readScopeField = nil,
			routeParameters = RouteParameters,
			flags = ReadHostFlagsModule,
			systemInfo = function()
				-- upvalues: GetRuntimeHostFunction (upval)
				return GetRuntimeHostFunction().device.systemInfo()
			end,
			ownedFields = RequestFields,
			popPrefetchSessionId = function(p6)
				-- upvalues: GetRuntimeHostFunction (upval)
				return GetRuntimeHostFunction().prefetch.popPendingSessionId(p6)
			end
		}, {
			nextPage = false,
			cause = p5 and p5.cause or "mount",
			refresh = p5 ~= nil and p5.refresh,
			input = if p5 then p5.input else nil
		})
		SessionId = PageRequestModule.sessionId
		
		return PageRequestModule.fields
	end
	
	local function dataResource()
		-- upvalues: v1 (ref), Parent (upval), buildFields (copy), dataResource (copy), Session (copy), CommitPageSessionModule (upval), SessionId (ref), p4 (copy), Callback (copy), p2 (copy), Definition (copy), p1 (copy), RouteParameterKeySuffixModule (upval), p3 (copy), RouteParameters (copy)
		local Page = v1
		
		if Page == nil then
			local v2 = require(Parent.PageRuntime.createJsonAdapter)()
			local config = {
				encoding = v2.encoding,
				encodeRequest = function(_, _, _, p5)
					-- upvalues: buildFields (upval)
					return { request = buildFields(p5) }
				end,
				decode = v2.decode,
				apply = v2.apply,
				snapshot = v2.snapshot,
				recover = v2.recover,
				onSettled = function(p5)
					-- upvalues: dataResource (upval), Session (upval), CommitPageSessionModule (upval), SessionId (upval), p4 (upval), Callback (upval)
					if p5.isOk then
						local DataResult = dataResource().data(false)
						local Commit = if Session then Session.commit else nil
						local DataResultEntry = if DataResult and Commit then DataResult[Commit.requestIdField] else nil
						CommitPageSessionModule(Session, if type(DataResultEntry) == "string" then DataResultEntry else nil, SessionId, p4)
					end
					if Callback then
						local Response = p5.response
						Callback(p5.isOk, if Response then Response.statusCode else nil)
					end
				end
			}
			local BeforePageBuild = if p2 then p2.beforePageBuild else nil
			Page = require(Parent.PageRuntime.createPage).createPage({
				definition = Definition,
				adapter = table.freeze(config),
				key = `{p1}#data{RouteParameterKeySuffixModule(p3, RouteParameters) or ""}`,
				beforePageBuild = if BeforePageBuild then function(p5, p6)
					-- upvalues: BeforePageBuild (copy), RouteParameters (upval)
					if type(p5) == "table" then
						BeforePageBuild(p5, RouteParameters, p6)
					end
				end else nil
			})
			v1 = Page
		end
		return Page
	end
	
	local function isReady(): boolean
		-- upvalues: dataResource (copy)
		local DataResourceResult = dataResource()
		
		return DataResourceResult.uiStatus(false) == "Resolved" and DataResourceResult.data(false) ~= nil
	end
	
	return {
		read = function(p5)
			-- upvalues: dataResource (copy)
			return dataResource().data(p5)
		end,
		isReady = isReady,
		hasFailed = function(): boolean
			-- upvalues: dataResource (copy)
			return dataResource().uiStatus(false) == "Error"
		end,
		applyWith = table.freeze({
			begin = function(Cause, Input, p5)
				-- upvalues: dataResource (copy)
				local DataResourceResult = dataResource()
				
				return if p5 or DataResourceResult.uiStatus(false) == "Error" then DataResourceResult.refresh({ cause = Cause, input = Input }) else DataResourceResult.load(if Cause == "preload" or Cause == "account" then Cause else "mount")
			end,
			isReady = isReady
		})
	}
end