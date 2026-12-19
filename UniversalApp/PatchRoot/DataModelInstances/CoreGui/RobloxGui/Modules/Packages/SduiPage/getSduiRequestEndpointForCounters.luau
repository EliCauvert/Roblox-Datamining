return function(Text: string): string
	if Text == nil or Text == "" then
		return "unknown"
	end
	local Match: string? = string.match(string.gsub(Text, "^%a[%w+.%-]*://", ""), "^[^?#]*")
	
	if Match == nil or Match == "" then
		return "unknown"
	end
	local Match1, Match2 = string.match(Match, "^([^/]*)(.*)$")
	local List = {}
	
	for i in string.gmatch(Match2, "[^/]+") do
		table.insert(List, if string.match(i, "^%d+$") == nil then i else "{id}")
	end
	return `{Match1}/{table.concat(List, "/")}`
end