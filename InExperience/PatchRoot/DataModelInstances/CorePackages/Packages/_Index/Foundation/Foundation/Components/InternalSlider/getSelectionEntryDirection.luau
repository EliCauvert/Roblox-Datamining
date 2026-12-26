-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.8ms ]]

local UserInputService = require(script:FindFirstAncestor("Foundation").Utility.Wrappers.Services).UserInputService
local ConstantsModule = require(script.Parent.constants)

local function getActiveGamepad() --[[ Line: 7 | Recovered 10 calls inlined by the compiler ]]
	-- upvalues: UserInputService (copy)
	local LastInputType = UserInputService:GetLastInputType()
	
	return if LastInputType.Name:match("^Gamepad") and table.find(UserInputService:GetConnectedGamepads(), LastInputType) ~= nil then LastInputType else nil
end

local function isHeld(Down, DPadDown) --[[ Line: 18 | Recovered 8 calls inlined by the compiler ]]
	-- upvalues: UserInputService (copy), getActiveGamepad (copy)
	if UserInputService:IsKeyDown(Down) then
		return true
	else
		local ActiveGamepad = getActiveGamepad()
		
		return ActiveGamepad ~= nil and UserInputService:IsGamepadButtonDown(ActiveGamepad, DPadDown)
	end
end

local function getThumbstickDirection(p1): number
	-- upvalues: UserInputService (copy), ConstantsModule (copy), getActiveGamepad (copy)
	local ActiveGamepad = getActiveGamepad()
	
	if not ActiveGamepad then
		return 0
	end
	for _, Input in UserInputService:GetGamepadState(ActiveGamepad) do
		if Input.KeyCode == Enum.KeyCode.Thumbstick1 then
			local X = Input.Position.X
			local Y = Input.Position.Y
			local IsThumbstickDeadzoneBelow: boolean = if p1 then ConstantsModule.thumbstickDeadzone <= Y or ConstantsModule.thumbstickDeadzone <= X else ConstantsModule.thumbstickDeadzone <= X or Y <= -ConstantsModule.thumbstickDeadzone
			local IsYBelow: boolean = if p1 then Y <= -ConstantsModule.thumbstickDeadzone or X <= -ConstantsModule.thumbstickDeadzone else X <= -ConstantsModule.thumbstickDeadzone or Y >= ConstantsModule.thumbstickDeadzone
			
			return if IsThumbstickDeadzoneBelow then 1 elseif IsYBelow then -1 else 0
		end
	end
	return 0
end

return function(p2)
	-- upvalues: UserInputService (copy), getThumbstickDirection (copy), getActiveGamepad (copy), isHeld (copy)
	local IsHeld = nil
	if p2 then
		local DPadUp = Enum.KeyCode.DPadUp
		IsHeld = isHeld(Enum.KeyCode.Up, DPadUp)
		if not IsHeld then
			local DPadRight = Enum.KeyCode.DPadRight
			IsHeld = isHeld(Enum.KeyCode.Right, DPadRight)
		end
	else
		local DPadRight = Enum.KeyCode.DPadRight
		IsHeld = isHeld(Enum.KeyCode.Right, DPadRight)
		if not IsHeld then
			local DPadDown = Enum.KeyCode.DPadDown
			IsHeld = isHeld(Enum.KeyCode.Down, DPadDown)
		end
	end
	local IsHeld1 = nil
	if p2 then
		local DPadDown = Enum.KeyCode.DPadDown
		IsHeld1 = isHeld(Enum.KeyCode.Down, DPadDown)
		if not IsHeld1 then
			local DPadLeft = Enum.KeyCode.DPadLeft
			IsHeld1 = isHeld(Enum.KeyCode.Left, DPadLeft)
		end
	else
		local DPadLeft = Enum.KeyCode.DPadLeft
		IsHeld1 = isHeld(Enum.KeyCode.Left, DPadLeft)
		if not IsHeld1 then
			local DPadUp = Enum.KeyCode.DPadUp
			IsHeld1 = isHeld(Enum.KeyCode.Up, DPadUp)
		end
	end
	return if IsHeld then 1 elseif IsHeld1 then -1 else getThumbstickDirection(p2)
end