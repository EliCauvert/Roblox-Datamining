-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local DependenciesModule = require(script.Parent.Parent.Parent.dependencies)
local UIBlox = DependenciesModule.UIBlox
local Roact = DependenciesModule.Roact

return function(TestElement)
	-- upvalues: Roact (copy), UIBlox (copy)
	return Roact.createElement(UIBlox.App.Style.AppStyleProvider, { style = { themeName = "Dark", fontName = "Gotham" } }, { TestElement = TestElement })
end