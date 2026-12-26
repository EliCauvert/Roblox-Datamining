-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local ToastLite = script:FindFirstAncestor("ToastLite")
local Parent = ToastLite.Parent
local ReactModule = require(Parent.React)
local UIBloxModule = require(Parent.UIBlox)
local ReactRobloxModule = require(Parent.Dev.ReactRoblox)
UIBloxModule.init((require(Parent.Dev.RobloxAppUIBloxConfig)))
local AppStyleProvider = UIBloxModule.App.Style.AppStyleProvider
local Config = {
	Default = { themeName = "Dark", fontName = "Gotham" },
	Light = { themeName = "Light", fontName = "Gotham" },
	Dark = { themeName = "Dark", fontName = "Gotham" }
}

return {
	name = "ToastLite",
	storyRoot = ToastLite,
	roact = ReactModule,
	reactRoblox = ReactRobloxModule,
	mapStory = function(p1)
		-- upvalues: ReactModule (copy), AppStyleProvider (copy), Config (copy)
		return function(p2)
			-- upvalues: ReactModule (upval), AppStyleProvider (upval), Config (upval), p1 (copy)
			return ReactModule.createElement(AppStyleProvider, { style = p2 and Config[p2.theme] or Config.Default }, { Child = ReactModule.createElement(p1, p2) })
		end
	end
}