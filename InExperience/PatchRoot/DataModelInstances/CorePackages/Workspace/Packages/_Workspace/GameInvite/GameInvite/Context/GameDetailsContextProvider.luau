-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script.Parent
local Parent1 = Parent.Parent
local Parent2 = Parent1.Parent
local GameDetailsContextModule = require(Parent.GameDetailsContext)
local ReactModule = require(Parent2.React)
local _ = require(Parent1.gameInviteModalType)

return function(p1)
	-- upvalues: ReactModule (copy), GameDetailsContextModule (copy)
	return ReactModule.createElement(GameDetailsContextModule.Provider, {
		value = {
			gameDetails = p1.gameDetails or {},
			serverType = p1.serverType or "",
			promptMessage = p1.promptMessage or "",
			trigger = p1.trigger or "",
			isCoreScript = p1.isCoreScript or false
		}
	}, p1.children)
end