-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local GuiService = game:GetService("GuiService")
local Map = {
	[Enum.NormalId.Front] = CFrame.identity,
	[Enum.NormalId.Left] = CFrame.fromEulerAngles(0, math.pi / 2, 0),
	[Enum.NormalId.Back] = CFrame.fromEulerAngles(0, math.pi, 0),
	[Enum.NormalId.Right] = CFrame.fromEulerAngles(0, -(math.pi / 2), 0),
	[Enum.NormalId.Top] = CFrame.fromEulerAnglesYXZ(math.pi / 2, -(math.pi / 2), 0),
	[Enum.NormalId.Bottom] = CFrame.fromEulerAnglesYXZ(-(math.pi / 2), -(math.pi / 2), 0)
}

return function(Object, p1, Camera: Camera)
	-- upvalues: GuiService (copy), Map (copy)
	local Vector = p1 / Object.AbsoluteSize
	
	if Object:IsA("ScreenGui") then
		return p1
	elseif Object:IsA("BillboardGui") then
		local ScreenSpaceBounds = Object:GetScreenSpaceBounds()
		
		return if ScreenSpaceBounds then ScreenSpaceBounds.Min + Vector * Vector2.new(ScreenSpaceBounds.Width, ScreenSpaceBounds.Height) + GuiService:GetInsetArea(Enum.ScreenInsets.None).Min else nil
	elseif not Object:IsA("SurfaceGui") then
		return nil
	else
		local Adornee = Object.Adornee or Object.Parent
		
		if not Adornee or not Adornee:IsA("BasePart") then
			return nil
		end
		local Entry = Map[Object.Face]
		local ScreenPosition, OnScreen = Camera:WorldToScreenPoint(Adornee.CFrame * Entry * ((Entry:Inverse() * Adornee.Size):Abs() * Vector3.new(0.5 - Vector.X, 0.5 - Vector.Y, -0.5)))
		
		if OnScreen then
			return Vector2.new(ScreenPosition.X, ScreenPosition.Y)
		else
			return nil
		end
	end
end