-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script.Parent.Parent
local ReactModule = require(Parent.Parent.React)
local _ = require(Parent.gameInviteModalType)

return (ReactModule.createContext({
	isFullHeight = false,
	isFullWidth = false,
	modalMode = "default",
	modalSize = UDim2.new(0, 0, 0, 0)
}))