-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local DependenciesModule = require(script:FindFirstAncestor("VoiceChat").dependencies)
local Promise = DependenciesModule.Promise
local Default = DependenciesModule.LinkingProtocol.LinkingProtocol.default
local SettingsRoute = DependenciesModule.LinkingProtocol.Enums.SettingsRoute

return function()
	-- upvalues: Promise (copy), Default (copy), SettingsRoute (copy)
	return Promise.new(function(Callback, Callback1)
		-- upvalues: Default (upval), SettingsRoute (upval)
		Default:switchToSettingsApp(SettingsRoute.Microphone):andThen(function()
			-- upvalues: Callback (copy)
			Callback()
		end):catch(function()
			-- upvalues: Callback1 (copy)
			Callback1()
		end)
	end)
end