-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.9ms ]]

local ServerTriggeredModals = script:FindFirstAncestor("ServerTriggeredModals")
local Parent = ServerTriggeredModals.Parent
local ReactModule = require(Parent.React)
local SduiSharedUtilitiesModule = require(Parent.SduiSharedUtilities)
local SharedFlagsModule = require(Parent.SharedFlags)
local SduiFeatureEntryPoint = SduiSharedUtilitiesModule.SduiFeatureEntryPoint
local LoggerModule = require(ServerTriggeredModals.Logger)
local ReportPromptImpressionModule = require(ServerTriggeredModals.reportPromptImpression)
local SendModalImpressionEventFunction = require(Parent.ServerTriggeredModalImpressions).sendModalImpressionEvent
local PromptStyleModule = require(ServerTriggeredModals.SduiV2.PromptStyle)
local UsePromptEntriesModule = require(ServerTriggeredModals.SduiV2.usePromptEntries)
local UseModalSignalStoreModule = require(ServerTriggeredModals.SignalStores.useModalSignalStore)
local FFlagPromptsActionEventLoggingModule = require(ServerTriggeredModals.Flags.FFlagPromptsActionEventLogging)
local FFlagPromptsCoachmarkImpressionOnShow = SharedFlagsModule.FFlagPromptsCoachmarkImpressionOnShow

return ReactModule.memo(function(p1)
	-- upvalues: UseModalSignalStoreModule (copy), ReactModule (copy), UsePromptEntriesModule (copy), PromptStyleModule (copy), FFlagPromptsCoachmarkImpressionOnShow (copy), ReportPromptImpressionModule (copy), LoggerModule (copy), SendModalImpressionEventFunction (copy), SduiFeatureEntryPoint (copy), FFlagPromptsActionEventLoggingModule (copy)
	local SurfaceConfig = p1.surfaceConfig
	local HasShownKey = p1.hasShownKey
	local UseModalSignalStoreModuleResult = UseModalSignalStoreModule()
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult (copy), UseModalSignalStoreModuleResult (copy), HasShownKey (copy), UseStateResult2 (copy)
		if not UseStateResult and UseModalSignalStoreModuleResult.tryClaimPrimaryHandler(HasShownKey) then
			UseStateResult2(true)
		end
		return function()
			-- upvalues: UseStateResult (upval), UseModalSignalStoreModuleResult (upval), HasShownKey (upval)
			if UseStateResult then
				UseModalSignalStoreModuleResult.releasePrimaryHandler(HasShownKey)
			end
		end
	end, {
		UseStateResult,
		HasShownKey,
		UseModalSignalStoreModuleResult
	})
	local UsePromptEntriesModuleResult = UsePromptEntriesModule(SurfaceConfig.configKey, PromptStyleModule.Coachmark)
	
	if not FFlagPromptsCoachmarkImpressionOnShow then
		local UseMemoResult = ReactModule.useMemo(function(): string
			-- upvalues: UseStateResult (copy), UsePromptEntriesModuleResult (copy)
			if not UseStateResult then
				return ""
			end
			local List = {}
			
			for _, Value in UsePromptEntriesModuleResult do
				if Value.identifier and Value.title and Value.config then
					table.insert(List, `{Value.identifier}:{Value.title}`)
				end
			end
			return table.concat(List, "|")
		end, { UseStateResult, UsePromptEntriesModuleResult })
		ReactModule.useEffect(function()
			-- upvalues: UseMemoResult (copy), UsePromptEntriesModuleResult (copy), ReportPromptImpressionModule (upval), LoggerModule (upval), SendModalImpressionEventFunction (upval)
			if UseMemoResult == "" then return end
			for _, Value in UsePromptEntriesModuleResult do
				if Value.identifier and Value.title and Value.config then
					ReportPromptImpressionModule(Value.title, Value.identifier):catch(function()
						-- upvalues: LoggerModule (upval)
						LoggerModule:warning("Failed to report coachmark prompt impression")
					end)
					SendModalImpressionEventFunction(Value.identifier, Value.title)
				end
			end
		end, { UseMemoResult })
	end
	if not UseStateResult then
		return nil
	end
	local Elements = {}
	
	for _, Value in UsePromptEntriesModuleResult do
		if Value.config ~= nil and Value.identifier ~= nil and Value.title ~= nil then
			Elements[Value.identifier] = ReactModule.createElement(SduiFeatureEntryPoint, {
				shouldDisplayLoading = false,
				shouldDisplayError = false,
				configKey = SurfaceConfig.configKey,
				identifier = Value.identifier,
				appPage = SurfaceConfig.appPage,
				additionalAnalyticsData = if FFlagPromptsActionEventLoggingModule then {
					promptInstanceId = if Value.identifier then Value.identifier else nil
				} else nil,
				extraLocalProps = if FFlagPromptsCoachmarkImpressionOnShow then {
					onShown = function()
						-- upvalues: ReportPromptImpressionModule (upval), Value (copy), LoggerModule (upval), SendModalImpressionEventFunction (upval)
						ReportPromptImpressionModule(Value.title, Value.identifier):catch(function()
							-- upvalues: LoggerModule (upval)
							LoggerModule:warning("Failed to report coachmark prompt impression")
						end)
						SendModalImpressionEventFunction(Value.identifier, Value.title)
					end
				} else nil
			})
		end
	end
	return ReactModule.createElement(ReactModule.Fragment, nil, Elements)
end)