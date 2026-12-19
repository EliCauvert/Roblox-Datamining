local Parent = script:FindFirstAncestor("SduiPage").Parent
local SignalsModule = require(Parent.Signals)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local CreateFunction = require(Parent.PageRuntime.LoadTimer).create
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local GetSduiLoadTimerFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiLoadTimer
local GetSduiLoggerFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiLogger
local FetchSduiTemplatesModule = require(script.Parent.fetchSduiTemplates)
local SduiLoadTimerModule = require(script.Parent.sduiLoadTimer)

local function prewarm(p1, Callback1, Callback)
	-- upvalues: GetSduiLoadTimerFunction (copy), CreateFunction (copy), SduiLoadTimerModule (copy), GetRuntimeHostFunction (copy), FetchSduiTemplatesModule (copy), GetSduiLoggerFunction (copy), SduiErrorsModule (copy)
	local Entries = p1.entries
	local List = {}
	
	for _, entry in Entries do
		table.insert(List, entry.surfaceKey)
	end
	local Joined = table.concat(List, ",")
	local SduiRequestStatus = GetSduiLoadTimerFunction().SduiRequestStatus
	local CreateResult = CreateFunction()
	CreateResult.addSink(SduiLoadTimerModule.sink(`{Entries[1].surfaceKey}Prewarm`, GetRuntimeHostFunction().navigation.currentRoute(false) or ""))
	local WrapResult = SduiLoadTimerModule.wrap(CreateResult)
	WrapResult.start("preload")
	FetchSduiTemplatesModule.forSurfaces({
		isForced = true,
		request = p1.request,
		surfaces = Entries,
		loadTimer = WrapResult,
		isApplicable = Callback1
	}):andThen(function(Result)
		-- upvalues: Callback1 (copy), Callback (copy), WrapResult (copy), SduiRequestStatus (copy)
		if Result then
			if Callback1() then
				WrapResult.updateRequestStatus(SduiRequestStatus.LoadedFromNetwork)
				WrapResult.finish()
				
				return
			end
			return
		elseif Callback1() then
			Callback()
		end
	end, function()
		-- upvalues: Callback1 (copy), GetSduiLoggerFunction (upval), SduiErrorsModule (upval), Joined (copy), WrapResult (copy), SduiRequestStatus (copy)
		if Callback1() then
			GetSduiLoggerFunction().reportError(SduiErrorsModule.SduiErrorType.FailedToPrewarmTemplates, {
				message = `{Joined} launch templates could not be fetched or applied; the cached ones stay`,
				name = Joined
			}, Joined)
			WrapResult.updateRequestStatus(SduiRequestStatus.FailedToLoad)
			WrapResult.finish()
			
			return
		end
	end)
end

return function(Callback, p2)
	-- upvalues: GetRuntimeHostFunction (copy), prewarm (copy), SignalsModule (copy)
	local RuntimeHost = GetRuntimeHostFunction()
	local v1 = nil
	local Flag = false
	
	local function isLive(): boolean
		-- upvalues: Flag (ref)
		return not Flag
	end
	
	local Count = 0
	
	local function run(UserIdResult, p3)
		-- upvalues: v1 (ref), Count (ref), prewarm (upval), p2 (copy), isLive (copy), RuntimeHost (copy), run (copy)
		v1 = UserIdResult
		Count += 1
		local Count1: number = Count
		prewarm(p2, isLive, function()
			-- upvalues: p3 (copy), Count1 (copy), Count (upval), RuntimeHost (upval), UserIdResult (copy), run (upval)
			if p3 and Count1 == Count and RuntimeHost.identity.signInState(false) == "signedIn" and RuntimeHost.identity.userId(false) == UserIdResult then
				run(UserIdResult, false)
			end
		end)
	end
	
	local Effect = SignalsModule.createEffect(function(p3)
		-- upvalues: RuntimeHost (copy), v1 (ref), Callback (copy), p2 (copy), Count (ref), prewarm (upval), isLive (copy), run (copy)
		if RuntimeHost.identity.signInState(p3) ~= "signedIn" then
			v1 = nil
			
			return
		end
		local UserIdResult = RuntimeHost.identity.userId(p3)
		
		if UserIdResult ~= nil and UserIdResult ~= v1 and Callback(p3) and #p2.entries ~= 0 then
			v1 = UserIdResult
			Count += 1
			local Count1: number = Count
			local v2 = true
			prewarm(p2, isLive, function()
				-- upvalues: v2 (copy), Count1 (copy), Count (upval), RuntimeHost (upval), UserIdResult (copy), run (upval)
				if v2 and Count1 == Count and RuntimeHost.identity.signInState(false) == "signedIn" and RuntimeHost.identity.userId(false) == UserIdResult then
					run(UserIdResult, false)
				end
			end)
			
			return
		end
	end)
	
	return function()
		-- upvalues: Flag (ref), Effect (copy)
		Flag = true
		Effect()
	end
end