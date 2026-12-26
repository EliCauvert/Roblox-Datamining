-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Enter = {
	Enum.KeyCode.Return,
	Enum.KeyCode.KeypadEnter,
	Enum.KeyCode.ButtonA
}

return {
	thumbstickDeadzone = 0.8,
	enter = Enter,
	exit = { Enum.KeyCode.Backspace, Enum.KeyCode.ButtonB },
	stepIncrement = {
		horizontal = { Enum.KeyCode.Right, Enum.KeyCode.DPadRight },
		vertical = { Enum.KeyCode.Up, Enum.KeyCode.DPadUp }
	},
	stepDecrement = {
		horizontal = { Enum.KeyCode.Left, Enum.KeyCode.DPadLeft },
		vertical = { Enum.KeyCode.Down, Enum.KeyCode.DPadDown }
	},
	thumbSwitch = Enter,
	coarseIncrement = { Enum.KeyCode.ButtonR1 },
	coarseDecrement = { Enum.KeyCode.ButtonL1 },
	analogStep = { Enum.KeyCode.Thumbstick1 }
}