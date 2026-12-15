local config = {
	message = "m",
	enum = "e",
	string = "s",
	bytes = "y",
	bool = "b",
	int32 = "i",
	int64 = "l",
	uint32 = "u",
	float = "f",
	double = "d"
}
local t = {}

for i, value in config do
	t[value] = i
end
return {
	KIND_CODES = config,
	jsonNameOf = function(Text: string): string
		return (string.gsub(Text, "_(.)", string.upper))
	end,
	splitMessage = function(Text: string)
		local FoundAt: number? = string.find(Text, "|", 1, true)
		
		if FoundAt == nil then
			error(`malformed message spec {Text}`)
		end
		return string.sub(Text, 1, FoundAt - 1), (string.sub(Text, FoundAt + 1))
	end,
	parseFields = function(Text: string)
		-- upvalues: t (copy)
		local List = {}
		
		if Text == "" then
			return List
		end
		for i in string.gmatch(Text, "[^;]+") do
			local Match, Match2, Match3, Match4, Match5, Match6 = string.match(i, "^(%d+),([^,]+),([^,]*),(%a),([^,]*),([^,]*)$")
			local Entry = Match4 and t[Match4]
			
			if Match == nil or Match2 == nil or Match3 == nil or Entry == nil then
				error(`malformed field spec {i}`)
			end
			table.insert(List, {
				number = tonumber(Match),
				name = Match2,
				jsonName = if Match3 == "" then string.gsub(Match2, "_(.)", string.upper) else Match3,
				kind = Entry,
				typeName = if Match5 == "" then nil else Match5,
				label = if Match6 == "" then nil else Match6
			})
		end
		return List
	end,
	parseEnum = function(Text: string)
		local List = {}
		
		for i in string.gmatch(Text, "[^,]+") do
			local Match, Match2 = string.match(i, "^([^=]+)=(%-?%d+)$")
			
			if Match == nil or Match2 == nil then
				error(`malformed enum spec {i}`)
			end
			table.insert(List, { name = Match, number = tonumber(Match2) })
		end
		return List
	end
}