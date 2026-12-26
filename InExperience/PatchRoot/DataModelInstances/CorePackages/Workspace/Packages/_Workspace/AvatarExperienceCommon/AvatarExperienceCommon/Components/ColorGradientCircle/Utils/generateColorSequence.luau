-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local function deduplicateBodyColor3s(List)
	local List1 = {}
	local T = {}
	
	for _, Value in List do
		local Text = tostring(Value)
		
		if not T[Text] then
			table.insert(List1, Value)
			T[Text] = true
		end
	end
	return List1
end

return function(p1): ColorSequence
	-- upvalues: deduplicateBodyColor3s (copy)
	local DeduplicateBodyColor3sResult = deduplicateBodyColor3s(p1)
	local CountDeduplicateBodyColor3sResult = #DeduplicateBodyColor3sResult
	
	if CountDeduplicateBodyColor3sResult == 1 then
		local Keypoints = DeduplicateBodyColor3sResult[1]
		
		return ColorSequence.new(Keypoints, Keypoints)
	end
	local Keypoints1 = {}
	local A = 1 / (CountDeduplicateBodyColor3sResult - 1 + 1.6)
	
	for i, Value in DeduplicateBodyColor3sResult do
		table.insert(Keypoints1, ColorSequenceKeypoint.new(if i == 1 then 0 elseif i == CountDeduplicateBodyColor3sResult then 1 else (i - 1 + 0.8) * A, Value))
	end
	return ColorSequence.new(Keypoints1)
end