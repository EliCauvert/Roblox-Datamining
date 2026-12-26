-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Module = {}

for i, Value in require(script.Parent.Images) do
	Module[Value] = i
end
return Module