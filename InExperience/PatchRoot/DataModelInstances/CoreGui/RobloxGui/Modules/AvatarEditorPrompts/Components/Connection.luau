-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local RoactModule = require(game:GetService("CorePackages").Packages.Roact)
local ContextActionsBinderModule = require(script.ContextActionsBinder)
local Connection = RoactModule.PureComponent:extend("Connection")

function Connection:render()
	-- upvalues: RoactModule (copy), ContextActionsBinderModule (copy)
	return RoactModule.createFragment({
		ContextActionsBinder = RoactModule.createElement(ContextActionsBinderModule)
	})
end

return Connection