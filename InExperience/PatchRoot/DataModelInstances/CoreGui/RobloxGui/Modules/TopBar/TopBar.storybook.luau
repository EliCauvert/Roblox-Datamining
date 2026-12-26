-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local CorePackages = game:GetService("CorePackages")
local RoactModule = require(CorePackages.Packages.Roact)
local UIBloxModule = require(CorePackages.Packages.UIBlox)
UIBloxModule.init(require(CorePackages.Workspace.Packages.RobloxAppUIBloxConfig))
local AppStyleProvider = UIBloxModule.App.Style.AppStyleProvider
RoactModule.setGlobalConfig({ elementTracing = true, propValidation = true })
local Config = {
	Default = { themeName = "Light", fontName = "Gotham" },
	Light = { themeName = "Light", fontName = "Gotham" },
	Dark = { themeName = "Dark", fontName = "Gotham" }
}

return {
	roact = RoactModule,
	mapStory = function(p1)
		-- upvalues: RoactModule (copy), AppStyleProvider (copy), Config (copy)
		return function(p2)
			-- upvalues: RoactModule (upval), AppStyleProvider (upval), Config (upval), p1 (copy)
			return RoactModule.createElement(AppStyleProvider, { style = p2 and Config[p2.theme] or Config.Default }, { Child = RoactModule.createElement(p1, p2) })
		end
	end
}