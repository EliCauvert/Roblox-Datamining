-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Config = {
	candidateType = nil,
	protocol = nil,
	priority = nil,
	component = nil
}

return function(Text: string)
	-- upvalues: Config (copy)
	if Text == nil or Text == "" then
		return Config
	end
	local List = {}
	
	for i in string.gmatch(Text, "%S+") do
		table.insert(List, i)
	end
	local CandidateType = nil
	
	for i1, Value in List do
		if Value == "typ" then
			CandidateType = List[i1 + 1]
			break
		end
	end
	return if CandidateType == nil then Config else {
		candidateType = CandidateType,
		protocol = List[3],
		priority = List[4],
		component = List[2]
	}
end