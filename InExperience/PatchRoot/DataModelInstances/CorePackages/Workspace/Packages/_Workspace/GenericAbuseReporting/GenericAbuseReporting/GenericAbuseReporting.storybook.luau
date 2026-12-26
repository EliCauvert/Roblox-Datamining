-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local CryoModule = require(Parent.Cryo)
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local ReactRobloxModule = require(Parent.Dev.ReactRoblox)
local FoundationProvider = FoundationModule.FoundationProvider
local MockProvidersModule = require(script.Parent.MockProviders)
local Dictionary = CryoModule.Dictionary
local LoggerModule = require(GenericAbuseReporting.Logger)
LoggerModule:addSink({
	maxLevel = LoggerModule.Levels.fromString("trace"),
	log = function(_, p1, p2)
		print(`[{p2.loggerName}] {p1}`)
	end
})

return {
	roact = ReactModule,
	reactRoblox = ReactRobloxModule,
	mapStory = function(p1)
		-- upvalues: Dictionary (copy), ReactModule (copy), MockProvidersModule (copy), FoundationProvider (copy)
		return function(p2)
			-- upvalues: Dictionary (upval), ReactModule (upval), MockProvidersModule (upval), FoundationProvider (upval), p1 (copy)
			local UnionResult = Dictionary.union(p2, p2.definition and p2.definition.props or {})
			
			return ReactModule.createElement(MockProvidersModule, {}, {
				FoundationProvider = ReactModule.createElement(FoundationProvider, {
					colorMode = "Dark",
					preferences = p2.settings,
					overlayGui = p2.focus
				}, { story = ReactModule.createElement(p1, UnionResult) })
			})
		end
	end,
	storyRoots = { GenericAbuseReporting }
}