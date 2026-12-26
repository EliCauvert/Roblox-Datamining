-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local _ = require(script.Parent.Types)
local T = {}

for _, Value in {
	require(script.Parent.JoinExperienceAction),
	require(script.Parent.PlayExperienceAction),
	require(script.Parent.ChatAction),
	require(script.Parent.ViewProfileAction),
	(require(script.Parent.UnlockExperienceAction))
} do
	for i, Value1 in Value do
		assert(T[i] == nil, "Duplicate GameJoinCard action key: " .. tostring(i))
		T[i] = Value1
	end
end
return T