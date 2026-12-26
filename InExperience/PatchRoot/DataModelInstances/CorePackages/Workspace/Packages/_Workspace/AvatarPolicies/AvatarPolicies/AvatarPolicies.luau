-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

return function(p1)
	return {
		getAvatarHeaderIcon = function()
			-- upvalues: p1 (copy)
			return p1.AvatarHeaderIcon or "LuaApp/icons/ic-back"
		end,
		getAvatarEditorShowBuyRobuxOnTopBar = function()
			-- upvalues: p1 (copy)
			return p1.AvatarEditorShowBuyRobuxOnTopBar or false
		end,
		getCustomOutfitNames = function()
			-- upvalues: p1 (copy)
			return p1.CustomCostumeNames == nil or p1.CustomCostumeNames
		end
	}
end