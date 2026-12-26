-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local _ = require(ProfilePlatform.Common.Enums)
local ReactModule = require(Parent.React)
local HttpService = game:GetService("HttpService")

return function(p1)
	-- upvalues: ReactModule (copy), HttpService (copy)
	return ReactModule.useMemo(function(): string
		-- upvalues: p1 (copy), HttpService (upval)
		return `ProfilePlatform_${p1}_${HttpService:GenerateGUID()}`
	end, { p1 })
end