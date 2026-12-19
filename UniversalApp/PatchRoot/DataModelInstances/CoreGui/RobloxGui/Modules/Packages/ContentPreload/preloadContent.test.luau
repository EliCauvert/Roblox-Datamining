local Parent = script:FindFirstAncestor("ContentPreload").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local PreloadContentModule = require(script.Parent.preloadContent)
local GetServiceFunction = game.GetService
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
local Config = nil
Jest.spyOn(game, "GetService").mockImplementation(function(_, p1)
	-- upvalues: Config (ref), GetServiceFunction (copy)
	return if p1 == "ContentProvider" then Config else GetServiceFunction(game, p1)
end)
ItFunction("SHOULD report each uri's fetch status once, and nothing after a cancel", function()
	-- upvalues: Config (ref), PreloadContentModule (copy), ExpectFunction (copy)
	local config = {
		["rbxthumb://type=Asset&id=1&w=420&h=420"] = Enum.AssetFetchStatus.Success,
		["rbxthumb://type=Asset&id=2&w=420&h=420"] = Enum.AssetFetchStatus.Failure,
		["rbxthumb://type=Asset&id=3&w=420&h=420"] = Enum.AssetFetchStatus.Loading
	}
	local t = {}
	local Images = {}
	local Tbl = {}
	
	local function settle()
		-- upvalues: Tbl (copy)
		for _, value in table.clone(Tbl) do
			task.spawn(value)
		end
		table.clear(Tbl)
	end
	
	Config = {
		GetAssetFetchStatus = function(_, _)
			return Enum.AssetFetchStatus.None
		end,
		PreloadAsync = function(_, List, Callback: (any, any) -> ())
			-- upvalues: Tbl (copy), Images (copy), config (copy)
			table.insert(Tbl, coroutine.running())
			coroutine.yield()
			
			for _, value in List do
				local Image = value.Image
				table.insert(Images, Image)
				Callback(Image, config[Image])
			end
		end,
		GetAssetFetchStatusChangedSignal = function(_, Key)
			-- upvalues: t (copy)
			local List = {}
			local config = {
				Connect = function(_, Value)
					-- upvalues: List (copy)
					table.insert(List, Value)
					
					return {
						Disconnect = function()
							-- upvalues: List (upval), Value (copy)
							table.remove(List, table.find(List, Value))
						end
					}
				end,
				fire = function(p1)
					-- upvalues: List (copy)
					for _, value in table.clone(List) do
						value(p1)
					end
				end,
				count = function(): number
					-- upvalues: List (copy)
					return #List
				end
			}
			t[Key] = config
			
			return config
		end
	}
	local List = {}
	
	local function record(p1)
		-- upvalues: List (copy)
		table.insert(List, p1)
	end
	
	PreloadContentModule("rbxthumb://type=Asset&id=1&w=420&h=420", record)
	PreloadContentModule("rbxthumb://type=Asset&id=2&w=420&h=420", record)
	PreloadContentModule("https://tr.rbxcdn.com/icon.png", record)
	PreloadContentModule("rbxthumb://type=Asset&id=1&w=420&h=420", record)()
	PreloadContentModule("https://tr.rbxcdn.com/icon.png", function() end)()
	PreloadContentModule("rbxthumb://type=Asset&id=3&w=420&h=420", record)
	ExpectFunction(List).toEqual({ false })
	settle()
	ExpectFunction(List).toEqual({ false, true, false })
	local RbxthumbTypeAssetId3W420H420 = t["rbxthumb://type=Asset&id=3&w=420&h=420"]
	RbxthumbTypeAssetId3W420H420.fire(Enum.AssetFetchStatus.Loading)
	RbxthumbTypeAssetId3W420H420.fire(Enum.AssetFetchStatus.Success)
	RbxthumbTypeAssetId3W420H420.fire(Enum.AssetFetchStatus.Success)
	ExpectFunction(List).toEqual({ false, true, false, true })
	ExpectFunction(RbxthumbTypeAssetId3W420H420.count()).toBe(0)
	ExpectFunction(#Images).toBe(4)
end)
ItFunction("SHOULD report an already-loaded asset before returning, without a preload", function()
	-- upvalues: Config (ref), PreloadContentModule (copy), ExpectFunction (copy)
	local Count = 0
	Config = {
		GetAssetFetchStatus = function(_, _)
			return Enum.AssetFetchStatus.Success
		end,
		PreloadAsync = function()
			-- upvalues: Count (ref)
			Count += 1
		end
	}
	local List = {}
	local TypeAssetId1W420H420: () -> () = PreloadContentModule("rbxthumb://type=Asset&id=1&w=420&h=420", function(p1)
		-- upvalues: List (copy)
		table.insert(List, p1)
	end)
	ExpectFunction(List).toEqual({ true })
	TypeAssetId1W420H420()
	ExpectFunction(Count).toBe(0)
end)
ItFunction("SHOULD hold at most one connection, and none for an asset that is fetched or settled by PreloadAsync", function()
	-- upvalues: Config (ref), PreloadContentModule (copy), ExpectFunction (copy)
	local Count = 0
	local Success = Enum.AssetFetchStatus.Success
	local config = {
		status = Enum.AssetFetchStatus.None,
		GetAssetFetchStatus = function(p1, _)
			return p1.status
		end,
		PreloadAsync = function(_, _, Callback: (any, any) -> ())
			-- upvalues: Success (ref)
			Callback("", Success)
		end,
		GetAssetFetchStatusChangedSignal = function(_, _)
			-- upvalues: Count (ref)
			return {
				Connect = function()
					-- upvalues: Count (upval)
					Count += 1
					
					return { Disconnect = function() end }
				end
			}
		end
	}
	Config = config
	config.status = Enum.AssetFetchStatus.Success
	PreloadContentModule("rbxthumb://type=Asset&id=1&w=420&h=420", function() end)
	ExpectFunction(Count).toBe(0)
	config.status = Enum.AssetFetchStatus.None
	PreloadContentModule("rbxthumb://type=Asset&id=1&w=420&h=420", function() end)
	ExpectFunction(Count).toBe(0)
	Success = Enum.AssetFetchStatus.Loading
	PreloadContentModule("rbxthumb://type=Asset&id=1&w=420&h=420", function() end)
	ExpectFunction(Count).toBeLessThanOrEqual(1)
	ExpectFunction(Count).toBe(1)
end)
ItFunction("SHOULD report an asset that settled between PreloadAsync's last callback and the status listener", function()
	-- upvalues: Config (ref), PreloadContentModule (copy), ExpectFunction (copy)
	Config = {
		status = Enum.AssetFetchStatus.None,
		GetAssetFetchStatus = function(p1, _)
			return p1.status
		end,
		PreloadAsync = function(p1, _, Callback: (any, any) -> ())
			Callback("", Enum.AssetFetchStatus.Loading)
			p1.status = Enum.AssetFetchStatus.Success
		end,
		GetAssetFetchStatusChangedSignal = function(_, _)
			return {
				Connect = function()
					return { Disconnect = function() end }
				end
			}
		end
	}
	local List = {}
	PreloadContentModule("rbxthumb://type=Asset&id=1&w=420&h=420", function(p1)
		-- upvalues: List (copy)
		table.insert(List, p1)
	end)
	ExpectFunction(List).toEqual({ true })
end)

local function loadingProvider(Loading)
	-- upvalues: Config (ref)
	local Tbl = {}
	local List = {}
	Config = {
		GetAssetFetchStatus = function()
			return Enum.AssetFetchStatus.None
		end,
		PreloadAsync = function(_, _, Callback: (any, any) -> ())
			-- upvalues: Tbl (copy), Loading (copy)
			table.insert(Tbl, coroutine.running())
			coroutine.yield()
			Callback("", Loading)
		end,
		GetAssetFetchStatusChangedSignal = function()
			-- upvalues: List (copy)
			return {
				Connect = function(_, Value)
					-- upvalues: List (upval)
					table.insert(List, Value)
					
					return {
						Disconnect = function()
							-- upvalues: List (upval), Value (copy)
							table.remove(List, table.find(List, Value))
						end
					}
				end
			}
		end
	}
	
	return {
		release = function()
			-- upvalues: Tbl (copy)
			for _, value in table.clone(Tbl) do
				task.spawn(value)
			end
			table.clear(Tbl)
		end,
		fire = function(p1)
			-- upvalues: List (copy)
			for _, value in table.clone(List) do
				value(p1)
			end
		end,
		connections = function(): number
			-- upvalues: List (copy)
			return #List
		end
	}
end

ItFunction("SHOULD report false and let go when a capped asset is still loading timeoutSec after PreloadAsync returned", function()
	-- upvalues: Callback (copy), loadingProvider (copy), PreloadContentModule (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	local IngProvider = loadingProvider(Enum.AssetFetchStatus.Loading)
	local List = {}
	PreloadContentModule("rbxthumb://type=Asset&id=1&w=420&h=420", function(p1)
		-- upvalues: List (copy)
		table.insert(List, p1)
	end, 5)
	CallbackResult.advance(30)
	IngProvider.release()
	ExpectFunction(List).toEqual({})
	ExpectFunction(IngProvider.connections()).toBe(1)
	CallbackResult.advance(4.5)
	ExpectFunction(List).toEqual({})
	CallbackResult.advance(0.5)
	ExpectFunction(List).toEqual({ false })
	ExpectFunction(IngProvider.connections()).toBe(0)
	IngProvider.fire(Enum.AssetFetchStatus.Success)
	ExpectFunction(List).toEqual({ false })
end)
ItFunction("SHOULD report the status that settles before the cap once, with no later cap report", function()
	-- upvalues: Callback (copy), loadingProvider (copy), PreloadContentModule (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	local IngProvider = loadingProvider(Enum.AssetFetchStatus.Loading)
	local List = {}
	PreloadContentModule("rbxthumb://type=Asset&id=1&w=420&h=420", function(p1)
		-- upvalues: List (copy)
		table.insert(List, p1)
	end, 5)
	IngProvider.release()
	CallbackResult.advance(2)
	IngProvider.fire(Enum.AssetFetchStatus.Success)
	CallbackResult.advance(10)
	ExpectFunction(List).toEqual({ true })
end)
ItFunction("SHOULD arm no timer without timeoutSec, and none after a cancel", function()
	-- upvalues: Callback (copy), loadingProvider (copy), PreloadContentModule (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	local IngProvider = loadingProvider(Enum.AssetFetchStatus.Loading)
	local List = {}
	
	local function record(p1)
		-- upvalues: List (copy)
		table.insert(List, p1)
	end
	
	PreloadContentModule("rbxthumb://type=Asset&id=1&w=420&h=420", record)
	local TypeAssetId2W420H420: () -> () = PreloadContentModule("rbxthumb://type=Asset&id=2&w=420&h=420", record, 5)
	IngProvider.release()
	TypeAssetId2W420H420()
	CallbackResult.advance(60)
	ExpectFunction(List).toEqual({})
end)