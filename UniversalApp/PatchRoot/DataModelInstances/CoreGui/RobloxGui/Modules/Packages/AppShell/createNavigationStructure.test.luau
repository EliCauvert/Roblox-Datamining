local Parent = script:FindFirstAncestor("AppShell").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AppLayoutsModule = require(script.Parent.AppLayouts)
local CreateAppShellModule = require(script.Parent.createAppShell)
local CreateNavigationStructureModule = require(script.Parent.createNavigationStructure)
local CreatePersistedValueModule = require(Parent.Data.createPersistedValue)
local SignalsModule = require(Parent.Signals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(JestGlobalsModule.afterEach)

local function _()
	return {
		transient = false,
		parameters = nil,
		hasParent = false,
		promotesTo = nil,
		presentation = nil
	}
end

local Index = {
	routes = {
		HomeContainer = {
			transient = false,
			parameters = nil,
			hasParent = false,
			promotesTo = nil,
			presentation = nil
		},
		Home = {
			transient = false,
			parameters = nil,
			hasParent = false,
			promotesTo = nil,
			presentation = nil
		},
		Moments = {
			transient = false,
			parameters = nil,
			hasParent = false,
			promotesTo = nil,
			presentation = nil
		},
		DebugSettings = {
			transient = false,
			parameters = nil,
			hasParent = false,
			promotesTo = nil,
			presentation = nil
		}
	},
	parentRoots = {},
	parents = {},
	subtabContainers = {}
}
local Defaults = {
	version = 1,
	initial = "HomeContainer",
	bar = {
		{
			id = "homeSubtabs",
			route = "HomeContainer",
			labelKey = "CommonUI.Features.Label.Home",
			icon = "House"
		},
		{
			id = "moments",
			route = "Moments",
			labelKey = "CommonUI.Features.Label.RM",
			icon = "Play"
		}
	},
	containers = {
		HomeContainer = {
			initial = "Home",
			subtabs = {
				{
					id = "home",
					route = "Home",
					labelKey = "CommonUI.Features.Label.ForYou"
				}
			}
		}
	},
	routes = {}
}

local function memoryCache(p1, p2, p3)
	local v1 = nil
	
	return {
		read = function()
			-- upvalues: p1 (copy), v1 (ref)
			if p1 then
				error("corrupt copy")
			end
			return v1
		end,
		write = function(p4)
			-- upvalues: p3 (copy), v1 (ref)
			if p3 then
				error("storage refused")
			end
			v1 = p4
		end,
		clear = function()
			-- upvalues: p2 (copy), v1 (ref)
			if p2 then
				error("storage refused")
			end
			v1 = nil
		end,
		dispose = function() end
	}
end

local function noReport(_) end

local Override = {
	version = 1,
	initial = "DebugSettings",
	bar = {
		{
			id = "homeSubtabs",
			route = "HomeContainer",
			labelKey = "CommonUI.Features.Label.Home",
			icon = "House"
		},
		{
			id = "debugSettings",
			route = "DebugSettings",
			labelKey = "LuaAppsNext.DebugSettings.Title",
			icon = "Gear"
		}
	}
}

local function storeWithIdentity(Cache, p1)
	-- upvalues: SignalsModule (copy), CreateNavigationStructureModule (copy), Defaults (copy), Index (copy), noReport (copy)
	local Signal, Signal2 = SignalsModule.createSignal(p1)
	local Signal1, Signal2_1 = SignalsModule.createSignal(if p1 then "signedIn" else "signedOut")
	local Identity = { userId = Signal, signInState = Signal1 }
	
	return CreateNavigationStructureModule({
		defaults = Defaults,
		index = Index,
		cache = Cache,
		identity = Identity,
		report = noReport
	}), function(p2)
		-- upvalues: Signal2 (copy), Signal2_1 (copy)
		Signal2(p2)
		Signal2_1("signedIn")
	end, function()
		-- upvalues: Signal2 (copy), Signal2_1 (copy)
		Signal2(nil)
		Signal2_1("signedOut")
	end, Identity
end

local Identity = {
	userId = function(_)
		return nil
	end,
	signInState = function(_): string
		return "signedOut"
	end,
	localUser = function(_)
		return nil
	end,
	completeSignIn = function(_): string
		return "refused"
	end,
	signOut = function() end,
	reportSignedOut = function() end,
	takeLaunchSwitch = function(): boolean
		return false
	end
}
DescribeFunction("createNavigationStructure", function()
	-- upvalues: ItFunction (copy), memoryCache (copy), CreateNavigationStructureModule (copy), Defaults (copy), Index (copy), Identity (copy), ExpectFunction (copy), noReport (copy), Override (copy), storeWithIdentity (copy), Callback (copy), CreateAppShellModule (copy), AppLayoutsModule (copy)
	ItFunction("holds an offered override until sign-in, caches it for launch, and refuses an invalid one", function()
		-- upvalues: memoryCache (upval), CreateNavigationStructureModule (upval), Defaults (upval), Index (upval), Identity (upval), ExpectFunction (upval), noReport (upval)
		local List = {}
		local MemoryCacheResult = memoryCache()
		local NavigationStructureModule = CreateNavigationStructureModule({
			defaults = Defaults,
			index = Index,
			cache = MemoryCacheResult,
			identity = Identity,
			report = function(p1)
				-- upvalues: List (copy)
				table.insert(List, p1)
			end
		})
		local Override = {
			version = 1,
			bar = {
				{
					id = "homeSubtabs",
					route = "HomeContainer",
					labelKey = "CommonUI.Features.Label.Home",
					icon = "House"
				},
				{
					id = "debugSettings",
					route = "DebugSettings",
					labelKey = "LuaAppsNext.DebugSettings.Title",
					icon = "Gear"
				}
			}
		}
		ExpectFunction(NavigationStructureModule.offer(Override)).toBe(true)
		ExpectFunction(NavigationStructureModule.structure(false).bar[2].route).toBe("Moments")
		ExpectFunction(MemoryCacheResult.read()).toEqual({ override = Override })
		ExpectFunction(NavigationStructureModule.applyAtSignIn()).toBe(true)
		ExpectFunction(NavigationStructureModule.structure(false).bar[2].route).toBe("DebugSettings")
		ExpectFunction(NavigationStructureModule.applyAtSignIn()).toBe(false)
		ExpectFunction(NavigationStructureModule.offer({
			version = 1,
			bar = {
				{
					id = "avatar",
					route = "Avatar",
					labelKey = "A",
					icon = "B"
				}
			}
		})).toBe(false)
		ExpectFunction(#List).toBe(1)
		ExpectFunction(MemoryCacheResult.read()).toEqual({ override = Override })
		ExpectFunction(CreateNavigationStructureModule({
			defaults = Defaults,
			index = Index,
			cache = MemoryCacheResult,
			identity = Identity,
			report = noReport
		}).structure(false).bar[2].route).toBe("DebugSettings")
	end)
	ItFunction("saves the owner only of the copy the cache still holds, whichever of two shells signs in first", function()
		-- upvalues: memoryCache (upval), Override (upval), storeWithIdentity (upval), CreateNavigationStructureModule (upval), Defaults (upval), Index (upval), noReport (upval), ExpectFunction (upval)
		local Override1 = {
			version = 1,
			bar = {
				{
					id = "homeSubtabs",
					route = "HomeContainer",
					labelKey = "CommonUI.Features.Label.Home",
					icon = "House"
				},
				{
					id = "moments",
					route = "Moments",
					labelKey = "CommonUI.Features.Label.RM",
					icon = "Play"
				}
			}
		}
		
		for _, value in { true, false } do
			local MemoryCacheResult = memoryCache()
			MemoryCacheResult.write({ override = Override })
			local StoreWithIdentityResult, StoreWithIdentityResult2, _, StoreWithIdentityResult4 = storeWithIdentity(MemoryCacheResult, nil)
			local NavigationStructureModule = CreateNavigationStructureModule({
				defaults = Defaults,
				index = Index,
				cache = MemoryCacheResult,
				identity = StoreWithIdentityResult4,
				report = noReport
			})
			ExpectFunction(NavigationStructureModule.offer(Override1)).toBe(true)
			StoreWithIdentityResult2(1)
			local NavigationStructureModule1 = if value then NavigationStructureModule else StoreWithIdentityResult;
			(if value then StoreWithIdentityResult else NavigationStructureModule).applyAtSignIn()
			
			if value then
				ExpectFunction(MemoryCacheResult.read()).toEqual({ override = Override1 })
			end
			NavigationStructureModule1.applyAtSignIn()
			ExpectFunction(MemoryCacheResult.read()).toEqual({ owner = 1, override = Override1 })
		end
	end)
	ItFunction("never saves itself as the owner of a copy another user already owns", function()
		-- upvalues: memoryCache (upval), Override (upval), storeWithIdentity (upval), ExpectFunction (upval)
		local MemoryCacheResult = memoryCache()
		MemoryCacheResult.write({ override = Override })
		local StoreWithIdentityResult, StoreWithIdentityResult2 = storeWithIdentity(MemoryCacheResult, nil)
		MemoryCacheResult.write({ owner = 2, override = Override })
		StoreWithIdentityResult2(1)
		StoreWithIdentityResult.applyAtSignIn()
		ExpectFunction(MemoryCacheResult.read()).toEqual({ owner = 2, override = Override })
	end)
	
	local function storageCache()
		local config = { writes = false, clearError = nil }
		local v1 = nil
		
		return {
			read = function()
				-- upvalues: v1 (ref)
				return v1
			end,
			write = function(p1)
				-- upvalues: config (copy), v1 (ref)
				if not config.writes then
					v1 = p1
				end
			end,
			clear = function()
				-- upvalues: config (copy), v1 (ref)
				if config.clearError then
					error(config.clearError, 0)
				end
				v1 = nil
			end,
			dispose = function() end
		}, config
	end
	
	local function reportsOf(Cache, p1)
		-- upvalues: CreateNavigationStructureModule (upval), Defaults (upval), Index (upval)
		local List = {}
		CreateNavigationStructureModule({
			defaults = Defaults,
			index = Index,
			cache = Cache,
			identity = {
				userId = function()
					-- upvalues: p1 (copy)
					return p1
				end,
				signInState = function(): string
					return "signedIn"
				end
			},
			report = function(p2)
				-- upvalues: List (copy)
				table.insert(List, p2)
			end
		})
		
		return List
	end
	
	ItFunction("names why the clear failed in its one report when the owner and the clear are both refused", function()
		-- upvalues: storageCache (copy), Override (upval), reportsOf (copy), ExpectFunction (upval)
		local StorageCacheResult, StorageCacheResult2 = storageCache()
		StorageCacheResult.write({ override = Override })
		StorageCacheResult2.writes = true
		StorageCacheResult2.clearError = "disk locked"
		local ReportsOfResult = reportsOf(StorageCacheResult, 1)
		ExpectFunction(#ReportsOfResult).toBe(1)
		ExpectFunction(ReportsOfResult[1]).toContain("disk locked")
		ExpectFunction(ReportsOfResult[1]).toContain("possibly another user")
	end)
	
	local function countingCache()
		-- upvalues: Override (upval)
		local config = {
			refuseSave = false,
			failReadBack = false,
			refuseOwnClear = false,
			dropsQuietly = false
		}
		local config1 = { explicitClears = 0, faults = { writes = 0, reads = 0 } }
		local config2 = { override = Override }
		local Flag = false
		
		return {
			read = function()
				-- upvalues: Flag (ref), config2 (ref), config (copy), config1 (copy)
				if not Flag then
					return config2
				end
				Flag = false
				
				if config.failReadBack then
					local Faults = config1.faults
					Faults.reads += 1
					
					if config.refuseOwnClear then
						local Faults1 = config1.faults
						Faults1.writes += 1
					else
						config2 = nil
					end
					return nil
				else
					if config.dropsQuietly then
						config2 = nil
					end
					return config2
				end
			end,
			write = function(p1)
				-- upvalues: Flag (ref), config (copy), config1 (copy), config2 (ref)
				Flag = true
				
				if config.refuseSave then
					local Faults = config1.faults
					Faults.writes += 1
					
					return
				else
					config2 = p1
				end
			end,
			clear = function()
				-- upvalues: config1 (copy), config2 (ref)
				config1.explicitClears += 1
				config2 = nil
			end,
			dispose = function() end
		}, config, config1
	end
	
	local function reportsCounted(Cache, p1)
		-- upvalues: CreateNavigationStructureModule (upval), Defaults (upval), Index (upval)
		local List = {}
		CreateNavigationStructureModule({
			defaults = Defaults,
			index = Index,
			cache = Cache,
			cacheFaults = function()
				-- upvalues: p1 (copy)
				return p1.faults
			end,
			identity = {
				userId = function(): number
					return 1
				end,
				signInState = function(): string
					return "signedIn"
				end
			},
			report = function(p2)
				-- upvalues: List (copy)
				table.insert(List, p2)
			end
		})
		
		return List
	end
	
	ItFunction("reports a refused owner save as cleared, with no second clear, when the cache cleared itself after the failed read", function()
		-- upvalues: countingCache (copy), reportsCounted (copy), ExpectFunction (upval)
		local CountingCacheResult, CountingCacheResult2, CountingCacheResult3 = countingCache()
		CountingCacheResult2.refuseSave = true
		CountingCacheResult2.failReadBack = true
		local ReportsCountedResult = reportsCounted(CountingCacheResult, CountingCacheResult3)
		ExpectFunction(CountingCacheResult3.explicitClears).toBe(0)
		ExpectFunction(#ReportsCountedResult).toBe(1)
		ExpectFunction(ReportsCountedResult[1]).toContain("no longer cached")
		ExpectFunction(ReportsCountedResult[1]).toContain("saved or read back")
		ExpectFunction(ReportsCountedResult[1]).never.toContain("possibly another user")
	end)
	ItFunction("does not say the owner save failed when only the read-back failed", function()
		-- upvalues: countingCache (copy), reportsCounted (copy), ExpectFunction (upval)
		local CountingCacheResult, CountingCacheResult2, CountingCacheResult3 = countingCache()
		CountingCacheResult2.failReadBack = true
		local ReportsCountedResult = reportsCounted(CountingCacheResult, CountingCacheResult3)
		ExpectFunction(#ReportsCountedResult).toBe(1)
		ExpectFunction(ReportsCountedResult[1]).toContain("could not be read back")
		ExpectFunction(ReportsCountedResult[1]).never.toContain("saved or")
	end)
	ItFunction("reports that the owned copy may stay when the cache's clear after the failed read-back was refused", function()
		-- upvalues: countingCache (copy), reportsCounted (copy), ExpectFunction (upval)
		local CountingCacheResult, CountingCacheResult2, CountingCacheResult3 = countingCache()
		CountingCacheResult2.failReadBack = true
		CountingCacheResult2.refuseOwnClear = true
		local ReportsCountedResult = reportsCounted(CountingCacheResult, CountingCacheResult3)
		ExpectFunction(#ReportsCountedResult).toBe(1)
		ExpectFunction(ReportsCountedResult[1]).toContain("the owned copy may stay")
	end)
	ItFunction("clears itself and reports the unknown when the read-back is nil with no read failure counted", function()
		-- upvalues: countingCache (copy), reportsCounted (copy), ExpectFunction (upval)
		local CountingCacheResult, CountingCacheResult2, CountingCacheResult3 = countingCache()
		CountingCacheResult2.dropsQuietly = true
		local ReportsCountedResult = reportsCounted(CountingCacheResult, CountingCacheResult3)
		ExpectFunction(CountingCacheResult3.explicitClears).toBe(1)
		ExpectFunction(#ReportsCountedResult).toBe(1)
		ExpectFunction(ReportsCountedResult[1]).toContain("cannot be checked")
	end)
	ItFunction("saves the owner with a pending override applied at sign-in", function()
		-- upvalues: memoryCache (upval), storeWithIdentity (upval), ExpectFunction (upval), Override (upval)
		local MemoryCacheResult = memoryCache()
		local StoreWithIdentityResult, StoreWithIdentityResult2 = storeWithIdentity(MemoryCacheResult, nil)
		ExpectFunction(StoreWithIdentityResult.offer(Override)).toBe(true)
		ExpectFunction(MemoryCacheResult.read()).toEqual({ override = Override })
		StoreWithIdentityResult2(1)
		ExpectFunction(StoreWithIdentityResult.applyAtSignIn()).toBe(true)
		ExpectFunction(MemoryCacheResult.read()).toEqual({ owner = 1, override = Override })
	end)
	ItFunction("clears another user's cached copy when it gives way to the defaults at sign-in", function()
		-- upvalues: memoryCache (upval), Override (upval), storeWithIdentity (upval), ExpectFunction (upval), Defaults (upval)
		local MemoryCacheResult = memoryCache()
		MemoryCacheResult.write({ owner = 1, override = Override })
		local StoreWithIdentityResult, StoreWithIdentityResult2 = storeWithIdentity(MemoryCacheResult, nil)
		ExpectFunction(StoreWithIdentityResult.structure(false).initial).toBe("DebugSettings")
		StoreWithIdentityResult2(2)
		ExpectFunction(StoreWithIdentityResult.applyAtSignIn()).toBe(true)
		ExpectFunction(StoreWithIdentityResult.structure(false)).toBe(Defaults)
		ExpectFunction(MemoryCacheResult.read()).toBeNil()
	end)
	ItFunction("drops and clears a cached copy whose owner is not a user id, logging it", function()
		-- upvalues: memoryCache (upval), Override (upval), CreateNavigationStructureModule (upval), Defaults (upval), Index (upval), Identity (upval), ExpectFunction (upval)
		local List = {}
		local MemoryCacheResult = memoryCache()
		MemoryCacheResult.write({ owner = "1", override = Override })
		ExpectFunction(CreateNavigationStructureModule({
			defaults = Defaults,
			index = Index,
			cache = MemoryCacheResult,
			identity = Identity,
			report = function(p1)
				-- upvalues: List (copy)
				table.insert(List, p1)
			end
		}).structure(false)).toBe(Defaults)
		ExpectFunction(#List).toBe(1)
		ExpectFunction(MemoryCacheResult.read()).toBeNil()
	end)
	ItFunction("drops and clears a cached copy saved for another user or in the older unowned format, logging it", function()
		-- upvalues: Override (upval), memoryCache (upval), CreateNavigationStructureModule (upval), Defaults (upval), Index (upval), ExpectFunction (upval)
		for _, value in { { owner = 1, override = Override }, Override } do
			local List = {}
			local MemoryCacheResult = memoryCache()
			MemoryCacheResult.write(value)
			ExpectFunction(CreateNavigationStructureModule({
				defaults = Defaults,
				index = Index,
				cache = MemoryCacheResult,
				identity = {
					userId = function(): number
						return 2
					end,
					signInState = function(): string
						return "signedIn"
					end
				},
				report = function(p1)
					-- upvalues: List (copy)
					table.insert(List, p1)
				end
			}).structure(false)).toBe(Defaults)
			ExpectFunction(#List).toBe(1)
			ExpectFunction(MemoryCacheResult.read()).toBeNil()
		end
	end)
	ItFunction("starts on the defaults when the cached copy cannot be read, logging it", function()
		-- upvalues: CreateNavigationStructureModule (upval), Defaults (upval), Index (upval), memoryCache (upval), Identity (upval), ExpectFunction (upval)
		local List = {}
		ExpectFunction(CreateNavigationStructureModule({
			defaults = Defaults,
			index = Index,
			cache = memoryCache(true),
			identity = Identity,
			report = function(p1)
				-- upvalues: List (copy)
				table.insert(List, p1)
			end
		}).structure(false)).toBe(Defaults)
		ExpectFunction(#List).toBe(1)
	end)
	ItFunction("applies the pending override at the startup flow's signed-in reset, not before", function()
		-- upvalues: Callback (upval), CreateAppShellModule (upval), AppLayoutsModule (upval), Defaults (upval), ExpectFunction (upval)
		local CallbackResult, CallbackResult2 = Callback(nil)
		CallbackResult.set.signInState("signedOut")
		local AppShellModule = CreateAppShellModule({
			registry = AppLayoutsModule.root({
				pages = {
					AppLayoutsModule.page("HomeContainer"), AppLayoutsModule.page("Home"),
					AppLayoutsModule.page("Moments"), AppLayoutsModule.page("Landing"),
					AppLayoutsModule.page("Startup"), AppLayoutsModule.page("DebugSettings")
				}
			}),
			navigationStructure = {
				version = 1,
				initial = "HomeContainer",
				bar = Defaults.bar,
				containers = Defaults.containers,
				routes = {
					Landing = { contextual = true },
					Startup = { contextual = true }
				}
			},
			display = CallbackResult2,
			startup = { startupRoute = "Startup", landingRoute = "Landing" }
		})
		ExpectFunction(AppShellModule.navigationStructure.offer({
			version = 1,
			initial = "DebugSettings",
			bar = {
				{
					id = "homeSubtabs",
					route = "HomeContainer",
					labelKey = "CommonUI.Features.Label.Home",
					icon = "House"
				},
				{
					id = "debugSettings",
					route = "DebugSettings",
					labelKey = "LuaAppsNext.DebugSettings.Title",
					icon = "Gear"
				}
			}
		})).toBe(true)
		ExpectFunction(AppShellModule.navigationStructure.structure(false).initial).toBe("HomeContainer")
		ExpectFunction(AppShellModule.active(false).activePage.name).toBe("Landing")
		CallbackResult.set.signInState("signedIn")
		ExpectFunction(AppShellModule.active(false).activePage.name).toBe("DebugSettings")
		ExpectFunction(AppShellModule.active(false).screen).never.toBeNil()
		AppShellModule.destroy()
	end)
	ItFunction("drops a pending override when its user signs out, so the next user starts on the defaults", function()
		-- upvalues: Callback (upval), CreateAppShellModule (upval), AppLayoutsModule (upval), Defaults (upval), ExpectFunction (upval)
		local CallbackResult, CallbackResult2 = Callback(nil)
		CallbackResult.set.identity(1, "signedIn")
		local AppShellModule = CreateAppShellModule({
			registry = AppLayoutsModule.root({
				pages = {
					AppLayoutsModule.page("HomeContainer"), AppLayoutsModule.page("Home"),
					AppLayoutsModule.page("Moments"), AppLayoutsModule.page("Landing"),
					AppLayoutsModule.page("Startup"), AppLayoutsModule.page("DebugSettings")
				}
			}),
			navigationStructure = {
				version = 1,
				initial = "HomeContainer",
				bar = Defaults.bar,
				containers = Defaults.containers,
				routes = {
					Landing = { contextual = true },
					Startup = { contextual = true }
				}
			},
			display = CallbackResult2,
			startup = { startupRoute = "Startup", landingRoute = "Landing" }
		})
		ExpectFunction(AppShellModule.navigationStructure.offer({
			version = 1,
			initial = "DebugSettings",
			bar = {
				{
					id = "homeSubtabs",
					route = "HomeContainer",
					labelKey = "CommonUI.Features.Label.Home",
					icon = "House"
				},
				{
					id = "debugSettings",
					route = "DebugSettings",
					labelKey = "LuaAppsNext.DebugSettings.Title",
					icon = "Gear"
				}
			}
		})).toBe(true)
		CallbackResult.set.identity(nil, "signedOut")
		CallbackResult.set.identity(2, "signedIn")
		ExpectFunction(AppShellModule.navigationStructure.structure(false).initial).toBe("HomeContainer")
		ExpectFunction(AppShellModule.active(false).activePage.name).toBe("Home")
		AppShellModule.destroy()
	end)
	ItFunction("returns the structure to the defaults for the next user once the user who applied an override leaves", function()
		-- upvalues: Callback (upval), CreateAppShellModule (upval), AppLayoutsModule (upval), Defaults (upval), ExpectFunction (upval)
		local CallbackResult, CallbackResult2 = Callback(nil)
		CallbackResult.set.signInState("signedOut")
		local AppShellModule = CreateAppShellModule({
			registry = AppLayoutsModule.root({
				pages = {
					AppLayoutsModule.page("HomeContainer"), AppLayoutsModule.page("Home"),
					AppLayoutsModule.page("Moments"), AppLayoutsModule.page("Landing"),
					AppLayoutsModule.page("Startup"), AppLayoutsModule.page("DebugSettings")
				}
			}),
			navigationStructure = {
				version = 1,
				initial = "HomeContainer",
				bar = Defaults.bar,
				containers = Defaults.containers,
				routes = {
					Landing = { contextual = true },
					Startup = { contextual = true }
				}
			},
			display = CallbackResult2,
			startup = { startupRoute = "Startup", landingRoute = "Landing" }
		})
		ExpectFunction(AppShellModule.navigationStructure.offer({
			version = 1,
			initial = "DebugSettings",
			bar = {
				{
					id = "homeSubtabs",
					route = "HomeContainer",
					labelKey = "CommonUI.Features.Label.Home",
					icon = "House"
				},
				{
					id = "debugSettings",
					route = "DebugSettings",
					labelKey = "LuaAppsNext.DebugSettings.Title",
					icon = "Gear"
				}
			}
		})).toBe(true)
		CallbackResult.set.identity(1, "signedIn")
		ExpectFunction(AppShellModule.active(false).activePage.name).toBe("DebugSettings")
		CallbackResult.set.identity(nil, "signedOut")
		CallbackResult.set.identity(2, "signedIn")
		ExpectFunction(AppShellModule.navigationStructure.structure(false).initial).toBe("HomeContainer")
		ExpectFunction(AppShellModule.active(false).activePage.name).toBe("Home")
		AppShellModule.destroy()
	end)
	ItFunction("treats a change of signed-in user as a sign-in: the next user gets the defaults and the sign-in reset", function()
		-- upvalues: Callback (upval), CreateAppShellModule (upval), AppLayoutsModule (upval), Defaults (upval), ExpectFunction (upval)
		local CallbackResult, CallbackResult2 = Callback(nil)
		CallbackResult.set.signInState("signedOut")
		local AppShellModule = CreateAppShellModule({
			registry = AppLayoutsModule.root({
				pages = {
					AppLayoutsModule.page("HomeContainer"), AppLayoutsModule.page("Home"),
					AppLayoutsModule.page("Moments"), AppLayoutsModule.page("Landing"),
					AppLayoutsModule.page("Startup"), AppLayoutsModule.page("DebugSettings")
				}
			}),
			navigationStructure = {
				version = 1,
				initial = "HomeContainer",
				bar = Defaults.bar,
				containers = Defaults.containers,
				routes = {
					Landing = { contextual = true },
					Startup = { contextual = true }
				}
			},
			display = CallbackResult2,
			startup = { startupRoute = "Startup", landingRoute = "Landing" }
		})
		local config = {
			version = 1,
			initial = "DebugSettings",
			bar = {
				{
					id = "homeSubtabs",
					route = "HomeContainer",
					labelKey = "CommonUI.Features.Label.Home",
					icon = "House"
				},
				{
					id = "debugSettings",
					route = "DebugSettings",
					labelKey = "LuaAppsNext.DebugSettings.Title",
					icon = "Gear"
				}
			}
		}
		ExpectFunction(AppShellModule.navigationStructure.offer(config)).toBe(true)
		CallbackResult.set.identity(1, "signedIn")
		ExpectFunction(AppShellModule.active(false).activePage.name).toBe("DebugSettings")
		AppShellModule.navigationStructure.offer(config)
		CallbackResult.set.identity(2, "signedIn")
		ExpectFunction(AppShellModule.navigationStructure.structure(false).initial).toBe("HomeContainer")
		ExpectFunction(AppShellModule.active(false).activePage.name).toBe("Home")
		ExpectFunction(AppShellModule.state.lastCause(false)).toBe("reset")
		AppShellModule.destroy()
	end)
	ItFunction("never gives the next signed-in user an override offered in the previous user's session", function()
		-- upvalues: storeWithIdentity (upval), memoryCache (upval), ExpectFunction (upval), Override (upval), Defaults (upval)
		local StoreWithIdentityResult, StoreWithIdentityResult2 = storeWithIdentity(memoryCache(), 1)
		ExpectFunction(StoreWithIdentityResult.offer(Override)).toBe(true)
		StoreWithIdentityResult2(2)
		ExpectFunction(StoreWithIdentityResult.applyAtSignIn()).toBe(false)
		ExpectFunction(StoreWithIdentityResult.structure(false)).toBe(Defaults)
	end)
	ItFunction("returns a launch-cached override to the defaults when another user signs in", function()
		-- upvalues: memoryCache (upval), Override (upval), storeWithIdentity (upval), ExpectFunction (upval), Defaults (upval)
		local MemoryCacheResult = memoryCache()
		MemoryCacheResult.write({ owner = 1, override = Override })
		local StoreWithIdentityResult, StoreWithIdentityResult2 = storeWithIdentity(MemoryCacheResult, 1)
		ExpectFunction(StoreWithIdentityResult.structure(false).initial).toBe("DebugSettings")
		StoreWithIdentityResult2(2)
		ExpectFunction(StoreWithIdentityResult.applyAtSignIn()).toBe(true)
		ExpectFunction(StoreWithIdentityResult.structure(false)).toBe(Defaults)
	end)
	ItFunction("drops a signed-in user's pending and applied override when they sign out, even if they sign back in", function()
		-- upvalues: storeWithIdentity (upval), memoryCache (upval), ExpectFunction (upval), Override (upval), Defaults (upval)
		local StoreWithIdentityResult, StoreWithIdentityResult2, StoreWithIdentityResult3 = storeWithIdentity(memoryCache(), nil)
		ExpectFunction(StoreWithIdentityResult.offer(Override)).toBe(true)
		StoreWithIdentityResult2(1)
		ExpectFunction(StoreWithIdentityResult.applyAtSignIn()).toBe(true)
		ExpectFunction(StoreWithIdentityResult.offer(Override)).toBe(true)
		StoreWithIdentityResult3()
		StoreWithIdentityResult.atUserLeft()
		StoreWithIdentityResult2(1)
		StoreWithIdentityResult.applyAtSignIn()
		ExpectFunction(StoreWithIdentityResult.structure(false)).toBe(Defaults)
	end)
	ItFunction("lands the next user on the defaults when a shell built signed in sees another user, in any effect order", function()
		-- upvalues: Callback (upval), CreateAppShellModule (upval), AppLayoutsModule (upval), Defaults (upval), ExpectFunction (upval), Override (upval)
		for _ = 1, 20 do
			local CallbackResult, CallbackResult2 = Callback(nil)
			CallbackResult.set.identity(1, "signedIn")
			CallbackResult.storageValues.NavigationStructureOverride = nil
			
			local function build()
				-- upvalues: CreateAppShellModule (upval), AppLayoutsModule (upval), Defaults (upval), CallbackResult2 (copy)
				return CreateAppShellModule({
					registry = AppLayoutsModule.root({
						pages = {
							AppLayoutsModule.page("HomeContainer"), AppLayoutsModule.page("Home"),
							AppLayoutsModule.page("Moments"), AppLayoutsModule.page("Landing"),
							AppLayoutsModule.page("Startup"), AppLayoutsModule.page("DebugSettings")
						}
					}),
					navigationStructure = {
						version = 1,
						initial = "HomeContainer",
						bar = Defaults.bar,
						containers = Defaults.containers,
						routes = {
							Landing = { contextual = true },
							Startup = { contextual = true }
						}
					},
					display = CallbackResult2,
					startup = { startupRoute = "Startup", landingRoute = "Landing" }
				})
			end
			
			local BuildResult = build()
			ExpectFunction(BuildResult.navigationStructure.offer(Override)).toBe(true)
			BuildResult.destroy()
			local BuildResult1 = build()
			ExpectFunction(BuildResult1.navigationStructure.structure(false).initial).toBe("DebugSettings")
			CallbackResult.set.identity(2, "signedIn")
			ExpectFunction(BuildResult1.navigationStructure.structure(false).initial).toBe("HomeContainer")
			ExpectFunction(BuildResult1.active(false).activePage.name).toBe("Home")
			BuildResult1.destroy()
		end
	end)
	ItFunction("keeps an accepted override when the storage refuses to cache it, and reports the refusal", function()
		-- upvalues: CreateNavigationStructureModule (upval), Defaults (upval), Index (upval), memoryCache (upval), Identity (upval), ExpectFunction (upval)
		local List = {}
		local NavigationStructureModule = CreateNavigationStructureModule({
			defaults = Defaults,
			index = Index,
			cache = memoryCache(false, false, true),
			identity = Identity,
			report = function(p1)
				-- upvalues: List (copy)
				table.insert(List, p1)
			end
		})
		ExpectFunction(NavigationStructureModule.offer({
			version = 1,
			bar = {
				{
					id = "homeSubtabs",
					route = "HomeContainer",
					labelKey = "CommonUI.Features.Label.Home",
					icon = "House"
				},
				{
					id = "debugSettings",
					route = "DebugSettings",
					labelKey = "LuaAppsNext.DebugSettings.Title",
					icon = "Gear"
				}
			}
		})).toBe(true)
		ExpectFunction(#List).toBe(1)
		ExpectFunction(NavigationStructureModule.applyAtSignIn()).toBe(true)
		ExpectFunction(NavigationStructureModule.structure(false).bar[2].route).toBe("DebugSettings")
	end)
	ItFunction("never throws when clearing an unusable cached copy fails, and reports it", function()
		-- upvalues: memoryCache (upval), CreateNavigationStructureModule (upval), Defaults (upval), Index (upval), Identity (upval), ExpectFunction (upval)
		local List = {}
		local MemoryCacheResult = memoryCache(false, true)
		MemoryCacheResult.write({ override = { version = 1, bar = "not a list" } })
		ExpectFunction(CreateNavigationStructureModule({
			defaults = Defaults,
			index = Index,
			cache = MemoryCacheResult,
			identity = Identity,
			report = function(p1)
				-- upvalues: List (copy)
				table.insert(List, p1)
			end
		}).structure(false)).toBe(Defaults)
		ExpectFunction(#List).toBe(2)
	end)
end)
DescribeFunction("override ownership in the shell", function()
	-- upvalues: CreateAppShellModule (copy), AppLayoutsModule (copy), Defaults (copy), ExpectFunction (copy), Override (copy), ItFunction (copy), Callback (copy), SignalsModule (copy), CreatePersistedValueModule (copy)
	local function build(Display, Ready)
		-- upvalues: CreateAppShellModule (upval), AppLayoutsModule (upval), Defaults (upval)
		return CreateAppShellModule({
			registry = AppLayoutsModule.root({
				pages = {
					AppLayoutsModule.page("HomeContainer"), AppLayoutsModule.page("Home"),
					AppLayoutsModule.page("Moments"), AppLayoutsModule.page("Landing"),
					AppLayoutsModule.page("Startup"), AppLayoutsModule.page("DebugSettings")
				}
			}),
			navigationStructure = {
				version = 1,
				initial = "HomeContainer",
				bar = Defaults.bar,
				containers = Defaults.containers,
				routes = {
					Landing = { contextual = true },
					Startup = { contextual = true }
				}
			},
			display = Display,
			startup = {
				startupRoute = "Startup",
				landingRoute = "Landing",
				ready = Ready
			}
		})
	end
	
	local function cachedBy(p1, Display, p2)
		-- upvalues: build (copy), ExpectFunction (upval), Override (upval)
		p1.set.identity(p2, "signedIn")
		local BuildResult = build(Display)
		ExpectFunction(BuildResult.navigationStructure.offer(Override)).toBe(true)
		BuildResult.destroy()
	end
	
	local function expectDefaults(p1)
		-- upvalues: ExpectFunction (upval)
		ExpectFunction(p1.navigationStructure.structure(false).initial).toBe("HomeContainer")
		ExpectFunction(p1.active(false).activePage.name).toBe("Home")
	end
	
	ItFunction("gives the defaults to a user who signed out and back in while the startup flow was not ready", function()
		-- upvalues: Callback (upval), cachedBy (copy), SignalsModule (upval), build (copy), ExpectFunction (upval), expectDefaults (copy)
		for _, value in { "signedOut", "unknown" } do
			for _ = 1, 20 do
				local CallbackResult, CallbackResult2 = Callback(nil)
				cachedBy(CallbackResult, CallbackResult2, 1)
				local Signal, Signal2 = SignalsModule.createSignal(false)
				local BuildResult = build(CallbackResult2, Signal)
				ExpectFunction(BuildResult.navigationStructure.structure(false).initial).toBe("DebugSettings")
				CallbackResult.set.identity(nil, value)
				CallbackResult.set.identity(1, "signedIn")
				Signal2(true)
				expectDefaults(BuildResult)
				BuildResult.destroy()
			end
		end
	end)
	ItFunction("gives the defaults to a user who signs out and back in", function()
		-- upvalues: Callback (upval), cachedBy (copy), build (copy), ExpectFunction (upval), expectDefaults (copy)
		for _ = 1, 20 do
			local CallbackResult, CallbackResult2 = Callback(nil)
			cachedBy(CallbackResult, CallbackResult2, 1)
			local BuildResult = build(CallbackResult2)
			ExpectFunction(BuildResult.navigationStructure.structure(false).initial).toBe("DebugSettings")
			CallbackResult.set.identity(nil, "signedOut")
			CallbackResult.set.identity(1, "signedIn")
			expectDefaults(BuildResult)
			BuildResult.destroy()
		end
	end)
	ItFunction("records the first user who takes over an unowned cached override, so a later user starts on the defaults", function()
		-- upvalues: Callback (upval), build (copy), ExpectFunction (upval), Override (upval), expectDefaults (copy)
		for _, value in { true, false } do
			for _ = 1, 20 do
				local CallbackResult, CallbackResult2 = Callback(nil)
				CallbackResult.set.identity(nil, "signedOut")
				local BuildResult = build(CallbackResult2)
				ExpectFunction(BuildResult.navigationStructure.offer(Override)).toBe(true)
				BuildResult.destroy()
				
				if value then
					CallbackResult.set.identity(1, "signedIn")
				end
				local BuildResult1 = build(CallbackResult2)
				
				if not value then
					CallbackResult.set.identity(1, "signedIn")
				end
				ExpectFunction(BuildResult1.navigationStructure.structure(false).initial).toBe("DebugSettings")
				BuildResult1.destroy()
				CallbackResult.set.identity(nil, "signedOut")
				local BuildResult2 = build(CallbackResult2)
				CallbackResult.set.identity(2, "signedIn")
				expectDefaults(BuildResult2)
				BuildResult2.destroy()
			end
		end
	end)
	
	local function _(p1, p2)
		p1.set.storageRefusal("quota full", not p2)
		
		return function()
			-- upvalues: p1 (copy)
			p1.set.storageRefusal(nil)
		end
	end
	
	local _ = function(p1, Display)
		-- upvalues: build (copy), expectDefaults (copy)
		p1.set.identity(nil, "signedOut")
		local BuildResult = build(Display)
		p1.set.identity(2, "signedIn")
		expectDefaults(BuildResult)
		BuildResult.destroy()
	end
	
	ItFunction("clears an unowned copy whose owner the storage refuses to save, so the next user starts on the defaults", function()
		-- upvalues: Callback (upval), build (copy), ExpectFunction (upval), Override (upval), expectDefaults (copy)
		local CallbackResult, CallbackResult2 = Callback(nil)
		CallbackResult.set.identity(nil, "signedOut")
		local BuildResult = build(CallbackResult2)
		ExpectFunction(BuildResult.navigationStructure.offer(Override)).toBe(true)
		BuildResult.destroy()
		CallbackResult.set.identity(1, "signedIn")
		CallbackResult.set.storageRefusal("quota full", true)
		
		local function v135()
			-- upvalues: CallbackResult (copy)
			CallbackResult.set.storageRefusal(nil)
		end
		
		local BuildResult1 = build(CallbackResult2)
		ExpectFunction(BuildResult1.navigationStructure.structure(false).initial).toBe("DebugSettings")
		BuildResult1.destroy()
		v135()
		ExpectFunction(CallbackResult.storageValues.NavigationStructureOverride).toBeNil()
		ExpectFunction(#CallbackResult.takeReportedErrors()).toBe(2)
		CallbackResult.set.identity(nil, "signedOut")
		local BuildResult2 = build(CallbackResult2)
		CallbackResult.set.identity(2, "signedIn")
		expectDefaults(BuildResult2)
		BuildResult2.destroy()
		local CallbackResult1, CallbackResult2_1 = Callback(nil)
		CallbackResult1.set.identity(nil, "signedOut")
		local BuildResult3 = build(CallbackResult2_1)
		ExpectFunction(BuildResult3.navigationStructure.offer(Override)).toBe(true)
		CallbackResult1.set.storageRefusal("quota full", true)
		
		local function v141()
			-- upvalues: CallbackResult1 (copy)
			CallbackResult1.set.storageRefusal(nil)
		end
		
		CallbackResult1.set.identity(1, "signedIn")
		ExpectFunction(BuildResult3.navigationStructure.structure(false).initial).toBe("DebugSettings")
		BuildResult3.destroy()
		v141()
		ExpectFunction(CallbackResult1.storageValues.NavigationStructureOverride).toBeNil()
		ExpectFunction(#CallbackResult1.takeReportedErrors()).toBe(2)
		CallbackResult1.set.identity(nil, "signedOut")
		local BuildResult4 = build(CallbackResult2_1)
		CallbackResult1.set.identity(2, "signedIn")
		expectDefaults(BuildResult4)
		BuildResult4.destroy()
	end)
	ItFunction("never stores a signed-in user's override without its owner, even when later saves are refused", function()
		-- upvalues: Callback (upval), build (copy), ExpectFunction (upval), Override (upval), CreatePersistedValueModule (upval)
		local CallbackResult, CallbackResult2 = Callback(nil)
		CallbackResult.set.identity(1, "signedIn")
		local BuildResult = build(CallbackResult2)
		ExpectFunction(BuildResult.navigationStructure.offer(Override)).toBe(true)
		CallbackResult.set.storageRefusal("quota full", true)
		local PersistedValueModule = CreatePersistedValueModule(CallbackResult, {
			key = "NavigationStructureOverride",
			backend = "appStorage",
			version = 1,
			scope = "device",
			identity = "keep"
		})
		ExpectFunction(PersistedValueModule.read()).toEqual({ owner = 1, override = Override })
		CallbackResult.set.identity(nil, "signedOut")
		CallbackResult.set.identity(1, "signedIn")
		local ReadResult = PersistedValueModule.read()
		ExpectFunction(ReadResult == nil or ReadResult.owner == 1).toBe(true)
		BuildResult.destroy()
		PersistedValueModule.dispose()
		CallbackResult.set.storageRefusal(nil)
		CallbackResult.takeReportedErrors()
	end)
	ItFunction("reports once, naming the leftover copy, when the storage refuses the owner and the clear", function()
		-- upvalues: Callback (upval), build (copy), ExpectFunction (upval), Override (upval)
		local CallbackResult, CallbackResult2 = Callback(nil)
		CallbackResult.set.identity(nil, "signedOut")
		local BuildResult = build(CallbackResult2)
		ExpectFunction(BuildResult.navigationStructure.offer(Override)).toBe(true)
		BuildResult.destroy()
		CallbackResult.set.identity(1, "signedIn")
		CallbackResult.set.storageRefusal("quota full", false)
		
		local function v151()
			-- upvalues: CallbackResult (copy)
			CallbackResult.set.storageRefusal(nil)
		end
		
		build(CallbackResult2).destroy()
		v151()
		local Total = 0
		local TakeReportedErrorsResult = CallbackResult.takeReportedErrors()
		
		for _, value in TakeReportedErrorsResult do
			Total += if string.find(value, "possibly another user", 1, true) then 1 else 0
		end
		ExpectFunction(#TakeReportedErrorsResult).toBe(3)
		ExpectFunction(Total).toBe(1)
	end)
	ItFunction("reports the possible leftover when the storage refuses the owner and the read-back, then the clear", function()
		-- upvalues: Callback (upval), build (copy), ExpectFunction (upval), Override (upval)
		local CallbackResult, CallbackResult2 = Callback(nil)
		CallbackResult.set.identity(nil, "signedOut")
		local BuildResult = build(CallbackResult2)
		ExpectFunction(BuildResult.navigationStructure.offer(Override)).toBe(true)
		CallbackResult.takeReportedErrors()
		CallbackResult.set.storageRefusal("quota full")
		CallbackResult.set.storageReadRefusal("storage gone")
		CallbackResult.set.identity(1, "signedIn")
		BuildResult.destroy()
		CallbackResult.set.storageRefusal(nil)
		CallbackResult.set.storageReadRefusal(nil)
		ExpectFunction(CallbackResult.storageValues.NavigationStructureOverride).toBeDefined()
		local Total = 0
		
		for _, value in CallbackResult.takeReportedErrors() do
			Total += if string.find(value, "possibly another user", 1, true) then 1 else 0
		end
		ExpectFunction(Total).toBe(1)
	end)
	
	local function unownedCopyThenSignedIn()
		-- upvalues: Callback (upval), build (copy), ExpectFunction (upval), Override (upval)
		local CallbackResult, CallbackResult2 = Callback(nil)
		CallbackResult.set.identity(nil, "signedOut")
		local BuildResult = build(CallbackResult2)
		ExpectFunction(BuildResult.navigationStructure.offer(Override)).toBe(true)
		BuildResult.destroy()
		CallbackResult.takeReportedErrors()
		CallbackResult.set.identity(1, "signedIn")
		
		return CallbackResult, CallbackResult2
	end
	
	ItFunction("reports the cache as no longer cached when the owner save is accepted but its read-back fails", function()
		-- upvalues: unownedCopyThenSignedIn (copy), build (copy), ExpectFunction (upval)
		local UnownedCopyThenSignedInResult, UnownedCopyThenSignedInResult2 = unownedCopyThenSignedIn()
		UnownedCopyThenSignedInResult.set.storageReadRefusal("storage gone", 2)
		build(UnownedCopyThenSignedInResult2).destroy()
		UnownedCopyThenSignedInResult.set.storageReadRefusal(nil)
		ExpectFunction(UnownedCopyThenSignedInResult.storageValues.NavigationStructureOverride).toBeNil()
		local Total = 0
		local Total1 = 0
		
		for _, Text in UnownedCopyThenSignedInResult.takeReportedErrors() do
			Total += if string.find(Text, "possibly another user", 1, true) then 1 else 0
			Total1 += if string.find(Text, "no longer cached", 1, true) then 1 else 0
		end
		ExpectFunction(Total).toBe(0)
		ExpectFunction(Total1).toBe(1)
	end)
	ItFunction("sends one empty-cache event when a refused owner save is cleared, from the read-back that checks the clear", function()
		-- upvalues: unownedCopyThenSignedIn (copy), build (copy), ExpectFunction (upval)
		local UnownedCopyThenSignedInResult, UnownedCopyThenSignedInResult2 = unownedCopyThenSignedIn()
		local CountTelemetry = #UnownedCopyThenSignedInResult.recorded.telemetry
		UnownedCopyThenSignedInResult.set.storageRefusal("quota full", true)
		build(UnownedCopyThenSignedInResult2).destroy()
		UnownedCopyThenSignedInResult.set.storageRefusal(nil)
		ExpectFunction(UnownedCopyThenSignedInResult.storageValues.NavigationStructureOverride).toBeNil()
		ExpectFunction(#UnownedCopyThenSignedInResult.takeReportedErrors()).toBe(2)
		local Total = 0
		
		for i = CountTelemetry + 1, #UnownedCopyThenSignedInResult.recorded.telemetry do
			Total += if UnownedCopyThenSignedInResult.recorded.telemetry[i].config.eventName == "discoveryClientAppStorageEmptyCache" then 1 else 0
		end
		ExpectFunction(Total).toBe(1)
	end)
	ItFunction("counts only the structure cache's own failures, not the split-pane preference's", function()
		-- upvalues: Callback (upval), build (copy), ExpectFunction (upval), Override (upval)
		local CallbackResult, CallbackResult2 = Callback(nil)
		CallbackResult.set.identity(nil, "signedOut")
		local BuildResult = build(CallbackResult2)
		ExpectFunction(BuildResult.navigationStructure.offer(Override)).toBe(true)
		BuildResult.destroy()
		local BuildResult1 = build(CallbackResult2)
		CallbackResult.takeReportedErrors()
		CallbackResult.set.storageRefusal("quota full", false, "SplitPaneCollapsedPreference")
		local Count = 0
		CallbackResult.set.onStorageRead(function(p1)
			-- upvalues: Count (ref), BuildResult1 (copy), CallbackResult (copy)
			if p1 == "NavigationStructureOverride" then
				Count += 1
				
				if Count == 2 then
					BuildResult1.layoutMode.toggleSupportPaneMode("collapsed")
					CallbackResult.set.storageReadRefusal("storage gone")
				end
			end
		end)
		CallbackResult.set.identity(1, "signedIn")
		CallbackResult.set.onStorageRead(nil)
		CallbackResult.set.storageReadRefusal(nil)
		CallbackResult.set.storageRefusal(nil)
		local Total = 0
		local Total1 = 0
		
		for _, Text in CallbackResult.takeReportedErrors() do
			Total += if string.find(Text, "no longer cached", 1, true) then 1 else 0
			Total1 += if string.find(Text, "owned copy may stay", 1, true) then 1 else 0
		end
		ExpectFunction(Total).toBe(1)
		ExpectFunction(Total1).toBe(0)
		BuildResult1.destroy()
	end)
	ItFunction("reads the cache back after a clear only where the result is used", function()
		-- upvalues: Callback (upval), cachedBy (copy), build (copy), ExpectFunction (upval)
		local CallbackResult, CallbackResult2 = Callback(nil)
		cachedBy(CallbackResult, CallbackResult2, 1)
		CallbackResult.set.identity(nil, "signedOut")
		local CountTelemetry = #CallbackResult.recorded.telemetry
		CallbackResult.set.identity(2, "signedIn")
		build(CallbackResult2).destroy()
		ExpectFunction(#CallbackResult.takeReportedErrors()).toBe(1)
		local Total = 0
		
		for i = CountTelemetry + 1, #CallbackResult.recorded.telemetry do
			Total += if CallbackResult.recorded.telemetry[i].config.eventName == "discoveryClientAppStorageEmptyCache" then 1 else 0
		end
		ExpectFunction(Total).toBe(0)
	end)
	ItFunction("never starts another user on a cached override, from a launch while unknown", function()
		-- upvalues: Callback (upval), cachedBy (copy), build (copy), expectDefaults (copy)
		for _ = 1, 20 do
			local CallbackResult, CallbackResult2 = Callback(nil)
			cachedBy(CallbackResult, CallbackResult2, 1)
			CallbackResult.set.identity(nil, "unknown")
			local BuildResult = build(CallbackResult2)
			CallbackResult.set.identity(nil, "signedOut")
			CallbackResult.set.identity(2, "signedIn")
			expectDefaults(BuildResult)
			BuildResult.destroy()
		end
	end)
end)
DescribeFunction("the tab set in force in the shell", function()
	-- upvalues: CreateAppShellModule (copy), AppLayoutsModule (copy), Defaults (copy), ItFunction (copy), Callback (copy), ExpectFunction (copy)
	local CreateVisibleTabsModule = require(script.Parent.createVisibleTabs)
	
	local function build(p1, Display)
		-- upvalues: CreateAppShellModule (upval), AppLayoutsModule (upval), Defaults (upval)
		return CreateAppShellModule({
			registry = AppLayoutsModule.root({
				pages = {
					AppLayoutsModule.page("HomeContainer"),
					AppLayoutsModule.page("Home"),
					AppLayoutsModule.page("Moments"),
					AppLayoutsModule.page("Landing"),
					AppLayoutsModule.page("Startup")
				}
			}),
			navigationStructure = {
				version = 1,
				initial = "HomeContainer",
				bar = Defaults.bar,
				containers = Defaults.containers,
				routes = {
					Landing = { contextual = true },
					Startup = { contextual = true }
				}
			},
			display = Display,
			startup = { startupRoute = "Startup", landingRoute = "Landing" },
			tabsEnabled = {
				read = function()
					-- upvalues: p1 (copy)
					return {
						moments = p1.experiments.policy("CanSeeMoments", false) == true
					}
				end,
				policyUserId = p1.experiments.policyUserId
			}
		})
	end
	
	local function _(p1)
		return p1.navigationStructure.tabsEnabled(false).moments
	end
	
	ItFunction("reset after the policy move: the user's policy at the reset; a later write changes nothing", function()
		-- upvalues: Callback (upval), build (copy), ExpectFunction (upval)
		local CallbackResult, CallbackResult2 = Callback(nil)
		CallbackResult.set.identity(nil, "signedOut")
		CallbackResult.set.policies({ CanSeeMoments = false })
		local BuildResult = build(CallbackResult, CallbackResult2)
		ExpectFunction(BuildResult.navigationStructure.tabsEnabled(false).moments).toBe(false)
		CallbackResult.set.policyUserId(1, { CanSeeMoments = true })
		ExpectFunction(BuildResult.navigationStructure.tabsEnabled(false).moments).toBe(false)
		CallbackResult.set.identity(1, "signedIn")
		ExpectFunction(BuildResult.navigationStructure.tabsEnabled(false).moments).toBe(true)
		CallbackResult.set.policies({ CanSeeMoments = false })
		ExpectFunction(BuildResult.navigationStructure.tabsEnabled(false).moments).toBe(true)
		BuildResult.destroy()
	end)
	ItFunction("reset before the policy move: the signed-out policy, then the user's at the move, then nothing", function()
		-- upvalues: Callback (upval), build (copy), ExpectFunction (upval)
		local CallbackResult, CallbackResult2 = Callback(nil)
		CallbackResult.set.identity(nil, "signedOut")
		CallbackResult.set.policies({ CanSeeMoments = false })
		local BuildResult = build(CallbackResult, CallbackResult2)
		CallbackResult.set.identity(1, "signedIn")
		ExpectFunction(BuildResult.active(false).activePage.name).toBe("Home")
		ExpectFunction(BuildResult.navigationStructure.tabsEnabled(false).moments).toBe(false)
		CallbackResult.set.policyUserId(1, { CanSeeMoments = true })
		ExpectFunction(BuildResult.navigationStructure.tabsEnabled(false).moments).toBe(true)
		CallbackResult.set.policies({ CanSeeMoments = false })
		ExpectFunction(BuildResult.navigationStructure.tabsEnabled(false).moments).toBe(true)
		BuildResult.destroy()
	end)
	ItFunction("signed out: reads at launch only; a sign-out and a later move read nothing", function()
		-- upvalues: Callback (upval), build (copy), ExpectFunction (upval)
		local CallbackResult, CallbackResult2 = Callback(nil)
		CallbackResult.set.identity(1, "signedIn")
		CallbackResult.set.policies({ CanSeeMoments = true })
		local BuildResult = build(CallbackResult, CallbackResult2)
		ExpectFunction(BuildResult.navigationStructure.tabsEnabled(false).moments).toBe(true)
		CallbackResult.set.policies({ CanSeeMoments = false })
		CallbackResult.set.identity(nil, "signedOut")
		ExpectFunction(BuildResult.navigationStructure.tabsEnabled(false).moments).toBe(true)
		CallbackResult.set.policyUserId(1)
		ExpectFunction(BuildResult.navigationStructure.tabsEnabled(false).moments).toBe(true)
		BuildResult.destroy()
	end)
	ItFunction("a move that hides the active tab keeps its Screen shown with nothing selected", function()
		-- upvalues: Callback (upval), build (copy), CreateVisibleTabsModule (copy), ExpectFunction (upval)
		local CallbackResult, CallbackResult2 = Callback(nil)
		CallbackResult.set.identity(nil, "signedOut")
		CallbackResult.set.policies({ CanSeeMoments = true })
		local BuildResult = build(CallbackResult, CallbackResult2)
		local TabsEnabledFunction = BuildResult.navigationStructure.tabsEnabled
		local VisibleTabsModule = CreateVisibleTabsModule(BuildResult.navigationStructure.structure, function(p1, p2): boolean
			-- upvalues: TabsEnabledFunction (copy)
			return TabsEnabledFunction(p2)[p1.id] ~= false
		end)
		CallbackResult.set.identity(1, "signedIn")
		BuildResult.commands.pressTab("Moments")
		ExpectFunction(BuildResult.active(false).screen.name).toBe("Moments")
		CallbackResult.set.policyUserId(1, { CanSeeMoments = false })
		ExpectFunction(BuildResult.active(false).screen.name).toBe("Moments")
		ExpectFunction(BuildResult.active(false).activePage.name).toBe("Moments")
		
		for _, value in VisibleTabsModule(false) do
			ExpectFunction(value.route).never.toBe("Moments")
		end
		ExpectFunction(#VisibleTabsModule(false)).toBe(1)
		BuildResult.destroy()
	end)
end)