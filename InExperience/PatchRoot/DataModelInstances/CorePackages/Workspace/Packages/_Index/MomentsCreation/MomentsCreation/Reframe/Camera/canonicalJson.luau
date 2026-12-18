local config = {
	["\""] = "\\\"",
	["\\"] = "\\\\",
	["\b"] = "\\b",
	["\f"] = "\\f",
	["\n"] = "\\n",
	["\r"] = "\\r",
	["\t"] = "\\t"
}

local function _(Text: string): string
	-- upvalues: config (copy)
	return "\"" .. string.gsub(Text, "[\0-\31\"\\]", function(Text: string)
		-- upvalues: config (upval)
		return config[Text] or string.format("\\u%04x", string.byte(Text))
	end) .. "\""
end

local function encodeNumber(Value: number): string
	if Value ~= Value or Value == 1e999 or Value == -1e999 then
		error("canonicalJson: NaN and infinity have no JSON form", 0)
	end
	if Value == math.floor(Value) and math.abs(Value) < 9007199254740992 then
		return string.format("%d", Value)
	end
	local Formatted = string.format("%." .. 15 .. "g", Value)
	
	if tonumber(Formatted) == Value then
		return Formatted
	end
	local Formatted1 = string.format("%." .. 16 .. "g", Value)
	
	if tonumber(Formatted1) == Value then
		return Formatted1
	else
		local Formatted2 = string.format("%." .. 17 .. "g", Value)
		
		return if tonumber(Formatted2) == Value then Formatted2 else string.format("%.17g", Value)
	end
end

local _ = function(List): boolean
	local Count = 0
	
	for i in List do
		if type(i) ~= "number" then
			return false
		end
		Count += 1
	end
	return Count == #List
end

local function encodeValue(Text: string, p1: number)
	-- upvalues: config (copy), encodeNumber (copy), encodeValue (copy)
	if p1 > 16 then
		error("canonicalJson: value is nested too deeply", 0)
	end
	if type(Text) == "string" then
		return "\"" .. string.gsub(Text, "[\0-\31\"\\]", function(Text: string)
			-- upvalues: config (upval)
			return config[Text] or string.format("\\u%04x", string.byte(Text))
		end) .. "\""
	end
	if type(Text) == "number" then
		return encodeNumber(Text)
	end
	if type(Text) == "boolean" then
		return if Text then "true" else "false"
	end
	if type(Text) ~= "table" then
		error("canonicalJson: cannot serialize a " .. type(Text), 0)
		
		return
	end
	if next(Text) == nil then
		return "{}"
	end
	local List = {}
	local Count = 0
	local v1 = nil
	
	for i in Text do
		if type(i) == "number" then
			Count += 1
			continue
		else
			v1 = false
		end
		if v1 then
			for i1 = 1, #Text do
				List[i1] = encodeValue(Text[i1], p1 + 1)
			end
			return "[" .. table.concat(List, ",") .. "]"
		else
			local List1 = {}
			
			for i2 in Text do
				if type(i2) ~= "string" then
					error("canonicalJson: object keys must be strings", 0)
				end
				table.insert(List1, i2)
			end
			table.sort(List1)
			
			for _, value in List1 do
				table.insert(List, ("\"" .. string.gsub(value, "[\0-\31\"\\]", function(Text: string)
					-- upvalues: config (upval)
					return config[Text] or string.format("\\u%04x", string.byte(Text))
				end) .. "\"") .. ":" .. encodeValue(Text[value], p1 + 1))
			end
			return "{" .. table.concat(List, ",") .. "}"
		end
	end
	v1 = Count == #Text
end

return function(p2)
	-- upvalues: encodeValue (copy)
	return encodeValue(p2, 0)
end