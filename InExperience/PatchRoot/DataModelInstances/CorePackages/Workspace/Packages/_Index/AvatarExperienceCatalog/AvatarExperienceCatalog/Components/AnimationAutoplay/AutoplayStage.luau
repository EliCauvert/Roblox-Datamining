-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.2ms ]]

local TweenService = game:GetService("TweenService")
local AnimationAutoplayTuningModule = require(script.Parent.AnimationAutoplayTuning)
local _ = require(script.Parent.Types)
local _Color3 = Color3.fromRGB(218, 203, 173)
local _Color3_1 = Color3.fromRGB(170, 170, 170)
local v1 = nil
local v2 = nil
local v3 = nil

local function cancelTween() --[[ Line: 32 | Recovered 5 calls inlined by the compiler ]]
	-- upvalues: v3 (ref)
	if v3 then
		v3:Cancel()
		v3 = nil
	end
end

local function createStage()
	-- upvalues: _Color3_1 (copy), _Color3 (copy), AnimationAutoplayTuningModule (copy), v1 (ref), v2 (ref)
	local AnimationAutoplayStage = Instance.new("Frame")
	AnimationAutoplayStage.Name = "AnimationAutoplayStage"
	AnimationAutoplayStage.Size = UDim2.fromScale(1, 1)
	AnimationAutoplayStage.BackgroundTransparency = 1
	AnimationAutoplayStage.Visible = false
	local Viewport = Instance.new("ViewportFrame")
	Viewport.Name = "Viewport"
	Viewport.Size = UDim2.fromScale(1, 1)
	Viewport.BackgroundTransparency = 1
	Viewport.Ambient = _Color3_1
	Viewport.LightColor = _Color3
	Viewport.LightDirection = Vector3.new(-1, -1, 2)
	Viewport.ZIndex = 2
	Viewport.Parent = AnimationAutoplayStage
	local Corner = Instance.new("UICorner")
	Corner.Parent = Viewport
	local WorldModel = Instance.new("WorldModel")
	WorldModel.Parent = Viewport
	local Camera = Instance.new("Camera")
	Camera.CameraType = Enum.CameraType.Scriptable
	Camera.FieldOfView = AnimationAutoplayTuningModule.cameraFieldOfView
	Camera.Parent = Viewport
	Viewport.CurrentCamera = Camera
	AnimationAutoplayStage.Destroying:Connect(function()
		-- upvalues: v1 (upval), AnimationAutoplayStage (copy), v2 (upval)
		if v1 and v1.frame == AnimationAutoplayStage then
			v1 = nil
			v2 = nil
		end
	end)
	
	return {
		frame = AnimationAutoplayStage,
		viewport = Viewport,
		worldModel = WorldModel,
		camera = Camera,
		corner = Corner
	}
end

local function getStage() --[[ Line: 86 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: v1 (ref), createStage (copy)
	if v1 == nil then
		v1 = createStage()
	end
	return v1
end

local function reset(Stage) --[[ Line: 93 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: v3 (ref), cancelTween (copy)
	cancelTween()
	Stage.worldModel:ClearAllChildren()
	Stage.frame.Visible = false
	Stage.viewport.ImageTransparency = 0
end

return {
	acquire = function(Parent, Offset)
		-- upvalues: v1 (ref), createStage (copy), v3 (ref), v2 (ref), TweenService (copy), cancelTween (copy), getStage (copy), reset (copy)
		local Stage = getStage()
		
		if not pcall(function()
			-- upvalues: Stage (ref), Parent (copy)
			Stage.frame.Parent = Parent
		end) then
			v1 = nil
			Stage = getStage()
			Stage.frame.Parent = Parent
		end
		local Stage1 = Stage
		reset(Stage1)
		Stage.corner.CornerRadius = UDim.new(0, Offset)
		local T = {}
		v2 = T
		
		return {
			worldModel = Stage.worldModel,
			camera = Stage.camera,
			getAspectRatio = function()
				-- upvalues: Stage (ref)
				local AbsoluteSize = Stage.viewport.AbsoluteSize
				
				return if AbsoluteSize.X > 0 and AbsoluteSize.Y > 0 then AbsoluteSize.X / AbsoluteSize.Y else 1
			end,
			warmUp = function()
				-- upvalues: v2 (upval), T (copy), Stage (ref)
				if v2 == T then
					Stage.viewport.ImageTransparency = 0.99
					Stage.frame.Visible = true
				end
			end,
			show = function()
				-- upvalues: v2 (upval), T (copy), v3 (upval), Stage (ref), cancelTween (upval)
				if v2 == T then
					cancelTween()
					Stage.viewport.ImageTransparency = 0
					Stage.frame.Visible = true
				end
			end,
			fadeIn = function(Info, Callback)
				-- upvalues: v2 (upval), T (copy), v3 (upval), Stage (ref), TweenService (upval), cancelTween (upval)
				if v2 ~= T then return end
				cancelTween()
				Stage.frame.Visible = true
				local Tween = TweenService:Create(Stage.viewport, Info, { ImageTransparency = 0 })
				v3 = Tween
				Tween.Completed:Connect(function(PlaybackState)
					-- upvalues: v2 (upval), T (upval), Callback (copy)
					if PlaybackState == Enum.PlaybackState.Completed and v2 == T then
						Callback()
					end
				end)
				Tween:Play()
			end,
			isCurrent = function(): boolean
				-- upvalues: v2 (upval), T (copy)
				return v2 == T
			end,
			release = function()
				-- upvalues: v2 (upval), T (copy), Stage (ref), v3 (upval), cancelTween (upval), reset (upval)
				if v2 ~= T then return end
				v2 = nil
				local Stage1 = Stage
				reset(Stage1)
				pcall(function()
					-- upvalues: Stage (upval)
					Stage.frame.Parent = nil
				end)
			end
		}
	end,
	getFrame = function()
		-- upvalues: v1 (ref), createStage (copy), getStage (copy)
		return getStage().frame
	end
}