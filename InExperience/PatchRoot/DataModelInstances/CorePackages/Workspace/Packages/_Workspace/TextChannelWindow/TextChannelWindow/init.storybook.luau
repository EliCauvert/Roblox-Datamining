-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local TextChannelWindow = script:FindFirstAncestor("TextChannelWindow")
local Parent = TextChannelWindow.Parent
local ReactModule = require(Parent.React)
local ReactRobloxModule = require(Parent.ReactRoblox)
local FoundationProvider = require(Parent.Foundation).FoundationProvider

return {
	name = TextChannelWindow.Name,
	roact = ReactModule,
	reactRoblox = ReactRobloxModule,
	storyRoots = { TextChannelWindow },
	mapStory = function(p1)
		-- upvalues: ReactModule (copy), FoundationProvider (copy)
		return function(p2)
			-- upvalues: ReactModule (upval), FoundationProvider (upval), p1 (copy)
			return ReactModule.createElement(FoundationProvider, { colorMode = p2 and p2.theme, device = p2 and p2.platform }, ReactModule.createElement(p1, p2))
		end
	end
}