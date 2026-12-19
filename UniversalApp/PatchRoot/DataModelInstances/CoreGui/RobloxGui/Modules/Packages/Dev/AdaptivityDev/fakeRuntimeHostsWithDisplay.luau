local FakeRuntimeHostsModule = require(script:FindFirstAncestor("AdaptivityDev").Parent.Parent.Dev.HostDev.fakeRuntimeHosts)
local CreateTestDisplayStoreModule = require(script.Parent.createTestDisplayStore)

return function(p1)
	-- upvalues: FakeRuntimeHostsModule (copy), CreateTestDisplayStoreModule (copy)
	local FakeRuntimeHostsModuleResult = FakeRuntimeHostsModule(p1)
	
	return function(p2, p3, ...)
		-- upvalues: CreateTestDisplayStoreModule (upval), FakeRuntimeHostsModuleResult (copy)
		local TestDisplayStoreModule = CreateTestDisplayStoreModule(p2)
		local Copy = table.clone(p3 or {})
		
		function Copy.createDisplayStore()
			-- upvalues: TestDisplayStoreModule (copy)
			return TestDisplayStoreModule
		end
		
		return FakeRuntimeHostsModuleResult(Copy, ...), TestDisplayStoreModule
	end
end