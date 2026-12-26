-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local CoreGui = game:GetService("CoreGui")
local RoactModule = require(script.Parent.Parent.Roact)
local AdsEuDsaPromptHandlerModule = require(script.Parent.AdsEuDsaPromptHandler)

return function()
	-- upvalues: RoactModule (copy), AdsEuDsaPromptHandlerModule (copy), CoreGui (copy)
	RoactModule.mount(RoactModule.createElement(AdsEuDsaPromptHandlerModule), CoreGui, "AdsEuDsaPromptHandler")
end