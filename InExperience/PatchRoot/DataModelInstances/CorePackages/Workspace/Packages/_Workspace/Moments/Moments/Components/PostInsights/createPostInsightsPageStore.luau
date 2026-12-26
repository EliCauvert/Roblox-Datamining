-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local _ = require(Parent.MomentsTypes)
local SignalsModule = require(Parent.Signals)
local _ = require(Moments.Components.Feed.Items.Moment.createMomentStore)
local CreateSignalFunction = SignalsModule.createSignal

return function()
	-- upvalues: CreateSignalFunction (copy)
	local Signal, Signal2 = CreateSignalFunction(false)
	local Signal1, Signal2_1 = CreateSignalFunction(nil)
	
	return {
		getIsOpen = Signal,
		getContext = Signal1,
		open = function(p1)
			-- upvalues: Signal2_1 (copy), Signal2 (copy)
			Signal2_1(p1)
			Signal2(true)
		end,
		close = function()
			-- upvalues: Signal2 (copy)
			Signal2(false)
		end,
		reset = function()
			-- upvalues: Signal2 (copy), Signal2_1 (copy)
			Signal2(false)
			Signal2_1(nil)
		end
	}
end