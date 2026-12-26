-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local GuiService = game:GetService("GuiService")
local AvatarIdentification = require(Parent1.AvatarIdentification).AvatarIdentification
local DashModule = require(Parent1.Dash)
local GetAvatarAssetsModule = require(Parent.Utils.getAvatarAssets)
local CaptureMetadataGetAvatarsTimeoutMs = game:DefineFastInt("CaptureMetadataGetAvatarsTimeoutMs", 150)
local CaptureMetadataMaxAvatars = game:DefineFastInt("CaptureMetadataMaxAvatars", 5)
local CaptureMetadataMinAvatarBoundingBoxPixels = game:DefineFastInt("CaptureMetadataMinAvatarBoundingBoxPixels", 200)
local CaptureMetadataMinHitRatePercentage = game:DefineFastInt("CaptureMetadataMinHitRatePercentage", 50)

local function getViewportSize()
	local CurrentCamera = workspace.CurrentCamera
	
	if not CurrentCamera then return end
	return CurrentCamera.ViewportSize
end

local RoundFunction = math.round

local function vec2ToTable(Vector)
	-- upvalues: RoundFunction (copy)
	return { x = RoundFunction(Vector.X), y = RoundFunction(Vector.Y) }
end

return function()
	-- upvalues: CaptureMetadataGetAvatarsTimeoutMs (copy), AvatarIdentification (copy), DashModule (copy), GuiService (copy), CaptureMetadataMaxAvatars (copy), CaptureMetadataMinHitRatePercentage (copy), CaptureMetadataMinAvatarBoundingBoxPixels (copy), GetAvatarAssetsModule (copy), RoundFunction (copy)
	local CurrentCamera = workspace.CurrentCamera
	local ViewportSize = if CurrentCamera then CurrentCamera.ViewportSize else nil
	
	if not ViewportSize then
		return {}
	end
	local ValuesResult = DashModule.values((AvatarIdentification.getVisibleAvatars(true, CaptureMetadataGetAvatarsTimeoutMs / 1000)))
	local RawScreenScale = GuiService:GetRawScreenScale()
	
	for _, Value in ValuesResult do
		Value.boundingBox.min = Value.boundingBox.min * ViewportSize * RawScreenScale
		Value.boundingBox.max = Value.boundingBox.max * ViewportSize * RawScreenScale
	end
	table.sort(ValuesResult, function(A, B): boolean
		return (B.boundingBox.max - B.boundingBox.min).Magnitude < (A.boundingBox.max - A.boundingBox.min).Magnitude
	end)
	local Count = 0
	local T = {}
	
	for _, Value1 in ValuesResult do
		if CaptureMetadataMaxAvatars <= Count then break end
		Count += 1
		
		if Value1.hitRate < CaptureMetadataMinHitRatePercentage / 100 then continue end
		if (Value1.boundingBox.max - Value1.boundingBox.min).Magnitude < CaptureMetadataMinAvatarBoundingBoxPixels then break end
		local Player = Value1.player
		local AvatarAssetsModule = GetAvatarAssetsModule(Player.Character)
		local UserId = Player.UserId
		local Min = Value1.boundingBox.min
		local Min1 = { x = RoundFunction(Min.X), y = RoundFunction(Min.Y) }
		local Max = Value1.boundingBox.max
		T[UserId] = {
			avatarItems = AvatarAssetsModule,
			boundingBox = {
				min = Min1,
				max = { x = RoundFunction(Max.X), y = RoundFunction(Max.Y) }
			}
		}
	end
	return T
end