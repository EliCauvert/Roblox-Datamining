-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local AppPageShell = script:FindFirstAncestor("AppPageShell")
local Parent = AppPageShell.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local ReactRobloxModule = require(Parent.Dev.ReactRoblox)
local FoundationProvider = FoundationModule.FoundationProvider

return {
	name = AppPageShell.Name,
	roact = ReactModule,
	reactRoblox = ReactRobloxModule,
	mapStory = function(p1)
		-- upvalues: ReactModule (copy), FoundationProvider (copy)
		return function(p2)
			-- upvalues: ReactModule (upval), FoundationProvider (upval), p1 (copy)
			return ReactModule.createElement(FoundationProvider, { theme = p2.theme, device = p2.platform }, ReactModule.createElement(p1, p2))
		end
	end,
	storyRoots = { AppPageShell }
}