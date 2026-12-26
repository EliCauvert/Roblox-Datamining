-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script:FindFirstAncestor("ProfileQRCode").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local Radius = FoundationModule.Enums.Radius
local Skeleton = FoundationModule.Skeleton

return function()
	-- upvalues: ReactModule (copy), Skeleton (copy), Radius (copy)
	return ReactModule.createElement(Skeleton, { Size = UDim2.new(1, 0, 1, 0), radius = Radius.None })
end