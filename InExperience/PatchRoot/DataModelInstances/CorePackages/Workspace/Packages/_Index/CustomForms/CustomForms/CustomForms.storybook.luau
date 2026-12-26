-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local Parent = script:FindFirstAncestor("CustomForms").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local FoundationProvider = FoundationModule.FoundationProvider
local ColorMode = FoundationModule.Enums.ColorMode
local Device = FoundationModule.Enums.Device
local ReactRobloxModule = require(Parent.Dev.ReactRoblox)
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local CustomFormTestlocalizationModule = require(script.Parent.Form["CustomForm.testlocalization"])
local Data = { Light = ColorMode.Light, Dark = ColorMode.Dark }

return {
	name = "CustomForms",
	roact = ReactModule,
	reactRoblox = ReactRobloxModule,
	mapStory = function(p1)
		-- upvalues: ReactModule (copy), LocalizationProvider (copy), CustomFormTestlocalizationModule (copy), FoundationProvider (copy), Data (copy), Device (copy)
		return function(p2)
			-- upvalues: ReactModule (upval), LocalizationProvider (upval), CustomFormTestlocalizationModule (upval), FoundationProvider (upval), Data (upval), Device (upval), p1 (copy)
			return ReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				AutomaticSize = Enum.AutomaticSize.Y,
				Size = UDim2.fromScale(1, 0)
			}, {
				UIPadding = ReactModule.createElement("UIPadding", {
					PaddingTop = UDim.new(0, 10),
					PaddingBottom = UDim.new(0, 10),
					PaddingLeft = UDim.new(0, 10),
					PaddingRight = UDim.new(0, 10)
				}),
				LocalizationContext = ReactModule.createElement(LocalizationProvider, { localization = CustomFormTestlocalizationModule }, {
					FoundationContext = ReactModule.createElement(FoundationProvider, {
						colorMode = Data[p2.theme],
						device = Device[p2.platform],
						preferences = p2.settings,
						scale = p2.settings and p2.settings.scale
					}, { Child = ReactModule.createElement(p1, p2) })
				})
			})
		end
	end
}