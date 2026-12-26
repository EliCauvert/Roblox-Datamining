-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local LocalizationService = game:GetService("LocalizationService")
local FoundationModule = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local ReactModule = require(Parent.React)
local ReactRobloxModule = require(Parent.ReactRoblox)
local RobloxAppLocalesModule = require(Parent.RobloxAppLocales)
local FoundationProvider = FoundationModule.FoundationProvider
local LocalizationProvider = LocalizationModule.LocalizationProvider
local Device = FoundationModule.Enums.Device
local ColorMode = FoundationModule.Enums.ColorMode
local Localization = RobloxAppLocalesModule.Localization
local UseStyleSheetFunction = FoundationModule.Hooks.useStyleSheet
local Data = { Light = ColorMode.Light, Dark = ColorMode.Dark }
local Data1 = { Console = Device.Console, Desktop = Device.Desktop }

local function StyleLinkPortal(p1)
	-- upvalues: UseStyleSheetFunction (copy), ReactRobloxModule (copy), ReactModule (copy)
	return ReactRobloxModule.createPortal(ReactModule.createElement("StyleLink", { StyleSheet = UseStyleSheetFunction() }), p1.overlay)
end

return {
	name = BuildExperience.Name,
	roact = ReactModule,
	reactRoblox = ReactRobloxModule,
	mapStory = function(p1)
		-- upvalues: ReactModule (copy), Localization (copy), LocalizationService (copy), LocalizationProvider (copy), FoundationProvider (copy), Data (copy), Data1 (copy), StyleLinkPortal (copy)
		return function(p2)
			-- upvalues: ReactModule (upval), Localization (upval), LocalizationService (upval), LocalizationProvider (upval), FoundationProvider (upval), Data (upval), Data1 (upval), p1 (copy), StyleLinkPortal (upval)
			local UseRefResult = ReactModule.useRef(Instance.new("Frame"))
			
			if UseRefResult.current.Parent ~= p2.focus then
				UseRefResult.current.Parent = p2.focus
			end
			ReactModule.useLayoutEffect(function()
				-- upvalues: UseRefResult (copy)
				UseRefResult.current.Size = UDim2.fromScale(1, 1)
				UseRefResult.current.BackgroundTransparency = 1
			end, {})
			
			return ReactModule.createElement(LocalizationProvider, {
				localization = ReactModule.useMemo(function()
					-- upvalues: Localization (upval), LocalizationService (upval)
					return Localization.new(LocalizationService.RobloxLocaleId)
				end, {})
			}, {
				FoundationProvider = ReactModule.createElement(FoundationProvider, {
					colorMode = Data[p2.theme],
					device = Data1[p2.platform],
					preferences = p2.settings,
					overlayGui = UseRefResult.current
				}, {
					Story = ReactModule.createElement(p1, p2),
					StyleLink = ReactModule.createElement(StyleLinkPortal, { overlay = UseRefResult.current })
				})
			})
		end
	end,
	storyRoots = { BuildExperience }
}