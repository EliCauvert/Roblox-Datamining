-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local CorePackages = game:GetService("CorePackages")
local VRHub = require(CorePackages.Workspace.Packages.VrCommon).VRHub
local IsVRAppBuildFunction = require(CorePackages.Workspace.Packages.AppCommonLib).IsVRAppBuild
local ReactModule = require(CorePackages.Packages.React)
local RunService = game:GetService("RunService")
local ToolTipModule = require(script.Parent.ToolTip)
local LuauPolyfillModule = require(CorePackages.Packages.LuauPolyfill)
local T = {}

local function onRenderStepped(_)
	-- upvalues: IsVRAppBuildFunction (copy), T (copy), VRHub (copy)
	if IsVRAppBuildFunction() then
		for _, Value in pairs(T) do
			local ControllerModel = VRHub:GetControllerModel(Value.Button.Controller)
			local ButtonPosition = if ControllerModel then ControllerModel:getButtonPosition(Value.Button.ButtonKeycode) else nil
			
			if Value.Part then
				if ControllerModel == nil or ButtonPosition == nil then
					Value.Part.Position = Vector3.new(-99999, -99999, -99999)
				else
					Value.Part.Position = ButtonPosition
				end
			end
		end
	end
end

function spawnTooltipPart()
	local TooltipPart = Instance.new("Part")
	TooltipPart.Name = "TooltipPart"
	TooltipPart.Position = Vector3.new(0, -100, 0)
	TooltipPart.Anchored = true
	TooltipPart.CanCollide = false
	TooltipPart.Transparency = 1
	TooltipPart.Size = Vector3.new(0.10000000149011612, 0.10000000149011612, 0.10000000149011612)
	TooltipPart.Parent = game.Workspace
	local Billboard = Instance.new("BillboardGui")
	Billboard.Parent = TooltipPart
	Billboard.Adornee = TooltipPart
	Billboard.AlwaysOnTop = true
	Billboard.Active = false
	Billboard.Size = UDim2.new(1, 0, 1, 0)
	
	return TooltipPart
end

function showTooltipText(p1)
	for _, Label in ipairs(p1.Part:GetDescendants()) do
		if Label:IsA("TextLabel") and Label.Name == "Body" then
			Label.ZIndex = 10
		end
	end
end

function Tooltips(p2)
	-- upvalues: T (copy), ReactModule (copy), RunService (copy), onRenderStepped (copy), LuauPolyfillModule (copy), ToolTipModule (copy)
	for i, TooltipButton in pairs(p2.tooltipButtons) do
		T[i] = { Button = TooltipButton, Part = spawnTooltipPart() }
	end
	ReactModule.useEffect(function()
		-- upvalues: T (upval)
		for _, Value in pairs(T) do
			showTooltipText(Value)
		end
	end, {})
	RunService.RenderStepped:Connect(onRenderStepped)
	
	return ReactModule.createElement("Frame", {}, (LuauPolyfillModule.Array.map(T, function(p3, p4)
		-- upvalues: ReactModule (upval), ToolTipModule (upval), p2 (copy)
		return (ReactModule.createElement(ToolTipModule, {
			controllerPart = p3.Part,
			tooltipText = p2.tooltipButtons[p4].Text
		}))
	end)))
end

return Tooltips