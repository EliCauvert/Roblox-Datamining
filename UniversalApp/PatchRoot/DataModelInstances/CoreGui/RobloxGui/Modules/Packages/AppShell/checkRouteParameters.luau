return function(List, p1): string?
	if List == nil then
		return nil
	end
	local P1 = p1 or {}
	local Entry = nil
	for i, value in List do
		Entry = P1[i]
		
		if Entry == nil then
			if value.isRequired then
				return `route parameter "{i}" ({value.type}) is required`
			end
		elseif typeof(Entry) ~= value.type then
			return `route parameter "{i}" must be a {value.type}, got {typeof(Entry)}`
		end
	end
	return nil
end