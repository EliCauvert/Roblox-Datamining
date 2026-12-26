-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local AppStoreAgeSignalsManager = script:FindFirstAncestor("AppStoreAgeSignalsManager")
local PromiseModule = require(AppStoreAgeSignalsManager.Parent.Promise)
local AppAgeSignalsServiceWrapperModule = require(script.Parent.AppAgeSignalsServiceWrapper)
local AppStoreAgeSignalsProviderModule = require(AppStoreAgeSignalsManager.Utils.AppStoreAgeSignalsProvider)
local AppAgeSignalsTelemetryConfigsModule = require(AppStoreAgeSignalsManager.Telemetry.AppAgeSignalsTelemetryConfigs)

return {
	requestAppAgeSignals = function()
		-- upvalues: AppAgeSignalsServiceWrapperModule (copy), PromiseModule (copy), AppStoreAgeSignalsProviderModule (copy), AppAgeSignalsTelemetryConfigsModule (copy)
		if AppAgeSignalsServiceWrapperModule.isAvailable() then
			return AppStoreAgeSignalsProviderModule.checkEligibility():andThen(function(Result)
				-- upvalues: PromiseModule (upval), AppAgeSignalsServiceWrapperModule (upval), AppStoreAgeSignalsProviderModule (upval), AppAgeSignalsTelemetryConfigsModule (upval)
				if Result.eligible then
					return AppAgeSignalsServiceWrapperModule.getAppAgeSignalsAsync():andThen(function(Result1)
						-- upvalues: AppStoreAgeSignalsProviderModule (upval), Result (copy)
						return AppStoreAgeSignalsProviderModule.publishResult(Result.signalSource, Result1, "Complete")
					end):catch(function(Err)
						-- upvalues: AppAgeSignalsTelemetryConfigsModule (upval), Result (copy), PromiseModule (upval)
						AppAgeSignalsTelemetryConfigsModule.reportError({
							error = tostring(Err),
							signalSource = Result.signalSource
						})
						
						return PromiseModule.reject(Err)
					end)
				else
					return PromiseModule.reject("User is not eligible for app age signals")
				end
			end)
		else
			return PromiseModule.reject("AppAgeSignalsService is not available")
		end
	end
}