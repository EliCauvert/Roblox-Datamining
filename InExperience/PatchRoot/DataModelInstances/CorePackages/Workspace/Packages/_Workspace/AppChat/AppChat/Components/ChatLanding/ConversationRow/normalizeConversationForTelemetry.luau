-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local function normalizeParticipants(Participants)
	if type(Participants) ~= "table" then
		return Participants
	end
	local T = {}
	
	for i, Participant in Participants do
		T[i] = if type(Participant) == "table" then Participant else { id = tostring(Participant) }
	end
	return T
end

return function(Tbl)
	-- upvalues: normalizeParticipants (copy)
	local Copy = table.clone(Tbl)
	Copy.participants = normalizeParticipants(Tbl.participants)
	
	return Copy
end