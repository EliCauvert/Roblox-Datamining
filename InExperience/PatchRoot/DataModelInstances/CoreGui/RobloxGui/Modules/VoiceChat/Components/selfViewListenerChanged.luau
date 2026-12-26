-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")

return {
	selfViewVisibilityUpdatedSignal = require(RobloxGui.Modules.SelfView.selfViewVisibilityUpdatedSignal),
	getSelfViewVisibility = require(RobloxGui.Modules.SelfView.publicApi).getSelfViewIsOpenAndVisible
}