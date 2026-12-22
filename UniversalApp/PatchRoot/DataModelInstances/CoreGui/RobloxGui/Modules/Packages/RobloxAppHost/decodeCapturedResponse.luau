local function isOneof(List): boolean
	if type(List) ~= "table" or type(List.type) ~= "string" or List.value == nil then
		return false
	end
	if string.match(List.type, "^[a-z][a-z0-9_]*$") == nil then
		return false
	end
	local Count = 0
	
	for _ in List do
		Count += 1
	end
	return Count == 2
end

local function decodeCapturedResponse(Entry)
	-- upvalues: isOneof (copy), decodeCapturedResponse (copy)
	if type(Entry) ~= "table" then
		return Entry
	end
	local t = {}
	local t1 = {}
	local HasEntry = Entry[1] ~= nil
	for i, value in Entry do
		if HasEntry or not isOneof(value) then
			t[i] = decodeCapturedResponse(value)
		else
			t1[value.type] = decodeCapturedResponse(value.value)
		end
	end
	for i1, value1 in t1 do
		t[i1] = value1
	end
	return t
end

return decodeCapturedResponse