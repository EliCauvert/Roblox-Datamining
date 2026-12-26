-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script.Parent
local GetDeprecatedIconImageSetDataModule = require(Parent.Deprecated.GetDeprecatedIconImageSetData)
local StaticFallbackImagesModule = require(Parent.Deprecated.StaticFallbackImages)
local DeprecatedIconImageSetDataModule = GetDeprecatedIconImageSetDataModule((require(Parent.getResolutionScale)()))
local Uiblox = require(Parent.Parent.BuilderIcons).Migration.uiblox
local WhitelistedIconAssetsModule = require(Parent.whitelistedIconAssets)
local Module = {}

for i, Value in DeprecatedIconImageSetDataModule do
	if Uiblox[i] and WhitelistedIconAssetsModule[i] == nil then
		local T = {}
		
		for i1, Value1 in Value do
			if i1 == "ImageSet" then
				T.Image = StaticFallbackImagesModule[Value1]
			else
				T[i1] = Value1
			end
		end
		Module[i] = T
	end
end
return Module