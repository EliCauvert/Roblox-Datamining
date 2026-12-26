-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return function(p1, p2, p3)
	local AbsoluteUnixTimestampMillis = math.abs(p1 - (p2 or DateTime.now().UnixTimestampMillis))
	
	return DateTime.fromUnixTimestampMillis(p1):FormatLocalTime(if AbsoluteUnixTimestampMillis >= 31536000000 then "MMM D, YYYY, LT" elseif AbsoluteUnixTimestampMillis >= 432000000 then "MMM D, LT" elseif AbsoluteUnixTimestampMillis >= 86400000 then "dddd LT" else "LT", p3 or "en-us")
end