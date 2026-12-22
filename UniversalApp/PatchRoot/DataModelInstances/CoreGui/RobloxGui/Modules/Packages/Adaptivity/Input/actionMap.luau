local Adaptivity = require(script:FindFirstAncestor("Adaptivity").Parent.Host.createLogger)("Adaptivity")
local Frozen = table.freeze({
	[Enum.KeyCode.ButtonR1] = "Right",
	[Enum.KeyCode.ButtonR2] = "Right",
	[Enum.KeyCode.ButtonR3] = "Right",
	[Enum.KeyCode.ButtonA] = "Right",
	[Enum.KeyCode.ButtonB] = "Right",
	[Enum.KeyCode.ButtonL1] = "Left",
	[Enum.KeyCode.ButtonL2] = "Left",
	[Enum.KeyCode.ButtonL3] = "Left",
	[Enum.KeyCode.ButtonX] = "Left",
	[Enum.KeyCode.ButtonY] = "Left"
})

local function keyboard(KeyCode)
	return table.freeze({ device = "Keyboard", keyCode = KeyCode })
end

local function gamepad(ButtonR)
	return table.freeze({ device = "Gamepad", keyCode = ButtonR })
end

local function action(Tbl, Tbl1)
	return table.freeze({
		bindings = table.freeze(Tbl),
		hold = if Tbl1 then table.freeze(Tbl1) else nil
	})
end

local Frozen1 = table.freeze({
	NavigateBack = table.freeze({
		hold = nil,
		bindings = table.freeze({
			table.freeze({ device = "Gamepad", keyCode = Enum.KeyCode.ButtonB }),
			keyboard(Enum.KeyCode.Escape)
		})
	}),
	Search = table.freeze({
		hold = nil,
		bindings = table.freeze({
			table.freeze({ device = "Gamepad", keyCode = Enum.KeyCode.ButtonY }),
			keyboard(Enum.KeyCode.Slash)
		})
	}),
	ScrollUp = table.freeze({
		hold = nil,
		bindings = table.freeze({
			table.freeze({ device = "Keyboard", keyCode = Enum.KeyCode.PageUp }),
			keyboard(Enum.KeyCode.LeftBracket)
		})
	}),
	ScrollDown = table.freeze({
		hold = nil,
		bindings = table.freeze({
			table.freeze({ device = "Keyboard", keyCode = Enum.KeyCode.PageDown }),
			keyboard(Enum.KeyCode.RightBracket)
		})
	}),
	TabForward = table.freeze({
		hold = nil,
		bindings = table.freeze({ gamepad(Enum.KeyCode.ButtonR1) })
	}),
	TabBackward = table.freeze({
		hold = nil,
		bindings = table.freeze({ gamepad(Enum.KeyCode.ButtonL1) })
	}),
	HoldToPlay = action({ gamepad(Enum.KeyCode.ButtonA) }, { intentSec = 0.25, holdSec = 0.75 }),
	HoldToEnterOverlay = action({ gamepad(Enum.KeyCode.ButtonSelect) }, { intentSec = 0.25, holdSec = 1 }),
	OpenQuickMenu = table.freeze({
		hold = nil,
		bindings = table.freeze({ gamepad(Enum.KeyCode.ButtonStart) })
	}),
	OpenMenu = table.freeze({
		hold = nil,
		bindings = table.freeze({ gamepad(Enum.KeyCode.ButtonR2) })
	})
})
local v1 = (function()
	-- upvalues: Frozen1 (copy)
	local Tbl = {}
	
	for i, value in Frozen1 do
		local KeyCodes = {}
		local config = { Keyboard = {}, Gamepad = {} }
		
		for _, binding in value.bindings do
			table.insert(KeyCodes, binding.keyCode)
			table.insert(config[binding.device], binding.keyCode)
		end
		Tbl[i] = table.freeze({
			All = table.freeze(KeyCodes),
			Keyboard = table.freeze(config.Keyboard),
			Gamepad = table.freeze(config.Gamepad)
		})
	end
	return table.freeze(Tbl)
end)()

return (table.freeze({
	actions = Frozen1,
	eventMap = function(List)
		-- upvalues: v1 (copy), Adaptivity (copy)
		local Tbl = {}
		
		for _, Dropped in List do
			for _, value in v1[Dropped].All do
				local Entry = Tbl[value]
				
				if Entry == nil then
					Tbl[value] = Dropped
				elseif Entry ~= Dropped then
					Adaptivity.error("a key is bound by two actions; the first keeps it", { key = value.Name, kept = Entry, dropped = Dropped })
				end
			end
		end
		return table.freeze(Tbl)
	end,
	bindings = function(p1, p2)
		-- upvalues: v1 (copy)
		return v1[p1][if p2 == nil then "All" else p2]
	end,
	holdOf = function(p3)
		-- upvalues: Frozen1 (copy)
		return Frozen1[p3].hold
	end,
	deviceOf = function(p3): string
		local Name: string = p3.Name
		
		return if string.sub(Name, 1, 6) == "Button" or string.sub(Name, 1, 4) == "DPad" or string.sub(Name, 1, 5) == "Thumb" then "Gamepad" else "Keyboard"
	end,
	vrHandOf = function(p3)
		-- upvalues: Frozen (copy)
		return Frozen[p3]
	end,
	focusModeKeys = table.freeze({
		[Enum.KeyCode.Up] = true,
		[Enum.KeyCode.Down] = true,
		[Enum.KeyCode.Left] = true,
		[Enum.KeyCode.Right] = true,
		[Enum.KeyCode.W] = true,
		[Enum.KeyCode.A] = true,
		[Enum.KeyCode.S] = true,
		[Enum.KeyCode.D] = true,
		[Enum.KeyCode.Escape] = true
	}),
	tvRemoteSelectKey = function(p3)
		return if p3 then Enum.KeyCode.ButtonCenter else Enum.KeyCode.Return
	end,
	gamepadFamilyProbeKey = Enum.KeyCode.ButtonA
}))