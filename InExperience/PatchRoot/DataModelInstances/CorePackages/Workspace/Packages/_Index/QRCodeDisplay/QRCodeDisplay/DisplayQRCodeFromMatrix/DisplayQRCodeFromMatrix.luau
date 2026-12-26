-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local AssetService = game:GetService("AssetService")
local Parent = script:FindFirstAncestor("QRCodeDisplay").Parent
local ReactModule = require(Parent.React)
local DashModule = require(Parent.Dash)
local DrawImageModule = require(script.Parent.drawImage)
local Config = {
	backgroundTransparency = 0,
	pixelTransparency = 0,
	sideLength = 200,
	backgroundColor3 = Color3.fromRGB(255, 255, 255),
	pixelColor3 = Color3.fromRGB(0, 0, 0)
}

local function getQrCodeImageSize(SideLength, Degrees: number) --[[ Line: 36 | Recovered 1 call inlined by the compiler ]]
	if not Degrees then
		return SideLength
	end
	assert(type(Degrees) == "number", "rotation must be a number")
	
	if Degrees % 90 == 0 then
		return SideLength
	else
		local RadiansDegrees = math.rad(Degrees)
		
		return (math.round(SideLength / (math.sin(RadiansDegrees) + math.cos(RadiansDegrees))))
	end
end

return function(p1)
	-- upvalues: DashModule (copy), Config (copy), ReactModule (copy), AssetService (copy), DrawImageModule (copy), getQrCodeImageSize (copy)
	local JoinResult = DashModule.join(Config, p1)
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local Ref = ReactModule.createRef()
	local SideLength = JoinResult.sideLength
	local QrCodeRotation: number = JoinResult.qrCodeRotation
	local QrCodeImageSize: number = getQrCodeImageSize(SideLength, QrCodeRotation)
	ReactModule.useEffect(function()
		-- upvalues: Ref (copy), QrCodeImageSize (copy), AssetService (upval), UseStateResult2 (copy), DrawImageModule (upval), JoinResult (copy)
		if not Ref.current or Ref.current.Size.X ~= QrCodeImageSize then
			Ref.current = AssetService:CreateEditableImage({ Size = Vector2.new(QrCodeImageSize, QrCodeImageSize) })
			UseStateResult2(Content.fromObject(Ref.current))
		end
		DrawImageModule(Ref.current, QrCodeImageSize, JoinResult.qrCodeMatrix, JoinResult.pixelColor3, JoinResult.pixelTransparency)
	end, {
		QrCodeImageSize,
		JoinResult.qrCodeMatrix,
		JoinResult.pixelColor3,
		JoinResult.pixelTransparency
	})
	
	return ReactModule.createElement("Frame", {
		BorderSizePixel = 0,
		BackgroundColor3 = JoinResult.backgroundColor3,
		BackgroundTransparency = JoinResult.backgroundTransparency,
		Size = UDim2.fromOffset(JoinResult.sideLength, JoinResult.sideLength)
	}, {
		ImageLabel = ReactModule.createElement("ImageLabel", {
			BackgroundTransparency = 1,
			AnchorPoint = Vector2.new(0.5, 0.5),
			ImageContent = UseStateResult,
			Position = UDim2.fromScale(0.5, 0.5),
			Rotation = JoinResult.qrCodeRotation,
			Size = UDim2.fromOffset(QrCodeImageSize, QrCodeImageSize)
		})
	})
end