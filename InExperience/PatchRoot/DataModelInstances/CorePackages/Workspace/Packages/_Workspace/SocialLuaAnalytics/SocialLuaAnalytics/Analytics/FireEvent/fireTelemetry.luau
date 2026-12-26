-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.7ms ]]

local SocialLuaAnalytics = script:FindFirstAncestor("SocialLuaAnalytics")
local Parent = SocialLuaAnalytics.Parent
local CryoModule = require(Parent.Cryo)
local DashModule = require(Parent.Dash)
local SupportedTelemetryBackendsModule = require(SocialLuaAnalytics.Analytics.Enums.SupportedTelemetryBackends)
local _ = require(SocialLuaAnalytics.Analytics.Enums.Contexts)
local _ = require(script.Parent.Parent.Types)
local TelemetryService = nil

local function getDefaultTelemetryService() --[[ Line: 14 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: TelemetryService (ref)
	if TelemetryService == nil then
		TelemetryService = game:GetService("TelemetryService")
	end
	return TelemetryService
end

local function _(p1, TelemetryPipeline)
	-- upvalues: CryoModule (copy), DashModule (copy)
	return function(p2, IncrementValue, CustomFields, Ctx)
		-- upvalues: p1 (copy), CryoModule (upval), TelemetryPipeline (copy), DashModule (upval)
		if p1 then
			local JoinResult = CryoModule.Dictionary.join(p2, (if type(IncrementValue) == "string" or type(IncrementValue) == "number" then { value = IncrementValue } else IncrementValue) or {}, CustomFields or {})
			
			if Ctx then
				JoinResult.ctx = Ctx
			end
			JoinResult.telemetryPipeline = TelemetryPipeline
			p1:info(DashModule.pretty(JoinResult))
		end
	end
end

return function(p1)
	-- upvalues: CryoModule (copy), DashModule (copy), TelemetryService (ref), SupportedTelemetryBackendsModule (copy), getDefaultTelemetryService (copy)
	return function(Text, p2, p3, p4)
		-- upvalues: p1 (copy), CryoModule (upval), DashModule (upval), TelemetryService (upval), SupportedTelemetryBackendsModule (upval), getDefaultTelemetryService (upval)
		local Defaults = p1.eventList.defaults
		local Event = p1.eventList[Text]
		local IsShouldUseTelemetryService = p1.shouldUseTelemetryService == true
		local TelemetryService1: string = if IsShouldUseTelemetryService then "TelemetryService" else "LoggingProtocol"
		local LoggerImpl = p1.loggerImpl
		
		local function v16(p5, IncrementValue, CustomFields, Ctx)
			-- upvalues: LoggerImpl (copy), CryoModule (upval), TelemetryService1 (copy), DashModule (upval)
			if LoggerImpl then
				local JoinResult = CryoModule.Dictionary.join(p5, (if type(IncrementValue) == "string" or type(IncrementValue) == "number" then { value = IncrementValue } else IncrementValue) or {}, CustomFields or {})
				
				if Ctx then
					JoinResult.ctx = Ctx
				end
				JoinResult.telemetryPipeline = TelemetryService1
				LoggerImpl:info(DashModule.pretty(JoinResult))
			end
		end
		local TelemetryServiceImpl = nil
		
		if IsShouldUseTelemetryService then
			TelemetryServiceImpl = p1.telemetryServiceImpl
			
			if not TelemetryServiceImpl then
				TelemetryServiceImpl = getDefaultTelemetryService()
			end
		else
			TelemetryServiceImpl = nil
		end
		local CustomFields = nil
		local IncrementValue = nil
		local Data = nil
		for _, Value in Event.backendsList do
			IncrementValue = Value.incrementValue or 1
			Data = {
				eventName = if Value.overrideName then Value.overrideName(p2) else Text,
				backends = { Value.type },
				throttlingPercentage = math.clamp(Value.throttlingThousandths or (Event.throttlingThousandths or Defaults.throttlingThousandths), 0, 10000),
				lastUpdated = Event.lastUpdated,
				description = Event.description,
				links = Event.links or Defaults.links
			}
			CustomFields = {}
			
			if p1.getInfoForAllEvents then
				CustomFields = CryoModule.Dictionary.join(CustomFields, (p1.getInfoForAllEvents()))
			end
			if Value.format then
				assert(Value.dynamicCustomFields == nil, "Cannot use dynamicCustomFields with format")
				assert(Value.staticCustomFields == nil, "Cannot use staticCustomFields with format")
				CustomFields = Value.format(p2, p3 or {})
			else
				if Value.dynamicCustomFields and p2 then
					for i, DynamicCustomField in Value.dynamicCustomFields do
						if p2[i] then
							CustomFields[i] = DynamicCustomField(p2[i])
						end
					end
				end
				if Value.staticCustomFields then
					CustomFields = CryoModule.Dictionary.join(CustomFields, Value.staticCustomFields)
				end
			end
			if Value.type == SupportedTelemetryBackendsModule.Points then
				p1.telemetryImpl:logRobloxTelemetryEvent(Data, Value.standardizedFields, CustomFields)
				v16(Data, Value.standardizedFields, CustomFields)
			elseif Value.type == SupportedTelemetryBackendsModule.RobloxTelemetryStat then
				if not p2 or not p2.statValue then
					Data.backends = { SupportedTelemetryBackendsModule.RobloxTelemetryCounter }
					Data.eventName = Text .. "MissingStatValue"
					
					if IsShouldUseTelemetryService then
						TelemetryServiceImpl:LogCounter(Data, {
							standardizedFields = Value.standardizedFields,
							customFields = CustomFields
						}, IncrementValue)
					else
						p1.telemetryImpl:logRobloxTelemetryCounter(Data, IncrementValue, CustomFields)
					end
					v16(Data, IncrementValue, CustomFields)
					break
				end
				if IsShouldUseTelemetryService then
					TelemetryServiceImpl:LogStat(Data, {
						standardizedFields = Value.standardizedFields,
						customFields = CustomFields
					}, p2.statValue)
				else
					p1.telemetryImpl:logRobloxTelemetryStat(Data, p2.statValue, CustomFields)
				end
				v16(Data, p2.statValue, CustomFields)
			elseif Value.type == SupportedTelemetryBackendsModule.RobloxTelemetryCounter then
				if IsShouldUseTelemetryService then
					TelemetryServiceImpl:LogCounter(Data, {
						standardizedFields = Value.standardizedFields,
						customFields = CustomFields
					}, IncrementValue)
				else
					p1.telemetryImpl:logRobloxTelemetryCounter(Data, IncrementValue, CustomFields)
				end
				v16(Data, IncrementValue, CustomFields)
			elseif Value.type == SupportedTelemetryBackendsModule.EventIngest then
				if IsShouldUseTelemetryService then
					TelemetryServiceImpl:LogEvent(Data, {
						eventContext = p4 or CustomFields.eventContext,
						standardizedFields = Value.standardizedFields,
						customFields = CustomFields
					})
				else
					p1.telemetryImpl:logRobloxTelemetryEvent(Data, Value.standardizedFields, CustomFields, p4 or CustomFields.eventContext)
				end
				v16(Data, p2, CustomFields, p4 or CustomFields.eventContext)
			end
		end
	end
end