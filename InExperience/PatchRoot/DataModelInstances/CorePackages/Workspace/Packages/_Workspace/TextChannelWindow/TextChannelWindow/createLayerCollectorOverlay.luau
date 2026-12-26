-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local CoreGui = game:GetService("CoreGui")

local function getEffectiveAdornee(p1) --[[ Line: 5 | Recovered 2 calls inlined by the compiler ]]
	if p1.Adornee == nil then
		local Parent = p1.Parent
		
		return if Parent and Parent:IsA("BasePart") then Parent else nil
	else
		return p1.Adornee
	end
end

local function connectSurfaceGuiSync(Object, ScrollFrame, List)
	-- upvalues: getEffectiveAdornee (copy)
	local function syncAdornee()
		-- upvalues: ScrollFrame (copy), Object (copy), getEffectiveAdornee (upval)
		local EffectiveAdornee = getEffectiveAdornee(Object)
		ScrollFrame.Adornee = EffectiveAdornee
	end
	
	table.insert(List, Object:GetPropertyChangedSignal("Adornee"):Connect(syncAdornee))
	table.insert(List, Object:GetPropertyChangedSignal("Parent"):Connect(syncAdornee))
	table.insert(List, Object:GetPropertyChangedSignal("Face"):Connect(function()
		-- upvalues: ScrollFrame (copy), Object (copy)
		ScrollFrame.Face = Object.Face
	end))
	table.insert(List, Object:GetPropertyChangedSignal("SizingMode"):Connect(function()
		-- upvalues: ScrollFrame (copy), Object (copy)
		ScrollFrame.SizingMode = Object.SizingMode
		ScrollFrame.CanvasSize = Object.CanvasSize
		ScrollFrame.PixelsPerStud = Object.PixelsPerStud
	end))
	table.insert(List, Object:GetPropertyChangedSignal("CanvasSize"):Connect(function()
		-- upvalues: ScrollFrame (copy), Object (copy)
		ScrollFrame.CanvasSize = Object.CanvasSize
	end))
	table.insert(List, Object:GetPropertyChangedSignal("PixelsPerStud"):Connect(function()
		-- upvalues: ScrollFrame (copy), Object (copy)
		ScrollFrame.PixelsPerStud = Object.PixelsPerStud
	end))
end

local function connectScreenGuiSync(Object, ScreenGui, List)
	table.insert(List, Object:GetPropertyChangedSignal("ZIndexBehavior"):Connect(function()
		-- upvalues: ScreenGui (copy), Object (copy)
		ScreenGui.ZIndexBehavior = Object.ZIndexBehavior
	end))
end

return {
	create = function(p1, Object)
		-- upvalues: CoreGui (copy), getEffectiveAdornee (copy)
		if Object and Object:IsA("SurfaceGui") then
			local SurfaceGui = Instance.new("SurfaceGui")
			SurfaceGui.Name = "TextChannelWindowOverlay_" .. p1.Name
			SurfaceGui.ResetOnSpawn = false
			local EffectiveAdornee = getEffectiveAdornee(Object)
			SurfaceGui.Adornee = EffectiveAdornee
			SurfaceGui.Face = Object.Face
			SurfaceGui.SizingMode = Object.SizingMode
			SurfaceGui.CanvasSize = Object.CanvasSize
			SurfaceGui.PixelsPerStud = Object.PixelsPerStud
			SurfaceGui.Parent = CoreGui
			
			return SurfaceGui
		else
			local ScreenGui = Instance.new("ScreenGui")
			ScreenGui.Name = "TextChannelWindowOverlay_" .. p1.Name
			ScreenGui.ResetOnSpawn = false
			
			if Object and Object:IsA("ScreenGui") then
				ScreenGui.IgnoreGuiInset = false
				ScreenGui.ScreenInsets = Enum.ScreenInsets.CoreUISafeInsets
				ScreenGui.DisplayOrder = -1
				ScreenGui.ZIndexBehavior = Object.ZIndexBehavior
			else
				ScreenGui.IgnoreGuiInset = true
				ScreenGui.DisplayOrder = -1
				ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
			end
			ScreenGui.Parent = CoreGui
			
			return ScreenGui
		end
	end,
	connect = function(Object, ScreenGui, List)
		-- upvalues: connectSurfaceGuiSync (copy)
		if Object == nil then return end
		if Object:IsA("SurfaceGui") then
			connectSurfaceGuiSync(Object, ScreenGui, List)
			
			return
		end
		if Object:IsA("ScreenGui") then
			table.insert(List, Object:GetPropertyChangedSignal("ZIndexBehavior"):Connect(function()
				-- upvalues: ScreenGui (copy), Object (copy)
				ScreenGui.ZIndexBehavior = Object.ZIndexBehavior
			end))
		end
	end
}