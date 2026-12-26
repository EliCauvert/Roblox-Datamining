-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ProfileQRCode = script:FindFirstAncestor("ProfileQRCode")

return require(ProfileQRCode.Parent.Rodux).createReducer({}, {
	[require(ProfileQRCode.Networking.createOrGetProfileShareUrl).Succeeded.name] = function(_, p1)
		return p1.responseBody
	end
})