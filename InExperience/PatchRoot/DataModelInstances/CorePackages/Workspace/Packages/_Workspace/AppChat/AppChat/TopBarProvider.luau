-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local GetTopBarStoreModule = require(AppChat.Stores.GetTopBarStore)

return function(p1)
	-- upvalues: GetTopBarStoreModule (copy), SignalsReactModule (copy), ReactModule (copy)
	local ScreenName = p1.screenName
	local RenderFunction = p1.render
	local TopBarStoreModule = GetTopBarStoreModule(false)
	local UseSignalStateResult = SignalsReactModule.useSignalState((TopBarStoreModule.getScreenTopBar(ScreenName)))
	
	return RenderFunction((ReactModule.useMemo(function()
		-- upvalues: ScreenName (copy), UseSignalStateResult (copy), TopBarStoreModule (copy)
		return {
			getScreenTopBar = function(ScreenName1)
				-- upvalues: ScreenName (upval), UseSignalStateResult (upval), TopBarStoreModule (upval)
				if ScreenName1 == ScreenName then
					return UseSignalStateResult
				else
					return TopBarStoreModule.getScreenTopBar(ScreenName1)(false)
				end
			end,
			setScreenTopBar = TopBarStoreModule.setScreenTopBar
		}
	end, {
		ScreenName,
		UseSignalStateResult,
		TopBarStoreModule.getScreenTopBar,
		TopBarStoreModule.setScreenTopBar
	})))
end