-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local AssetId: string = `rbxassetid://{require(script.Parent.BuilderIconsFallback)}`

return {
	Regular = Font.new("rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json", Enum.FontWeight.Regular),
	Filled = Font.new("rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json", Enum.FontWeight.Bold),
	Fallback = {
		Regular = Font.new(AssetId, Enum.FontWeight.Regular),
		Filled = Font.new(AssetId, Enum.FontWeight.Bold)
	}
}