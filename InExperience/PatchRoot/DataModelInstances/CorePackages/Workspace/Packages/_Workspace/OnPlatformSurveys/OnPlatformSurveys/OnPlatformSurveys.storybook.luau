-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local OnPlatformSurveys = script:FindFirstAncestor("OnPlatformSurveys")
local Parent = OnPlatformSurveys.Parent
local ReactModule = require(Parent.React)
local ReactRobloxModule = require(Parent.Dev.ReactRoblox)
local FoundationModule = require(Parent.Foundation)
local FoundationProvider = FoundationModule.FoundationProvider
local ColorMode = FoundationModule.Enums.ColorMode
local Device = FoundationModule.Enums.Device
local MockProvidersModule = require(OnPlatformSurveys.MockProviders)
local Data = { Dark = ColorMode.Dark, Light = ColorMode.Light }

local function union(Tbl, List)
	local Copy = table.clone(Tbl)
	
	if List then
		for i, Value in List do
			Copy[i] = Value
		end
	end
	return Copy
end

return {
	roact = ReactModule,
	reactRoblox = ReactRobloxModule,
	mapStory = function(p1)
		-- upvalues: ReactModule (copy), MockProvidersModule (copy), FoundationProvider (copy), Data (copy), ColorMode (copy), Device (copy)
		return function(Tbl)
			-- upvalues: ReactModule (upval), MockProvidersModule (upval), FoundationProvider (upval), Data (upval), ColorMode (upval), Device (upval), p1 (copy)
			local Props = Tbl.definition and Tbl.definition.props or {}
			local Copy = table.clone(Tbl)
			
			for i, Prop in Props do
				Copy[i] = Prop
			end
			return ReactModule.createElement(MockProvidersModule, {}, {
				FoundationProvider = ReactModule.createElement(FoundationProvider, {
					colorMode = Data[Tbl.theme] or ColorMode.Dark,
					device = Device[Tbl.platform] or Device.Phone,
					preferences = Tbl.settings,
					overlayGui = Tbl.focus
				}, { story = ReactModule.createElement(p1, Copy) })
			})
		end
	end,
	storyRoots = { OnPlatformSurveys }
}