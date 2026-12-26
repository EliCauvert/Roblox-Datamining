-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Songbird = script:FindFirstAncestor("Songbird")
local ReactModule = require(Songbird.Parent.React)
local ReactUtilsModule = require(Songbird.Parent.ReactUtils)
local TryLoadRbxthumbAsyncModule = require(Songbird.Common.tryLoadRbxthumbAsync)
local UseAsyncFunction = ReactUtilsModule.useAsync
local UseMemoFunction = ReactModule.useMemo
local List = {
	"rbxasset://textures/ui/LuaApp/graphic/album_art_fallback_blue.png",
	"rbxasset://textures/ui/LuaApp/graphic/album_art_fallback_green.png",
	"rbxasset://textures/ui/LuaApp/graphic/album_art_fallback_magenta.png",
	"rbxasset://textures/ui/LuaApp/graphic/album_art_fallback_orange.png",
	"rbxasset://textures/ui/LuaApp/graphic/album_art_fallback_pink.png",
	"rbxasset://textures/ui/LuaApp/graphic/album_art_fallback_purple.png",
	"rbxasset://textures/ui/LuaApp/graphic/album_art_fallback_turquoise.png",
	"rbxasset://textures/ui/LuaApp/graphic/album_art_fallback_yellow.png"
}
local Config = {
	Icon = Vector2.new(420, 420),
	Masthead = Vector2.new(1440, 456)
}

local function getFallbackMusicThumbnail(p1)
	-- upvalues: List (copy)
	if p1 then
		local Number = if typeof(p1) == "string" then tonumber((p1:match("(%d+)$"))) else p1
		
		if Number then
			return List[Number % #List + 1]
		end
	end
	return "rbxasset://textures/ui/LuaApp/graphic/album_art_fallback_gray.png"
end

return function(p1, p2)
	-- upvalues: UseMemoFunction (copy), List (copy), UseAsyncFunction (copy), Config (copy), TryLoadRbxthumbAsyncModule (copy)
	local p3 = p2 or "Icon"
	local UseMemoResult = UseMemoFunction(function()
		-- upvalues: p1 (copy), List (upval)
		if p1 then
			local Number = if typeof(p1) == "string" then tonumber((p1:match("(%d+)$"))) else p1
			
			if Number then
				return List[Number % #List + 1]
			end
		end
		return "rbxasset://textures/ui/LuaApp/graphic/album_art_fallback_gray.png"
	end, { p1 })
	local UseAsyncResult = UseAsyncFunction(function(): string?
		-- upvalues: p1 (copy), Config (upval), p3 (copy), TryLoadRbxthumbAsyncModule (upval)
		if p1 then
			local Setting = Config[p3]
			local RbxthumbName: string = `rbxthumb://type=Asset&id={p1}&w={Setting.X}&h={Setting.Y}`
			
			if pcall(TryLoadRbxthumbAsyncModule, RbxthumbName) then
				return RbxthumbName
			end
		end
		return nil
	end, { p3, p1 })
	
	return {
		status = UseAsyncResult.status,
		value = UseMemoFunction(function()
			-- upvalues: UseAsyncResult (copy), UseMemoResult (copy)
			return if UseAsyncResult.status == "ok" and UseAsyncResult.value then UseAsyncResult.value else UseMemoResult
		end, { UseAsyncResult, UseMemoResult })
	}
end