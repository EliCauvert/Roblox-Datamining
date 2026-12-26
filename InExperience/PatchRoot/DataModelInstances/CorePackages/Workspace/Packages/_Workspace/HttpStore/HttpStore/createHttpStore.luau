-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Parent = script.Parent
local Parent1 = Parent.Parent
local InternalHttpStoreModule = require(Parent1.InternalHttpStore)
local _ = require(Parent1.Signals)
local CreateErrorStatusHandlerModule = require(Parent.Handlers.createErrorStatusHandler)
local GetHttpStoreFunction = InternalHttpStoreModule.GetHttpStore
local _ = require(Parent.Types)
local HttpSessionTrackerModule = require(Parent.HttpSessionTracker)

return function(p1, p2)
	-- upvalues: GetHttpStoreFunction (copy), HttpSessionTrackerModule (copy), CreateErrorStatusHandlerModule (copy)
	local HttpStore = GetHttpStoreFunction(p2)
	local T = {}
	
	return {
		fetch = function(p3, p4)
			-- upvalues: HttpSessionTrackerModule (upval), T (copy), HttpStore (copy), CreateErrorStatusHandlerModule (upval), p1 (copy)
			local CurrentSessionResult = HttpSessionTrackerModule.currentSession()
			
			if T[CurrentSessionResult] == nil then
				T[CurrentSessionResult] = {}
			end
			local FetchResult, FetchResult2 = HttpStore.fetch(p3, p4)
			local GetFetchSignal = CreateErrorStatusHandlerModule(p1)(FetchResult)
			T[CurrentSessionResult][p3] = {
				getFetchSignal = GetFetchSignal,
				cancelRequest = FetchResult2
			}
			
			return GetFetchSignal, FetchResult2
		end,
		cancelAll = function()
			-- upvalues: HttpSessionTrackerModule (upval), T (copy)
			local CurrentSessionResult = HttpSessionTrackerModule.currentSession()
			
			if T[CurrentSessionResult] then
				for _, Value in T[CurrentSessionResult] do
					Value.cancelRequest()
				end
			end
			T[CurrentSessionResult] = nil
			HttpSessionTrackerModule.cancelAll()
			T[HttpSessionTrackerModule.currentSession()] = {}
		end
	}
end