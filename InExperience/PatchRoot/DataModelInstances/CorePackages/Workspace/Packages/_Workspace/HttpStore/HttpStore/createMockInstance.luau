-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local CreateMockHttpStoreFunction = require(script.Parent.Parent.InternalHttpStore).createMockHttpStore

return function()
	-- upvalues: CreateMockHttpStoreFunction (copy)
	local MockHttpStore = CreateMockHttpStoreFunction()
	
	return {
		get = function()
			-- upvalues: MockHttpStore (copy)
			return MockHttpStore
		end,
		_create = function()
			-- upvalues: MockHttpStore (copy)
			return MockHttpStore
		end,
		_dispose = function()
			-- upvalues: MockHttpStore (copy)
			MockHttpStore.reset()
		end,
		setResponse = MockHttpStore.setResponse,
		reset = MockHttpStore.reset,
		mockStore = MockHttpStore
	}
end