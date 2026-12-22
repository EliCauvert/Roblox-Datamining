local Parent = script:FindFirstAncestor("RobloxAppHost").Parent
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local CreateFrameClockModule = require(Parent.Dev.HostDev.createFrameClock)
local CreateRobloxAppHostModule = require(script.Parent.createRobloxAppHost)

return function(p1)
	-- upvalues: CreateTestDisplayStoreModule (copy), CreateRobloxAppHostModule (copy), CreateFrameClockModule (copy)
	local Copy = table.clone(p1 or {})
	
	if Copy.createDisplayStore == nil then
		function Copy.createDisplayStore()
			-- upvalues: CreateTestDisplayStoreModule (upval)
			return CreateTestDisplayStoreModule({})
		end
	end
	if Copy.policies == nil and not Copy.readsEnginePolicy then
		Copy.policies = {}
	end
	Copy.inTest = true
	local RobloxAppHostModule = CreateRobloxAppHostModule(Copy)
	local FrameClockModule = CreateFrameClockModule()
	RobloxAppHostModule.clock = FrameClockModule
	
	return RobloxAppHostModule, FrameClockModule
end