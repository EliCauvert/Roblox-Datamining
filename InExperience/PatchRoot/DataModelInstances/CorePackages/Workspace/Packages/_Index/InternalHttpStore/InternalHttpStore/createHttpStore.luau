-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Parent = script.Parent
local Parent1 = Parent.Parent
local SignalsModule = require(Parent1.Signals)
local FFlagDisableLegacyReportToDiagModule = require(Parent1.SharedFlags.FFlagDisableLegacyReportToDiag)
local HttpSessionTrackerModule = require(Parent.HttpSessionTracker)
local CreateFetchSignalModule = require(Parent.createFetchSignal)
local CreateCancelRequestHandlerModule = require(Parent.GlobalHandlers.createCancelRequestHandler)
local CreateNetworkStatsHandlerModule = require(Parent.GlobalHandlers.createNetworkStatsHandler)
local CreateGrafanaLoggingHandlerModule = require(Parent.GlobalHandlers.createGrafanaLoggingHandler)
local _ = require(Parent.HttpStoreTypes)
local T = {}

return function()
	-- upvalues: T (ref), CreateFetchSignalModule (copy), CreateCancelRequestHandlerModule (copy), FFlagDisableLegacyReportToDiagModule (copy), CreateNetworkStatsHandlerModule (copy), CreateGrafanaLoggingHandlerModule (copy), SignalsModule (copy), HttpSessionTrackerModule (copy)
	return {
		fetch = function(Key, p1)
			-- upvalues: T (upval), CreateFetchSignalModule (upval), CreateCancelRequestHandlerModule (upval), FFlagDisableLegacyReportToDiagModule (upval), CreateNetworkStatsHandlerModule (upval), CreateGrafanaLoggingHandlerModule (upval), SignalsModule (upval)
			if Key and T[Key] then
				return T[Key].getFetchSignal, T[Key].cancelRequest
			end
			local FetchSignalModule, FetchSignalModule2 = CreateFetchSignalModule(p1)
			local CancelRequestHandlerModule = CreateCancelRequestHandlerModule(FetchSignalModule)
			local NetworkStatsHandlerModule = if FFlagDisableLegacyReportToDiagModule then nil else CreateNetworkStatsHandlerModule(CancelRequestHandlerModule)
			local GrafanaLoggingHandlerModule = CreateGrafanaLoggingHandlerModule(CancelRequestHandlerModule)
			
			local function CancelRequest()
				-- upvalues: NetworkStatsHandlerModule (copy), GrafanaLoggingHandlerModule (copy), FetchSignalModule2 (copy)
				if NetworkStatsHandlerModule then
					NetworkStatsHandlerModule()
				end
				GrafanaLoggingHandlerModule()
				FetchSignalModule2()
			end
			
			if Key then
				local Effect = SignalsModule.createEffect(function(p2)
					-- upvalues: CancelRequestHandlerModule (ref), T (upval), Key (copy)
					local CancelRequestHandlerModuleResult = CancelRequestHandlerModule(p2)
					
					if CancelRequestHandlerModuleResult.status == "Success" or CancelRequestHandlerModuleResult.status == "Failed" then
						T[Key] = nil
					end
				end)
				
				CancelRequest = function()
					-- upvalues: Effect (copy), NetworkStatsHandlerModule (copy), GrafanaLoggingHandlerModule (copy), FetchSignalModule2 (copy), T (upval), Key (copy)
					Effect()
					
					if NetworkStatsHandlerModule then
						NetworkStatsHandlerModule()
					end
					GrafanaLoggingHandlerModule()
					FetchSignalModule2()
					T[Key] = nil
				end
				
				T[Key] = {
					getFetchSignal = CancelRequestHandlerModule,
					cancelRequest = CancelRequest
				}
			end
			return CancelRequestHandlerModule, CancelRequest
		end,
		cancelAll = function()
			-- upvalues: T (upval), HttpSessionTrackerModule (upval)
			for _, Value in T do
				Value.cancelRequest()
			end
			T = {}
			HttpSessionTrackerModule.cancelAll()
		end
	}
end