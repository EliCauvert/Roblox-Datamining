-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local CorePackages = game:GetService("CorePackages")
local MakeActionCreatorFunction = require(CorePackages.Packages.Rodux).makeActionCreator
local TModule = require(CorePackages.Packages.t)
local MaybeAssertModule = require(game:GetService("CoreGui"):WaitForChild("RobloxGui").Modules.VoiceChat.Helpers.maybeAssert)

return MakeActionCreatorFunction(script.Name, function(p1, NewState)
	-- upvalues: MaybeAssertModule (copy), TModule (copy)
	MaybeAssertModule(tonumber(p1) ~= nil)
	MaybeAssertModule(TModule.string(NewState))
	
	return { userId = tostring(p1), newState = NewState }
end)