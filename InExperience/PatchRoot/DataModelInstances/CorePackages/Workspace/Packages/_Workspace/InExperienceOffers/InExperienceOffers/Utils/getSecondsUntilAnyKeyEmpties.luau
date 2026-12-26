-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local InExperienceOffers = script:FindFirstAncestor("InExperienceOffers")
local OffersDebugLoggerModule = require(InExperienceOffers.Internal.OffersDebugLogger)
local OfferStatusModule = require(InExperienceOffers.Enums.OfferStatus)
local _ = require(InExperienceOffers.Types)

local function secondsUntilExpiry(p1, p2) --[[ Line: 11 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: OfferStatusModule (copy)
	if p1.offerStatus ~= OfferStatusModule.Available then
		return nil
	end
	local ExpirationTimeInUTC = p1.expirationTimeInUTC
	local _DateTime = if ExpirationTimeInUTC == nil then nil else DateTime.fromIsoDate(ExpirationTimeInUTC)
	
	if _DateTime == nil then
		return nil
	else
		local UnixTimestampMillisRatio = (_DateTime.UnixTimestampMillis - p2) / 1000
		
		return if UnixTimestampMillisRatio > 0 then UnixTimestampMillisRatio else nil
	end
end

local function keyEmptiesInSeconds(List, UnixTimestampMillis)
	-- upvalues: OfferStatusModule (copy), secondsUntilExpiry (copy)
	local v1 = nil
	
	for _, Value in List do
		local SecondsUntilExpiryResult = secondsUntilExpiry(Value, UnixTimestampMillis)
		if SecondsUntilExpiryResult ~= nil and (v1 == nil or v1 < SecondsUntilExpiryResult) then
			v1 = SecondsUntilExpiryResult
		end
	end
	return v1
end

return function(List)
	-- upvalues: keyEmptiesInSeconds (copy), OffersDebugLoggerModule (copy)
	local UnixTimestampMillis = DateTime.now().UnixTimestampMillis
	local v2 = nil
	
	for _, Value in List do
		local KeyEmptiesInSecondsResult = keyEmptiesInSeconds(Value, UnixTimestampMillis)
		
		if KeyEmptiesInSecondsResult ~= nil and (v2 == nil or KeyEmptiesInSecondsResult < v2) then
			v2 = KeyEmptiesInSecondsResult
		end
	end
	OffersDebugLoggerModule.logLazy(function(): string
		-- upvalues: v2 (ref)
		return string.format("getSecondsUntilAnyKeyEmpties return %s", (tostring(v2)))
	end)
	
	return v2
end