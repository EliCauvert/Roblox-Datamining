-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local T = {}

for i in game:DefineFastString("SduiNonGameTopicIds", "300000000, 600000000, 100000010"):gmatch("(%w+)") do
	T[i] = true
end
return function(p1, p2): boolean
	-- upvalues: T (copy)
	return p1 == "sdui" and (p2 ~= nil and not T[tostring(p2)])
end