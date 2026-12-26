-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Parent = script:FindFirstAncestor("ShareSheet").Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local UserProfileModule = require(Parent.DataHydration.UserProfile)
local Signal = SignalsModule.createSignal(nil)

return {
	useUserInfo = function(p1)
		-- upvalues: ReactModule (copy), UserProfileModule (copy), SignalsReactModule (copy), Signal (copy)
		local UseMemoResult = ReactModule.useMemo(function()
			-- upvalues: p1 (copy), UserProfileModule (upval)
			if p1 == nil then
				return nil
			else
				return UserProfileModule.getAndFetchUserInfo(p1)
			end
		end, { p1 or "" })
		local UseSignalStateResult = SignalsReactModule.useSignalState(if UseMemoResult == nil then Signal else UseMemoResult.info)
		local UseSignalStateResult1 = SignalsReactModule.useSignalState(if UseMemoResult == nil then Signal else UseMemoResult.status)
		
		return if p1 == nil then nil else {
			displayName = if UseSignalStateResult == nil then "" else UseSignalStateResult.displayName,
			username = if UseSignalStateResult == nil then "" else UseSignalStateResult.username,
			isLoading = UseSignalStateResult1 == "NotReady"
		}
	end
}