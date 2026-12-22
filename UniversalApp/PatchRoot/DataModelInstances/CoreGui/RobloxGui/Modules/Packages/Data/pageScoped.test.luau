local Parent = script:FindFirstAncestor("Data").Parent
local PageScopedModule = require(Parent.Data.pageScoped)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)

local function createScope()
	local List = {}
	
	return {
		onDispose = function(p1)
			-- upvalues: List (copy)
			table.insert(List, p1)
		end
	}, function()
		-- upvalues: List (copy)
		for _, value in List do
			value()
		end
	end
end

local Count = 0

local function _()
	-- upvalues: Count (ref), PageScopedModule (copy)
	Count += 1
	
	return PageScopedModule(`PageScopedTest.store{Count}`, function()
		local config = {
			isDisposed = false,
			dispose = function() end
		}
		
		function config.dispose()
			-- upvalues: config (copy)
			config.isDisposed = true
		end
		
		return config
	end)
end

DescribeFunction("pageScoped", function()
	-- upvalues: ItFunction (copy), Callback (copy), Count (ref), PageScopedModule (copy), createScope (copy), ExpectFunction (copy)
	ItFunction("keeps one value per entry key, gives a second entry its own, disposes at the entry end", function()
		-- upvalues: Callback (upval), Count (upval), PageScopedModule (upval), createScope (upval), ExpectFunction (upval)
		Callback()
		Count += 1
		local PageScopedModuleResult = PageScopedModule(`PageScopedTest.store{Count}`, function()
			local config = {
				isDisposed = false,
				dispose = function() end
			}
			
			function config.dispose()
				-- upvalues: config (copy)
				config.isDisposed = true
			end
			
			return config
		end)
		local Scope, Scope2 = createScope()
		local Scope1 = createScope()
		local Page = PageScopedModuleResult.get({ key = "a", name = "Page", scope = Scope }, Scope)
		ExpectFunction(PageScopedModuleResult.get({ key = "a", name = "Page", scope = Scope }, Scope)).toBe(Page)
		ExpectFunction(PageScopedModuleResult.get({ key = "b", name = "Page", scope = Scope1 }, Scope1)).never.toBe(Page)
		Scope2()
		ExpectFunction(Page.isDisposed).toBe(true)
		ExpectFunction(PageScopedModuleResult.get({ key = "a", name = "Page", scope = Scope }, Scope)).never.toBe(Page)
	end)
	ItFunction("lives with the reader's scope outside a route entry", function()
		-- upvalues: Callback (upval), Count (upval), PageScopedModule (upval), createScope (upval), ExpectFunction (upval)
		Callback()
		Count += 1
		local PageScopedModuleResult = PageScopedModule(`PageScopedTest.store{Count}`, function()
			local config = {
				isDisposed = false,
				dispose = function() end
			}
			
			function config.dispose()
				-- upvalues: config (copy)
				config.isDisposed = true
			end
			
			return config
		end)
		local Scope, Scope2 = createScope()
		local GetResult = PageScopedModuleResult.get(nil, Scope)
		ExpectFunction(PageScopedModuleResult.get(nil, Scope)).toBe(GetResult)
		Scope2()
		ExpectFunction(GetResult.isDisposed).toBe(true)
	end)
end)