local NaN = require(script.Parent.Parent.Number).NaN

return function(Text, p1: number)
	-- upvalues: NaN (copy)
	if typeof(p1) ~= "number" then
		p1 = 1
	end
	local Length, Length2 = utf8.len(Text)
	assert(Length ~= nil, ("string `%s` has an invalid byte at position %s"):format(Text, (tostring(Length2))))
	
	if Length < p1 or p1 < 1 then
		return NaN
	else
		local OffsetResult = utf8.offset(Text, p1)
		local Codepoint = utf8.codepoint(Text, OffsetResult, OffsetResult)
		
		return if Codepoint == nil then NaN else Codepoint
	end
end