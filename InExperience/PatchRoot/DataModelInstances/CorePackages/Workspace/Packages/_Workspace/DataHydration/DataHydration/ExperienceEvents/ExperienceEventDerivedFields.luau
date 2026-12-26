-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.0ms ]]

local LocalizationService = game:GetService("LocalizationService")
local Parent = script:FindFirstAncestor("DataHydration").Parent
local _ = require(Parent.Signals)
local CreateCurrentTimeSignalFunction = require(Parent.SignalsUtils).createCurrentTimeSignal
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local EventStatusCheckIntervalSec = game:DefineFastInt("EventStatusCheckIntervalSec", 30)

local function parseIsoDateTime(EventStart) --[[ Line: 21 | Recovered 3 calls inlined by the compiler ]]
	if EventStart then
		local Success, Result = pcall(DateTime.fromIsoDate, EventStart)
		
		return if Success and Result ~= nil then Result else nil
	else
		return nil
	end
end

local function deriveFormattedStartDate(p1, p2)
	-- upvalues: LocalizationService (copy), parseIsoDateTime (copy)
	local EventStart = p1.eventStart
	local ParseIsoDateTimeResult = parseIsoDateTime(EventStart)
	if ParseIsoDateTimeResult then
		local RobloxLocaleId = LocalizationService.RobloxLocaleId
		local FormatLocalTimeResult = ParseIsoDateTimeResult:FormatLocalTime(if ParseIsoDateTimeResult:ToLocalTime().Year == DateTime.now():ToLocalTime().Year then "ddd, MMM DD" else "ll", RobloxLocaleId)
		local Lt = ParseIsoDateTimeResult:FormatLocalTime("LT", RobloxLocaleId)
		
		return p2:Format("Feature.VirtualEvents.Label.DateAtTime"):gsub("{date}", FormatLocalTimeResult):gsub("{time}", Lt)
	else
		return nil
	end
end

local EventStatus = require(script.Parent.ExperienceEventTypes).EventStatus

local function deriveFormattedRelativeTime(p1, p2, p3)
	-- upvalues: CreateCurrentTimeSignalFunction (copy), EventStatusCheckIntervalSec (copy), deriveFormattedStartDate (copy)
	local EventStartTimestamp = p1.eventStartTimestamp
	local EventEndTimestamp = p1.eventEndTimestamp
	
	if not EventStartTimestamp and not EventEndTimestamp then
		return nil
	end
	local v1 = CreateCurrentTimeSignalFunction(EventStatusCheckIntervalSec)(p2)
	
	if EventStartTimestamp and v1 < EventStartTimestamp then
		local EventStartTimestampDelta = EventStartTimestamp - v1
		
		if EventStartTimestampDelta >= 604800 then
			return deriveFormattedStartDate(p1, p3)
		end
		local Floored = math.floor(EventStartTimestampDelta / 86400)
		
		if Floored >= 2 then
			return p3:Format("Feature.VirtualEvents.Label.InDays"):gsub("{number}", (tostring(Floored)))
		elseif Floored == 1 then
			return p3:Format("Feature.VirtualEvents.Label.StartsInOneDay")
		else
			local Floored1 = math.floor(EventStartTimestampDelta / 3600)
			
			if Floored1 >= 2 then
				return p3:Format("Feature.VirtualEvents.Label.StartsInHours"):gsub("{number}", (tostring(Floored1)))
			elseif Floored1 == 1 then
				return p3:Format("Feature.VirtualEvents.Label.StartsInOneHour")
			else
				local Floored2 = math.floor(EventStartTimestampDelta / 60)
				
				if Floored2 >= 2 then
					return p3:Format("Feature.VirtualEvents.Label.StartsInMinutes"):gsub("{number}", (tostring(Floored2)))
				elseif Floored2 == 1 then
					return p3:Format("Feature.VirtualEvents.Label.StartsInOneMin")
				else
					return p3:Format("Feature.VirtualEvents.Label.StartsNow")
				end
			end
		end
	elseif EventEndTimestamp and EventEndTimestamp <= v1 then
		return p3:Format("Feature.VirtualEvents.Label.Ended")
	else
		return p3:Format("Feature.VirtualEvents.Label.HappeningNow")
	end
end

local function deriveEventStatus(p1, p2)
	-- upvalues: EventStatus (copy), CreateCurrentTimeSignalFunction (copy), EventStatusCheckIntervalSec (copy)
	local EventStartTimestamp = p1.eventStartTimestamp
	
	if EventStartTimestamp then
		local EventEndTimestamp = p1.eventEndTimestamp
		local v1 = CreateCurrentTimeSignalFunction(EventStatusCheckIntervalSec)(p2)
		
		return if v1 < EventStartTimestamp then if EventStartTimestamp - v1 <= 14400 then EventStatus.UpcomingImminent else EventStatus.Upcoming elseif EventEndTimestamp and EventEndTimestamp <= v1 then EventStatus.Elapsed elseif EventEndTimestamp and EventEndTimestamp - v1 <= 14400 then EventStatus.ElapsedImminent else EventStatus.Ongoing
	else
		return EventStatus.Upcoming
	end
end

local function deriveIsActive(p1, p2): boolean --[[ Line: 145 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: deriveEventStatus (copy), EventStatus (copy)
	local DeriveEventStatusResult = deriveEventStatus(p1, p2)
	
	return DeriveEventStatusResult == EventStatus.Ongoing or DeriveEventStatusResult == EventStatus.ElapsedImminent
end

local function deriveShareUrl(p1)
	-- upvalues: UrlBuilder (copy)
	local Id = p1.id
	
	if Id then
		return UrlBuilder.virtualevents.appsflyer({ eventId = tostring(Id) })
	else
		return nil
	end
end

return {
	enrichWithTimestamps = function(p1)
		-- upvalues: parseIsoDateTime (copy)
		local EventStart = p1.eventStart
		local ParseIsoDateTimeResult = parseIsoDateTime(EventStart)
		local EventEnd = p1.eventEnd
		local ParseIsoDateTimeResult1 = parseIsoDateTime(EventEnd)
		p1.eventStartTimestamp = if ParseIsoDateTimeResult then ParseIsoDateTimeResult.UnixTimestamp else nil
		p1.eventEndTimestamp = if ParseIsoDateTimeResult1 then ParseIsoDateTimeResult1.UnixTimestamp else nil
		
		return p1
	end,
	calculateDerivedField = function(p1, p2, p3, p4)
		-- upvalues: deriveFormattedStartDate (copy), deriveEventStatus (copy), EventStatus (copy), deriveFormattedRelativeTime (copy), deriveShareUrl (copy), deriveIsActive (copy)
		if not p2 then
			return nil
		elseif p1 == "formattedStartDate" then
			return deriveFormattedStartDate(p2, p4)
		elseif p1 == "eventStatus" then
			return (deriveEventStatus(p2, p3))
		elseif p1 == "isActive" then
			return deriveIsActive(p2, p3)
		elseif p1 == "formattedRelativeTime" then
			return deriveFormattedRelativeTime(p2, p3, p4)
		elseif p1 == "shareUrl" then
			return deriveShareUrl(p2)
		else
			return nil
		end
	end
}