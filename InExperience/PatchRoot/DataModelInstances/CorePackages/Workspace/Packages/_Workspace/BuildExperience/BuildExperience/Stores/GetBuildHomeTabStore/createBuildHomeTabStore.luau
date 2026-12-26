-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local Config = {
	Games = "Games",
	Previews = "Previews",
	Inspiration = "Inspiration"
}

return {
	BUILD_HOME_TAB = Config,
	createBuildHomeTabStore = function()
		-- upvalues: SignalsModule (copy), Config (copy), SignalsReactModule (copy)
		local Signal, Signal2 = SignalsModule.createSignal(Config.Games)
		
		return {
			getTab = Signal,
			useTab = function()
				-- upvalues: SignalsReactModule (upval), Signal (copy)
				return SignalsReactModule.useSignalState(Signal)
			end,
			setTab = Signal2
		}
	end
}