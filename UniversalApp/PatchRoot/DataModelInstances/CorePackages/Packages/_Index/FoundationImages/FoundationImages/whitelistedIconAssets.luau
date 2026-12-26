-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Module = {}

for _, Value in string.split(require(script.Parent.Flags).FoundationImagesWhitelistedIconAssets, ",") do
	Module[Value] = true
end
return Module