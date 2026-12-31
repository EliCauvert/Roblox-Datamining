local FreezeIdentityModule = require(script.Parent.freezeIdentity)
local _ = require(script.Parent.Types)

local function _(ScreenGui): boolean
	return not ScreenGui.IgnoreGuiInset and ScreenGui.ScreenInsets == Enum.ScreenInsets.CoreUISafeInsets
end

local function makeStatic(Frame)
	for _, descendant in Frame:GetDescendants() do
		if descendant:IsA("GuiObject") then
			descendant.Active = false
			descendant.Interactable = false
			descendant.Selectable = false
		end
		if descendant:IsA("GuiButton") then
			descendant.Modal = false
		end
	end
end

return {
	create = function(p1, Parent, ZIndex, Callback)
		-- upvalues: FreezeIdentityModule (copy), makeStatic (copy)
		local Scene3DExperienceGui = Instance.new("Frame")
		Scene3DExperienceGui.Name = "Scene3DExperienceGui"
		Scene3DExperienceGui.BackgroundTransparency = 1
		Scene3DExperienceGui.ClipsDescendants = true
		Scene3DExperienceGui.Size = UDim2.fromScale(1, 1)
		Scene3DExperienceGui.ZIndex = ZIndex
		local CapturedScreen = Instance.new("Frame")
		CapturedScreen.Name = "CapturedScreen"
		CapturedScreen.BackgroundTransparency = 1
		CapturedScreen.AnchorPoint = Vector2.new(0.5, 0.5)
		CapturedScreen.Position = UDim2.fromScale(0.5, 0.5)
		CapturedScreen.Size = UDim2.fromOffset(p1.viewportSize.X, p1.viewportSize.Y)
		CapturedScreen.Parent = Scene3DExperienceGui
		local Scale = Instance.new("UIScale")
		Scale.Parent = CapturedScreen
		
		for ZIndex1, screenGui in p1.screenGuis do
			local Frame = Instance.new("Frame")
			Frame.Name = screenGui.Name
			Frame.BackgroundTransparency = 1
			Frame.ZIndex = ZIndex1
			
			if not screenGui.IgnoreGuiInset and screenGui.ScreenInsets == Enum.ScreenInsets.CoreUISafeInsets then
				Frame.Position = UDim2.fromOffset(p1.insetTopLeft.X, p1.insetTopLeft.Y)
				Frame.Size = UDim2.new(1, -p1.insetTopLeft.X, 1, -p1.insetTopLeft.Y)
			else
				Frame.Size = UDim2.fromScale(1, 1)
			end
			for _, child in screenGui:GetChildren() do
				local Copy = child:Clone()
				
				if Copy ~= nil then
					Copy.Parent = Frame
				end
			end
			FreezeIdentityModule.strip(Frame)
			makeStatic(Frame)
			Frame.Parent = CapturedScreen
		end
		local function rescale()
			-- upvalues: Callback (copy), Scale (copy), Scene3DExperienceGui (copy), p1 (copy)
			Scale.Scale = Scene3DExperienceGui.AbsoluteSize.Y / p1.viewportSize.Y * (if Callback == nil then 1 else Callback())
		end
		
		local Connection = Scene3DExperienceGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(rescale)
		Scene3DExperienceGui.Parent = Parent
		Scale.Scale = Scene3DExperienceGui.AbsoluteSize.Y / p1.viewportSize.Y * (if Callback == nil then 1 else Callback())
		
		return {
			destroy = function()
				-- upvalues: Connection (copy), Scene3DExperienceGui (copy)
				Connection:Disconnect()
				Scene3DExperienceGui:Destroy()
			end,
			rescale = rescale
		}
	end
}