-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local AccountUpgrade = script:FindFirstAncestor("AccountUpgrade")
local Parent = AccountUpgrade.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local ReactRobloxModule = require(Parent.ReactRoblox)
local HttpModule = require(Parent.Dev.Http)
local MockHttpResponse = require(Parent.Dev.UnitTestHelpers).mockHttpResponse
local PromiseModule = require(Parent.Promise)
local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking
local MockServicesFunction = require(Parent.Dev.AuthTestHelpers).TestHelpers.mockServices
local FoundationProvider = FoundationModule.FoundationProvider
local ColorMode = FoundationModule.Enums.ColorMode
local Device = FoundationModule.Enums.Device
local StatusCodes = HttpModule.StatusCodes

local function validationEndpoint(p1)
	-- upvalues: PromiseModule (copy), MockHttpResponse (copy), StatusCodes (copy)
	return PromiseModule.resolve(MockHttpResponse.new(p1, { code = 0 }, 0, StatusCodes.OK))
end

local Config = {
	Default = { themeName = "Dark", fontName = "Gotham" },
	Dark = { themeName = "Dark", fontName = "Gotham" },
	Light = { themeName = "Light", fontName = "Gotham" }
}
local Data = {
	Default = ColorMode.Dark,
	Dark = ColorMode.Dark,
	Light = ColorMode.Light
}
local Config1 = {
	Default = "Desktop",
	Desktop = "Desktop",
	Phone = "Phone",
	Tablet = "Tablet",
	Console = "Console"
}

return {
	name = "AccountUpgrade",
	roact = ReactModule,
	reactRoblox = ReactRobloxModule,
	mapStory = function(p1)
		-- upvalues: Config (copy), Config1 (copy), Data (copy), MockServicesFunction (copy), ReactModule (copy), FoundationProvider (copy), Device (copy), RoactNetworking (copy), validationEndpoint (copy)
		return function(p2)
			-- upvalues: Config (upval), Config1 (upval), Data (upval), MockServicesFunction (upval), ReactModule (upval), FoundationProvider (upval), Device (upval), p1 (copy), RoactNetworking (upval), validationEndpoint (upval)
			local Setting = p2 and Config[p2.theme] or Config.Default
			
			return MockServicesFunction({
				FoundationProvider = ReactModule.createElement(FoundationProvider, {
					colorMode = p2 and Data[p2.theme] or Data.Default,
					device = p2 and Device[p2.platform] or Device.Desktop,
					overlayGui = p2 and p2.focus
				}, { Story = ReactModule.createElement(p1, p2) })
			}, {
				includeStoreProvider = true,
				appStyle = {
					themeName = Setting.themeName,
					fontName = Setting.fontName,
					deviceType = p2 and Config1[p2.platform] or "Desktop"
				},
				extraServices = { [RoactNetworking] = validationEndpoint }
			})
		end
	end,
	storyRoots = { AccountUpgrade }
}