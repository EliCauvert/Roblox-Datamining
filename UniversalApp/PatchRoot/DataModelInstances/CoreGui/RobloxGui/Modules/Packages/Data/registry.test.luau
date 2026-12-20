local Parent = script:FindFirstAncestor("Data").Parent
local HostScopedRegistryModule = require(Parent.Data.hostScopedRegistry)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
DescribeFunction("Data.createRegistry", function()
	-- upvalues: ItFunction (copy), Callback (copy), HostScopedRegistryModule (copy), ExpectFunction (copy)
	ItFunction("resolves once per registration, peeks without loading, sorts keys and clears per host", function()
		-- upvalues: Callback (upval), HostScopedRegistryModule (upval), ExpectFunction (upval)
		Callback()
		local List = {}
		local DataTestRegistry = HostScopedRegistryModule("DataTest.registry", function(p1, p2)
			-- upvalues: List (copy)
			table.insert(List, p2)
			
			return { view = p1.load(), placeholder = p1.placeholder }
		end)
		local DataTestRegistryResult = DataTestRegistry()
		DataTestRegistryResult.registerAll({
			Tile = {
				placeholder = "skeleton",
				load = function()
					return function(p1): string
						return `tile {p1.title}`
					end
				end
			},
			Card = {
				load = function()
					return function(p1): string
						return `card {p1.title}`
					end
				end
			}
		})
		ExpectFunction(DataTestRegistryResult.peek("Tile").placeholder).toBe("skeleton")
		ExpectFunction(List).toEqual({})
		ExpectFunction(DataTestRegistryResult.keys()).toEqual({ "Card", "Tile" })
		local Tile = DataTestRegistryResult.get("Tile")
		ExpectFunction(Tile.view({ title = "a" })).toBe("tile a")
		ExpectFunction(DataTestRegistryResult.get("Tile")).toBe(Tile)
		ExpectFunction(List).toEqual({ "Tile" })
		ExpectFunction(DataTestRegistryResult.get("Missing")).toBeNil()
		DataTestRegistryResult.register("Tile", {
			load = function()
				return function(p1): string
					return `new {p1.title}`
				end
			end
		})
		ExpectFunction(DataTestRegistryResult.get("Tile").view({ title = "b" })).toBe("new b")
		ExpectFunction(List).toEqual({ "Tile", "Tile" })
		ExpectFunction(DataTestRegistryResult.get("Card")).never.toBeNil()
		Callback()
		ExpectFunction(DataTestRegistry().keys()).toEqual({})
	end)
end)