local PreloadContentModule = require(script:FindFirstAncestor("DiscoverySdui").Parent.ContentPreload.preloadContent)
local Frozen = table.freeze({
	"rbxasset://textures/ui/LuaApp/graphic/album_art_fallback_blue.png",
	"rbxasset://textures/ui/LuaApp/graphic/album_art_fallback_green.png",
	"rbxasset://textures/ui/LuaApp/graphic/album_art_fallback_magenta.png",
	"rbxasset://textures/ui/LuaApp/graphic/album_art_fallback_orange.png",
	"rbxasset://textures/ui/LuaApp/graphic/album_art_fallback_pink.png",
	"rbxasset://textures/ui/LuaApp/graphic/album_art_fallback_purple.png",
	"rbxasset://textures/ui/LuaApp/graphic/album_art_fallback_turquoise.png",
	"rbxasset://textures/ui/LuaApp/graphic/album_art_fallback_yellow.png"
})

return table.freeze({
	getFallbackMusicThumbnail = function(Text: string)
		-- upvalues: Frozen (copy)
		if Text then
			local Number: number? = tonumber(string.match(Text, "(%d+)$"))
			
			if Number then
				return Frozen[Number % #Frozen + 1]
			end
		end
		return "rbxasset://textures/ui/LuaApp/graphic/album_art_fallback_gray.png"
	end,
	loadAlbumArt = function(p1, Callback)
		-- upvalues: PreloadContentModule (copy)
		local RbxthumbName: string = `rbxthumb://type=Asset&id={p1}&w={420}&h={420}`
		
		return PreloadContentModule(RbxthumbName, function(p2)
			-- upvalues: Callback (copy), RbxthumbName (copy)
			if p2 then
				Callback(RbxthumbName)
			end
		end, 5)
	end
})