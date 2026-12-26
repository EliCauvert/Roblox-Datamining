-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local RoduxModule = require(Parent1.Rodux)
local CryoModule = require(Parent1.Cryo)
local _ = require(Parent.Types)

return RoduxModule.createReducer({ IsOpen = false, SelectedCaptures = {} }, {
	[require(Parent.Actions.CaptureManagerClosed).name] = function(p1, _)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, { IsOpen = false, SelectedCaptures = {} })
	end,
	[require(Parent.Actions.CaptureManagerOpened).name] = function(p1, _)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, { IsOpen = true })
	end,
	[require(Parent.Actions.CapturesRetrieved).name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, {
			IsOpen = p1.IsOpen and #p2.captures > 0,
			SelectedCaptures = {}
		})
	end,
	[require(Parent.Actions.UpdateSelectedCaptures).name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, { SelectedCaptures = p2.selectedCaptures })
	end
})