-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local ChatLineReporting = script:FindFirstAncestor("ChatLineReporting")
local Parent = ChatLineReporting.Parent
local CryoModule = require(Parent.Cryo)
local ReactModule = require(Parent.React)
local ReactRobloxModule = require(Parent.Dev.ReactRoblox)
local MockProvidersModule = require(script.Parent.MockProviders)
local Dictionary = CryoModule.Dictionary

return {
	roact = ReactModule,
	reactRoblox = ReactRobloxModule,
	mapStory = function(p1)
		-- upvalues: Dictionary (copy), ReactModule (copy), MockProvidersModule (copy)
		return function(p2)
			-- upvalues: Dictionary (upval), ReactModule (upval), MockProvidersModule (upval), p1 (copy)
			local UnionResult = Dictionary.union(p2, p2.definition and p2.definition.props or {})
			
			return ReactModule.createElement(MockProvidersModule, {}, { story = ReactModule.createElement(p1, UnionResult) })
		end
	end,
	storyRoots = { ChatLineReporting }
}