local _ = require(script.Parent.types)

local function _(p1)
	local _DateTime = DateTime.fromIsoDate(p1)
	
	return if _DateTime == nil then nil else _DateTime.UnixTimestampMillis
end

return {
	isLive = function(p1, p2): boolean
		if p1 == nil then
			return false
		else
			local _DateTime = DateTime.fromIsoDate(p1.startUtc)
			local UnixTimestampMillis = if _DateTime == nil then nil else _DateTime.UnixTimestampMillis
			local _DateTime1 = DateTime.fromIsoDate(p1.endUtc)
			local UnixTimestampMillis1 = if _DateTime1 == nil then nil else _DateTime1.UnixTimestampMillis
			
			return UnixTimestampMillis ~= nil and UnixTimestampMillis1 ~= nil and (UnixTimestampMillis <= p2 and p2 < UnixTimestampMillis1)
		end
	end,
	millisUntilChange = function(p1, p2)
		if p1 == nil then
			return nil
		else
			local _DateTime = DateTime.fromIsoDate(p1.startUtc)
			local UnixTimestampMillis = if _DateTime == nil then nil else _DateTime.UnixTimestampMillis
			local _DateTime1 = DateTime.fromIsoDate(p1.endUtc)
			local UnixTimestampMillis1 = if _DateTime1 == nil then nil else _DateTime1.UnixTimestampMillis
			
			return if UnixTimestampMillis == nil or UnixTimestampMillis1 == nil or UnixTimestampMillis1 <= UnixTimestampMillis then nil elseif p2 < UnixTimestampMillis then UnixTimestampMillis - p2 elseif p2 < UnixTimestampMillis1 then UnixTimestampMillis1 - p2 else nil
		end
	end
}