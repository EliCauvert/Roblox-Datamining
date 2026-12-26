-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local UserInputService = game:GetService("UserInputService")
local Cryo = require(script:FindFirstAncestor("PurchasePrompt").Parent.PurchasePromptDeps).Cryo
local Module = {}
Module.__index = Module

function Module.new(p1)
	-- upvalues: Cryo (copy), Module (copy), UserInputService (copy)
	local Data = {
		_inputConnection = nil,
		_clickCount = 0,
		_startTime = tick(),
		_options = Cryo.Dictionary.join({
			clickSpeedThreshold = 3,
			clickTimeWindow = 1,
			initialDelay = 1,
			buttonInput = nil
		}, p1 or {})
	}
	setmetatable(Data, Module)
	Data._inputConnection = UserInputService.InputBegan:Connect(function(Input)
		-- upvalues: Data (copy)
		Data:_onInput(Input)
	end)
	
	return Data
end

function Module:_onInput(Input)
	local UserInputType = Input.UserInputType
	local IsUserInputTypeMatch: boolean = UserInputType == Enum.UserInputType.MouseButton1 or UserInputType == Enum.UserInputType.Touch
	
	if self._options.buttonInput ~= nil and Input.KeyCode == self._options.buttonInput or IsUserInputTypeMatch then
		self._clickCount += 1
		delay(self._options.clickTimeWindow, function()
			-- upvalues: self (copy)
			self._clickCount -= 1
		end)
	end
end

function Module:isClickValid(): boolean
	-- upvalues: UserInputService (copy)
	return UserInputService.MouseBehavior ~= Enum.MouseBehavior.LockCurrentPosition and (not (tick() - self._startTime < self._options.initialDelay) and self._clickCount / self._options.clickTimeWindow < self._options.clickSpeedThreshold)
end

function Module:destroy()
	self._inputConnection:Disconnect()
end

return Module