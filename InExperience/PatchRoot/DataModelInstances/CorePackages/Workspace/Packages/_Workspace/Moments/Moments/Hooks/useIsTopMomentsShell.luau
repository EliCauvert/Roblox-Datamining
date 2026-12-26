-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local GetMomentsShellStackStoreModule = require(Moments.Stores.GetMomentsShellStackStore)

return function(Callback): boolean
	-- upvalues: GetMomentsShellStackStoreModule (copy), ReactModule (copy), SignalsReactModule (copy)
	local MomentsShellStackStoreModule = GetMomentsShellStackStoreModule(false)
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	ReactModule.useLayoutEffect(function()
		-- upvalues: MomentsShellStackStoreModule (copy), Callback (copy), UseStateResult2 (copy)
		if MomentsShellStackStoreModule.getTopShellId(false) ~= nil then
			Callback("pushed")
		end
		local PushShellResult, PushShellResult2 = MomentsShellStackStoreModule.pushShell()
		UseStateResult2(PushShellResult)
		
		return function()
			-- upvalues: MomentsShellStackStoreModule (upval), PushShellResult (copy), Callback (upval), PushShellResult2 (copy)
			if MomentsShellStackStoreModule.getTopShellId(false) == PushShellResult then
				Callback("popped")
			end
			PushShellResult2()
		end
	end, { MomentsShellStackStoreModule, Callback })
	local UseSignalStateResult = SignalsReactModule.useSignalState(MomentsShellStackStoreModule.getTopShellId)
	
	return UseStateResult ~= nil and UseStateResult == UseSignalStateResult
end