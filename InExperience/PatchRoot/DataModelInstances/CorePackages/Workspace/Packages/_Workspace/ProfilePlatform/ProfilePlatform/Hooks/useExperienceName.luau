-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script:FindFirstAncestor("ProfilePlatform").Parent
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local GameGetGameInfoStoreModule = require(Parent.DataHydration.GameGetGameInfoStore)
local UseSignalStateFunction = SignalsReactModule.useSignalState
local Computed = SignalsModule.createComputed(function()
	return nil
end)

return function(p1)
	-- upvalues: GameGetGameInfoStoreModule (copy), Computed (copy), UseSignalStateFunction (copy)
	local Text = if p1 == nil or p1 == 0 then nil else tostring(p1)
	local UseSignalStateResult = UseSignalStateFunction(if Text == nil then Computed else GameGetGameInfoStoreModule(false).getAndFetchGameInfo(Text).data)
	
	return if UseSignalStateResult == nil then nil else UseSignalStateResult.name
end