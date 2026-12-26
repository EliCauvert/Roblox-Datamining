-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.6ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
local UIBloxModule = require(Parent.UIBlox)
UIBloxModule.init(require(Parent.Dev.RobloxAppUIBloxConfig))
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local FoundationProvider = FoundationModule.FoundationProvider
local ColorMode = FoundationModule.Enums.ColorMode
local Device = FoundationModule.Enums.Device
local RoduxModule = require(Parent.Dev.Rodux)
local DesignTokenProvider = require(Parent.Style).DesignTokenProvider
local RoactRoduxModule = require(Parent.Dev.RoactRodux)
local AppStyleProvider = require(Parent.Style).AppStyleProvider
local AppStyleProvider1 = UIBloxModule.App.Style.AppStyleProvider
local ReactRobloxModule = require(Parent.Dev.ReactRoblox)
local LocalizationProvider = require(Parent.Localization).LocalizationProvider

local function createLocalization()
	return {
		Format = function(_, p1)
			return p1
		end,
		GetLocale = function(): string
			return "locale"
		end
	}
end

local function createStore()
	-- upvalues: RoduxModule (copy)
	return RoduxModule.Store.new(RoduxModule.createReducer({}, {}))
end

local Data = { Light = ColorMode.Light, Dark = ColorMode.Dark }
local Data1 = { Console = Device.Console, Desktop = Device.Desktop }
local Config = {
	Default = { themeName = "Dark", fontName = "Gotham" },
	Light = { themeName = "Light", fontName = "Gotham" },
	Dark = { themeName = "Dark", fontName = "Gotham" }
}

return {
	name = "UIKit",
	group = "AvatarExperience",
	roact = ReactModule,
	reactRoblox = ReactRobloxModule,
	mapStory = function(p1)
		-- upvalues: Data (copy), ReactModule (copy), RoactRoduxModule (copy), createStore (copy), FoundationProvider (copy), Data1 (copy), AppStyleProvider1 (copy), Config (copy), AppStyleProvider (copy), DesignTokenProvider (copy), LocalizationProvider (copy), createLocalization (copy)
		return function(p2)
			-- upvalues: Data (upval), ReactModule (upval), RoactRoduxModule (upval), createStore (upval), FoundationProvider (upval), Data1 (upval), p1 (copy), AppStyleProvider1 (upval), Config (upval), AppStyleProvider (upval), DesignTokenProvider (upval), LocalizationProvider (upval), createLocalization (upval)
			local Entry = Data[p2.theme]
			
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
				LocalizationProvider = ReactModule.createElement(LocalizationProvider, { localization = createLocalization() }, if p2.definition.foundationOnly then {
					StoreProvider = ReactModule.createElement(RoactRoduxModule.StoreProvider, { store = createStore() }, {
						FoundationProvider = ReactModule.createElement(FoundationProvider, {
							colorMode = Entry,
							device = Data1[p2.platform],
							preferences = p2.settings,
							scale = p2.settings and p2.settings.scale
						}, { Child = ReactModule.createElement(p1, p2) })
					})
				} else {
					AppStyleProvider = ReactModule.createElement(AppStyleProvider1, { style = p2 and Config[p2.theme] or Config.Default }, {
						StyleProvider = ReactModule.createElement(AppStyleProvider, { style = p2 and Config[p2.theme] or Config.Default }, {
							StoreProvider = ReactModule.createElement(RoactRoduxModule.StoreProvider, { store = createStore() }, {
								DesignTokenProvider = ReactModule.createElement(DesignTokenProvider, { tokenMappers = {} }, {
									FoundationProvider = ReactModule.createElement(FoundationProvider, {
										colorMode = Entry,
										device = Data1[p2.platform],
										preferences = p2.settings,
										scale = p2.settings and p2.settings.scale
									}, { Child = ReactModule.createElement(p1, p2) })
								})
							})
						})
					})
				})
			})
		end
	end
}