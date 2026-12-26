-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local DependenciesModule = require(script.Parent.dependencies)
local Roact = DependenciesModule.Roact
local AppStyleProvider = DependenciesModule.UIBlox.App.Style.AppStyleProvider
local Config = {
	Default = { themeName = "Light", fontName = "Gotham" },
	Light = { themeName = "Light", fontName = "Gotham" },
	Dark = { themeName = "Dark", fontName = "Gotham" }
}

return function(p1)
	-- upvalues: Roact (copy), AppStyleProvider (copy), Config (copy)
	return function(p2)
		-- upvalues: Roact (upval), AppStyleProvider (upval), Config (upval), p1 (copy)
		return Roact.createElement(AppStyleProvider, { style = p2 and Config[p2.theme] or Config.Default }, { Child = Roact.createElement(p1, p2) })
	end
end