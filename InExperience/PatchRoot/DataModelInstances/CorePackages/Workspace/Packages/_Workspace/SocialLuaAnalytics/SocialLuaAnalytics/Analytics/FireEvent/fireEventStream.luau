-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local Parent = script.Parent.Parent.Parent
local Parent1 = Parent.Parent
local Llama = require(Parent.dependencies).llama
local _ = require(script.Parent.Parent.Types)
local ToStringAdditionalArgsModule = require(script.Parent.toStringAdditionalArgs)
local GetEventInfoModule = require(script.Parent.getEventInfo)
local OptionallyLogModule = require(script.Parent.optionallyLog)
local IsEnumModule = require(script.Parent.Parent.Parent.Utils.isEnum)
local DashModule = require(Parent1.Dash)
local FFlagPymkCarouselExtendProps = require(Parent1.SharedFlags).FFlagPymkCarouselExtendProps

local function _(p1)
	-- upvalues: Llama (copy), IsEnumModule (copy)
	return Llama.Dictionary.map(p1 or {}, function(p2)
		-- upvalues: IsEnumModule (upval)
		if IsEnumModule(p2) then
			return p2.rawValue()
		else
			return p2
		end
	end)
end

local function v11(p1, FormatRulesForAdditionalInfo)
	-- upvalues: Llama (copy)
	if p1 and FormatRulesForAdditionalInfo then
		return Llama.Dictionary.map(p1, function(p2, p3)
			-- upvalues: FormatRulesForAdditionalInfo (copy), Llama (upval)
			local FormatRulesForAdditional = FormatRulesForAdditionalInfo[p3]
			
			return if FormatRulesForAdditional then if type(FormatRulesForAdditional) == "function" then FormatRulesForAdditional(p2) else p2 else Llama.None
		end)
	else
		return {}
	end
end

local function v12(p1): string
	-- upvalues: ToStringAdditionalArgsModule (copy)
	return string.format("context: (%s), eventName: (%s), additionalInfo: (%s)", p1.context, p1.eventType, ToStringAdditionalArgsModule(p1.additionalInfo))
end

local function v13(p1, p2)
	return function(p3)
		-- upvalues: p2 (copy), p1 (copy)
		if p2 then
			p1:sendEventDeferred(p3.context, p3.eventType, p3.additionalInfo)
			
			return p3
		else
			p1:setRBXEventStream(p3.context, p3.eventType, p3.additionalInfo)
			
			return p3
		end
	end
end

return function(p1)
	-- upvalues: GetEventInfoModule (copy), v13 (copy), DashModule (copy), OptionallyLogModule (copy), v12 (copy), FFlagPymkCarouselExtendProps (copy), Llama (copy), IsEnumModule (copy), v11 (copy)
	local EventInfoModule = GetEventInfoModule(p1.eventList)
	
	return function(p2, p3)
		-- upvalues: EventInfoModule (copy), v13 (upval), p1 (copy), DashModule (upval), OptionallyLogModule (upval), v12 (upval), FFlagPymkCarouselExtendProps (upval), Llama (upval), IsEnumModule (upval), v11 (upval)
		local EventInfoModuleResult = EventInfoModule(p2)
		local InfoForAllEvents = if p1.getInfoForAllEvents then p1.getInfoForAllEvents() else p1.infoForAllEvents
		local EventStreamImpl = p1.eventStreamImpl
		local ShouldUseSendEventDeferred = p1.shouldUseSendEventDeferred
		DashModule.pipe(function(p4)
			-- upvalues: ShouldUseSendEventDeferred (copy), EventStreamImpl (copy)
			if ShouldUseSendEventDeferred then
				EventStreamImpl:sendEventDeferred(p4.context, p4.eventType, p4.additionalInfo)
				
				return p4
			else
				EventStreamImpl:setRBXEventStream(p4.context, p4.eventType, p4.additionalInfo)
				
				return p4
			end
		end, OptionallyLogModule(p1.loggerImpl, v12))({
			context = if FFlagPymkCarouselExtendProps and p1.context then p1.context else EventInfoModuleResult.context,
			eventType = EventInfoModuleResult.eventType,
			additionalInfo = Llama.Dictionary.join(InfoForAllEvents or {}, Llama.Dictionary.map(EventInfoModuleResult.additionalInfo or {}, function(p4)
				-- upvalues: IsEnumModule (upval)
				if IsEnumModule(p4) then
					return p4.rawValue()
				else
					return p4
				end
			end), v11(p3, EventInfoModuleResult.formatRulesForAdditionalInfo))
		})
		
		return p2, p3
	end
end