-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("SduiCoreSystem").Parent
local SignalsModule = require(Parent.Signals)
local _ = require(Parent.UniversalAppPolicy)

local function createSduiPolicyStore()
	-- upvalues: SignalsModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	
	return { getAppPolicy = Signal, setAppPolicy = Signal2 }
end

local Data = nil

return function()
	-- upvalues: Data (ref), SignalsModule (copy)
	if Data == nil then
		local Signal, Signal2 = SignalsModule.createSignal(nil)
		Data = { getAppPolicy = Signal, setAppPolicy = Signal2 }
	end
	return Data
end