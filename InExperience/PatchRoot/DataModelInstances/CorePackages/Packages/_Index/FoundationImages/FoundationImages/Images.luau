-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local Parent = script.Parent
local GetImageSetDataModule = require(Parent.Generated.GetImageSetData)
local FallbackImagesModule = require(Parent.Generated.FallbackImages)
local _ = require(Parent.ImagesTypes)
local GetResolutionScaleModule = require(Parent.getResolutionScale)
local CorePackages = game:GetService("CorePackages")
local ImageSetDataModule, ImageSetDataModule2 = GetImageSetDataModule((GetResolutionScaleModule()))
local Uiblox = require(Parent.Parent.BuilderIcons).Migration.uiblox
local WhitelistedIconAssetsModule = require(Parent.whitelistedIconAssets)

local function getStaticLuaAppsPackageDir() --[[ Line: 19 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: CorePackages (copy)
	return if CorePackages == nil then nil else "LuaPackages/Packages/_Index/FoundationImages/FoundationImages"
end

local function getImagePath(p1, p2)
	-- upvalues: FallbackImagesModule (copy)
	if p1 == nil then
		return FallbackImagesModule[p2]
	else
		return string.format("rbxasset://%s/SpriteSheets/%s.png", p1, p2)
	end
end

local StaticLuaAppsPackageDir = getStaticLuaAppsPackageDir()
local Module = {}

for i, Value in ImageSetDataModule do
	if WhitelistedIconAssetsModule[i] ~= nil or not Uiblox[i] then
		assert(typeof(Value) == "table", "invalid sourceData from GetImageSetData for scale " .. tostring(ImageSetDataModule2))
		local T = {}
		
		for i1, Value1 in Value do
			if i1 == "ImageSet" then
				T.Image = if StaticLuaAppsPackageDir == nil then FallbackImagesModule[Value1] else string.format("rbxasset://%s/SpriteSheets/%s.png", StaticLuaAppsPackageDir, Value1)
			else
				T[i1] = Value1
			end
		end
		Module[i] = T
	end
end
setmetatable(Module, {
	__index = function(p1, Image)
		-- upvalues: Uiblox (copy)
		if not Uiblox[Image] then
			error(("%q is not a valid member of Images"):format((tostring(Image))), 2)
			
			return
		end
		local Data = {
			ImageRectOffset = Vector2.new(0, 0),
			ImageRectSize = Vector2.new(0, 0),
			Image = Image
		}
		p1[Image] = Data
		
		return Data
	end
})

return Module