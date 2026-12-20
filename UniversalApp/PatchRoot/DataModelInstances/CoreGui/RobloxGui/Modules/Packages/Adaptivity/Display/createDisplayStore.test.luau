local Parent = script:FindFirstAncestor("Adaptivity").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local BeforeAllFunction: (any) -> () = JestGlobalsModule.beforeAll
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
Jest.mock(script.Parent.shouldUseDeviceSafeInsets, function(): boolean
	return false
end)
local SignalsModule = require(Parent.Signals)
local CreateDisplayStoreModule = require(Parent.Adaptivity.Display.createDisplayStore)
local CreateKeyboardHeightModule = require(script.Parent.createKeyboardHeight)
local CreatePreferredTextSizeModule = require(script.Parent.createPreferredTextSize)
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local TokenScaleAtPreferenceModule = require(Parent.Dev.AdaptivityDev.tokenScaleAtPreference)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local DeliverSignalsModule = require(Parent.Dev.HostDev.deliverSignals)
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(AfterEachFunction)
BeforeEachFunction(function()
	-- upvalues: Callback (copy)
	Callback()
end)
local GetServiceFunction = game.GetService
local Config = {}

local function _(p1)
	-- upvalues: Config (ref)
	Config = p1
end

BeforeAllFunction(function()
	-- upvalues: Jest (copy), Config (ref), GetServiceFunction (copy)
	Jest.spyOn(game, "GetService").mockImplementation(function(_, p1)
		-- upvalues: Config (upval), GetServiceFunction (upval)
		local Entry = Config[p1]
		
		return if Entry == nil then GetServiceFunction(game, p1) else Entry
	end)
end)
AfterEachFunction(function()
	-- upvalues: Config (ref)
	Config = {}
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)
DescribeFunction("createDisplayStore", function()
	-- upvalues: ItFunction (copy), CreateTestDisplayStoreModule (copy), ExpectFunction (copy), TokenScaleAtPreferenceModule (copy), CreateDisplayStoreModule (copy), DefaultHostFlagsModule (copy), Callback (copy), DescribeFunction (copy), SignalsModule (copy), DeliverSignalsModule (copy), Config (ref), CreatePreferredTextSizeModule (copy), CreateKeyboardHeightModule (copy)
	ItFunction("tracks the viewport and divides by Foundation's bound token scale", function()
		-- upvalues: CreateTestDisplayStoreModule (upval), ExpectFunction (upval), TokenScaleAtPreferenceModule (upval)
		local TestDisplayStoreModule = CreateTestDisplayStoreModule()
		ExpectFunction(TestDisplayStoreModule.getTokenScale(false)).toBe(1)
		ExpectFunction(TestDisplayStoreModule.getPlatformScale(false)).toBe(1)
		ExpectFunction(TestDisplayStoreModule.getDesignSpaceViewportWidth(false)).toBe(1280)
		TestDisplayStoreModule.setViewportSize(Vector2.new(1920, 1080))
		TestDisplayStoreModule.setTokenScale(1.5)
		local KenScaleAtPreferenceModule: number = TokenScaleAtPreferenceModule(1.5)
		ExpectFunction(TestDisplayStoreModule.getViewportSize(false)).toEqual(Vector2.new(1920, 1080))
		ExpectFunction(TestDisplayStoreModule.getPlatformScale(false)).toBe(KenScaleAtPreferenceModule)
		ExpectFunction(TestDisplayStoreModule.getDesignSpaceViewportWidth(false)).toBe(1920 / KenScaleAtPreferenceModule)
	end)
	ItFunction("reads the engine camera viewport by default", function()
		-- upvalues: CreateDisplayStoreModule (upval), ExpectFunction (upval)
		local CurrentCamera = workspace.CurrentCamera
		local DisplayStoreModule = CreateDisplayStoreModule()
		
		if CurrentCamera then
			ExpectFunction(DisplayStoreModule.getViewportSize(false)).toEqual(CurrentCamera.ViewportSize)
		end
		DisplayStoreModule.destroy()
	end)
	ItFunction("scales a Small display size wider than 960 by width / 960 (Windows handheld, flag on), else 1", function()
		-- upvalues: DefaultHostFlagsModule (upval), Callback (upval), CreateTestDisplayStoreModule (upval), ExpectFunction (upval)
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult.FFlagLuaAppEnableWindowsHandheldScale = true
		Callback({ flags = DefaultHostFlagsModuleResult })
		local List = {}
		local GuiService = {
			ViewportDisplaySize = Enum.DisplaySize.Small,
			GetPropertyChangedSignal = function(_, _)
				-- upvalues: List (copy)
				return {
					Connect = function(_, p1)
						-- upvalues: List (upval)
						table.insert(List, p1)
						
						return { Disconnect = function() end }
					end
				}
			end
		}
		local TestDisplayStoreModule = CreateTestDisplayStoreModule({
			viewport = Vector2.new(1920, 1080),
			guiService = GuiService
		})
		ExpectFunction(TestDisplayStoreModule.getUIScale(false)).toBe(2)
		ExpectFunction(TestDisplayStoreModule.getDesignSpaceViewportWidth(false)).toBe(1920 / TestDisplayStoreModule.getPlatformScale(false))
		TestDisplayStoreModule.setViewportSize(Vector2.new(960, 1080))
		ExpectFunction(TestDisplayStoreModule.getUIScale(false)).toBe(1)
		TestDisplayStoreModule.setViewportSize(Vector2.new(1920, 1080))
		GuiService.ViewportDisplaySize = Enum.DisplaySize.Large
		
		for _, value in List do
			value()
		end
		ExpectFunction(TestDisplayStoreModule.getUIScale(false)).toBe(1)
	end)
	ItFunction("never scales with FFlagLuaAppEnableWindowsHandheldScale off", function()
		-- upvalues: DefaultHostFlagsModule (upval), Callback (upval), CreateTestDisplayStoreModule (upval), ExpectFunction (upval)
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult.FFlagLuaAppEnableWindowsHandheldScale = false
		Callback({ flags = DefaultHostFlagsModuleResult })
		ExpectFunction(CreateTestDisplayStoreModule({
			viewport = Vector2.new(1920, 1080),
			guiService = {
				ViewportDisplaySize = Enum.DisplaySize.Small,
				GetPropertyChangedSignal = function(_, _)
					return {
						Connect = function()
							return { Disconnect = function() end }
						end
					}
				end
			}
		}).getUIScale(false)).toBe(1)
	end)
	ItFunction("uses the UI scale, not the token scale, when FFlagDisableLuaAppConsoleScale is on", function()
		-- upvalues: DefaultHostFlagsModule (upval), Callback (upval), CreateTestDisplayStoreModule (upval), ExpectFunction (upval)
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult.FFlagDisableLuaAppConsoleScale = true
		Callback({ flags = DefaultHostFlagsModuleResult })
		local TestDisplayStoreModule = CreateTestDisplayStoreModule({ viewport = Vector2.new(1920, 1080) })
		TestDisplayStoreModule.setTokenScale(1.5)
		ExpectFunction(TestDisplayStoreModule.getTokenScale(false)).toBe(1.5)
		ExpectFunction(TestDisplayStoreModule.getPlatformScale(false)).toBe(1)
	end)
	ItFunction("is built once per host by the host's getDisplayStore", function()
		-- upvalues: CreateTestDisplayStoreModule (upval), Callback (upval), ExpectFunction (upval)
		local Count = 0
		local config = {
			createDisplayStore = function()
				-- upvalues: Count (ref), CreateTestDisplayStoreModule (upval)
				Count += 1
				
				return CreateTestDisplayStoreModule()
			end
		}
		local CallbackResult = Callback(config)
		ExpectFunction(CallbackResult.getDisplayStore()).toBe(CallbackResult.getDisplayStore())
		ExpectFunction(Count).toBe(1)
		ExpectFunction(CallbackResult.getDisplayStore()).never.toBe(Callback(config).getDisplayStore())
		ExpectFunction(Count).toBe(2)
	end)
	DescribeFunction("getIsLandscape", function()
		-- upvalues: ItFunction (upval), CreateTestDisplayStoreModule (upval), ExpectFunction (upval), SignalsModule (upval), DeliverSignalsModule (upval), Config (upval), CreateDisplayStoreModule (upval)
		local function portal(Portrait)
			local List = {}
			local config = { disconnected = 0, CurrentScreenOrientation = Portrait }
			
			function config:GetPropertyChangedSignal(_)
				-- upvalues: List (copy), config (copy)
				return {
					Connect = function(_, p1)
						-- upvalues: List (upval), config (upval)
						table.insert(List, p1)
						
						return {
							Disconnect = function()
								-- upvalues: config (upval)
								config.disconnected += 1
							end
						}
					end
				}
			end
			
			function config:IsA(_): boolean
				return true
			end
			
			function config:set(LandscapeLeft)
				-- upvalues: config (copy), List (copy)
				config.CurrentScreenOrientation = LandscapeLeft
				
				for _, value in List do
					value()
				end
			end
			
			return config
		end
		
		ItFunction("falls back to the viewport aspect without a LocalPlayer", function()
			-- upvalues: CreateTestDisplayStoreModule (upval), ExpectFunction (upval)
			local TestDisplayStoreModule = CreateTestDisplayStoreModule()
			TestDisplayStoreModule.setViewportSize(Vector2.new(1280, 720))
			ExpectFunction(TestDisplayStoreModule.getIsLandscape(false)).toBe(true)
			TestDisplayStoreModule.setViewportSize(Vector2.new(720, 1280))
			ExpectFunction(TestDisplayStoreModule.getIsLandscape(false)).toBe(false)
			TestDisplayStoreModule.setViewportSize(Vector2.new(800, 800))
			ExpectFunction(TestDisplayStoreModule.getIsLandscape(false)).toBe(false)
			TestDisplayStoreModule.destroy()
		end)
		ItFunction("getOrientation is nil without a LocalPlayer and PlayerGui's value, followed, with one", function()
			-- upvalues: CreateTestDisplayStoreModule (upval), ExpectFunction (upval), portal (copy)
			local TestDisplayStoreModule = CreateTestDisplayStoreModule({ viewport = Vector2.new(1280, 720) })
			ExpectFunction(TestDisplayStoreModule.getOrientation(false)).toBeNil()
			TestDisplayStoreModule.destroy()
			local PortalResult = portal(Enum.ScreenOrientation.Portrait)
			local TestDisplayStoreModule1 = CreateTestDisplayStoreModule({
				viewport = Vector2.new(1500, 720),
				players = {
					LocalPlayer = {
						FindFirstChildOfClass = function()
							-- upvalues: PortalResult (copy)
							return PortalResult
						end
					}
				}
			})
			ExpectFunction(TestDisplayStoreModule1.getOrientation(false)).toBe(Enum.ScreenOrientation.Portrait)
			PortalResult:set(Enum.ScreenOrientation.LandscapeLeft)
			ExpectFunction(TestDisplayStoreModule1.getOrientation(false)).toBe(Enum.ScreenOrientation.LandscapeLeft)
			TestDisplayStoreModule1.destroy()
		end)
		ItFunction("prefers PlayerGui's CurrentScreenOrientation and follows its changes", function()
			-- upvalues: portal (copy), CreateTestDisplayStoreModule (upval), ExpectFunction (upval)
			local PortalResult = portal(Enum.ScreenOrientation.LandscapeLeft)
			local TestDisplayStoreModule = CreateTestDisplayStoreModule({
				viewport = Vector2.new(720, 1280),
				players = {
					LocalPlayer = {
						FindFirstChildOfClass = function()
							-- upvalues: PortalResult (copy)
							return PortalResult
						end
					}
				}
			})
			ExpectFunction(TestDisplayStoreModule.getIsLandscape(false)).toBe(true)
			PortalResult:set(Enum.ScreenOrientation.Portrait)
			ExpectFunction(TestDisplayStoreModule.getIsLandscape(false)).toBe(false)
			PortalResult:set(Enum.ScreenOrientation.LandscapeRight)
			ExpectFunction(TestDisplayStoreModule.getIsLandscape(false)).toBe(true)
			TestDisplayStoreModule.destroy()
			ExpectFunction(PortalResult.disconnected).toBe(1)
		end)
		
		local function _(p1)
			-- upvalues: SignalsModule (upval)
			local List = {}
			
			return List, (SignalsModule.createEffect(function(p2)
				-- upvalues: List (copy), p1 (copy)
				table.insert(List, { p1.getViewportSize(p2), p1.getIsLandscape(p2) })
			end))
		end
		
		ItFunction("SHOULD notify a reader at most lua-apps' 3 times per viewport change", function()
			-- upvalues: CreateTestDisplayStoreModule (upval), SignalsModule (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
			local TestDisplayStoreModule = CreateTestDisplayStoreModule({ viewport = Vector2.new(720, 1280) })
			local List = {}
			local Effect: () -> () = SignalsModule.createEffect(function(p1)
				-- upvalues: List (copy), TestDisplayStoreModule (copy)
				table.insert(List, {
					TestDisplayStoreModule.getViewportSize(p1),
					TestDisplayStoreModule.getIsLandscape(p1)
				})
			end)
			local CountList = #List
			TestDisplayStoreModule.setViewportSize(Vector2.new(1280, 720), Enum.ScreenOrientation.LandscapeRight)
			DeliverSignalsModule()
			ExpectFunction(#List - CountList).toBeLessThanOrEqual(3)
			Effect()
			TestDisplayStoreModule.destroy()
		end)
		ItFunction("writes the camera viewport and PlayerGui orientation together from either engine event", function()
			-- upvalues: portal (copy), Config (upval), CreateDisplayStoreModule (upval), SignalsModule (upval), ExpectFunction (upval)
			local PortalResult = portal(Enum.ScreenOrientation.Portrait)
			local List = {}
			local CurrentCamera = {
				ViewportSize = Vector2.new(720, 1280),
				GetPropertyChangedSignal = function(_, _)
					-- upvalues: List (copy)
					return {
						Connect = function(_, p1)
							-- upvalues: List (upval)
							table.insert(List, p1)
							
							return { Disconnect = function() end }
						end
					}
				end
			}
			Config = {
				Workspace = {
					CurrentCamera = CurrentCamera,
					GetPropertyChangedSignal = function()
						return {
							Connect = function()
								return { Disconnect = function() end }
							end
						}
					end
				},
				Players = {
					LocalPlayer = {
						FindFirstChildOfClass = function()
							-- upvalues: PortalResult (copy)
							return PortalResult
						end
					}
				}
			}
			local DisplayStoreModule = CreateDisplayStoreModule()
			local List1 = {}
			local Effect: () -> () = SignalsModule.createEffect(function(p1)
				-- upvalues: List1 (copy), DisplayStoreModule (copy)
				table.insert(List1, {
					DisplayStoreModule.getViewportSize(p1),
					DisplayStoreModule.getIsLandscape(p1)
				})
			end)
			CurrentCamera.ViewportSize = Vector2.new(1280, 720)
			PortalResult.CurrentScreenOrientation = Enum.ScreenOrientation.LandscapeLeft
			
			for _, value in List do
				value()
			end
			PortalResult:set(Enum.ScreenOrientation.LandscapeLeft)
			CurrentCamera.ViewportSize = Vector2.new(720, 1280)
			PortalResult:set(Enum.ScreenOrientation.Portrait)
			ExpectFunction(List1).toEqual({
				{ Vector2.new(720, 1280), false },
				{ Vector2.new(1280, 720), true },
				{ Vector2.new(720, 1280), false }
			})
			Effect()
			DisplayStoreModule.destroy()
		end)
		
		local function fakeCamera(Vector)
			local List = {}
			local config = {
				ViewportSize = Vector,
				GetPropertyChangedSignal = function(_, _)
					-- upvalues: List (copy)
					return {
						Connect = function(_, p1)
							-- upvalues: List (upval)
							table.insert(List, p1)
							
							return { Disconnect = function() end }
						end
					}
				end
			}
			
			return config, function(ViewportSize)
				-- upvalues: config (copy), List (copy)
				config.ViewportSize = ViewportSize
				
				for _, value in List do
					value()
				end
			end
		end
		
		local function fakeWorld(CurrentCamera)
			local List = {}
			local config = {
				CurrentCamera = CurrentCamera,
				GetPropertyChangedSignal = function()
					-- upvalues: List (copy)
					return {
						Connect = function(_, p1)
							-- upvalues: List (upval)
							table.insert(List, p1)
							
							return { Disconnect = function() end }
						end
					}
				end
			}
			
			return config, function(CurrentCamera)
				-- upvalues: config (copy), List (copy)
				config.CurrentCamera = CurrentCamera
				
				for _, value in List do
					value()
				end
			end
		end
		
		ItFunction("ignores a viewport of 1 or less on an axis: the 1x1 placeholder, a mid-session 1x1, a camera swap", function()
			-- upvalues: fakeCamera (copy), fakeWorld (copy), Config (upval), CreateDisplayStoreModule (upval), ExpectFunction (upval)
			local FakeCameraResult, FakeCameraResult2 = fakeCamera(Vector2.new(1, 1))
			local FakeWorldResult, FakeWorldResult2 = fakeWorld(FakeCameraResult)
			Config = { Workspace = FakeWorldResult }
			local DisplayStoreModule = CreateDisplayStoreModule()
			ExpectFunction(DisplayStoreModule.getViewportSize(false)).toEqual(Vector2.new(1, 1))
			FakeCameraResult2(Vector2.new(1280, 720))
			ExpectFunction(DisplayStoreModule.getViewportSize(false)).toEqual(Vector2.new(1280, 720))
			FakeCameraResult2(Vector2.new(1, 1))
			ExpectFunction(DisplayStoreModule.getViewportSize(false)).toEqual(Vector2.new(1280, 720))
			FakeCameraResult2(Vector2.new(0, 720))
			ExpectFunction(DisplayStoreModule.getViewportSize(false)).toEqual(Vector2.new(1280, 720))
			local FakeCameraResult1, FakeCameraResult2_1 = fakeCamera(Vector2.new(1, 1))
			FakeWorldResult2(FakeCameraResult1)
			ExpectFunction(DisplayStoreModule.getViewportSize(false)).toEqual(Vector2.new(1280, 720))
			FakeCameraResult2_1(Vector2.new(1920, 1080))
			ExpectFunction(DisplayStoreModule.getViewportSize(false)).toEqual(Vector2.new(1920, 1080))
			DisplayStoreModule.destroy()
		end)
		ItFunction("test store: setViewportSize writes the viewport and the fake orientation in one batch", function()
			-- upvalues: CreateTestDisplayStoreModule (upval), SignalsModule (upval), ExpectFunction (upval)
			local TestDisplayStoreModule = CreateTestDisplayStoreModule({
				viewport = Vector2.new(1280, 720),
				orientation = Enum.ScreenOrientation.Portrait
			})
			local List = {}
			local Effect: () -> () = SignalsModule.createEffect(function(p1)
				-- upvalues: List (copy), TestDisplayStoreModule (copy)
				table.insert(List, {
					TestDisplayStoreModule.getViewportSize(p1),
					TestDisplayStoreModule.getIsLandscape(p1)
				})
			end)
			TestDisplayStoreModule.setViewportSize(Vector2.new(720, 1280), Enum.ScreenOrientation.LandscapeRight)
			TestDisplayStoreModule.setViewportSize(Vector2.new(800, 600))
			ExpectFunction(List).toEqual({
				{ Vector2.new(1280, 720), false },
				{ Vector2.new(720, 1280), true },
				{ Vector2.new(800, 600), true }
			})
			Effect()
			TestDisplayStoreModule.destroy()
		end)
		ItFunction("waits for PlayerGui via ChildAdded (viewport until then) and disconnects on destroy", function()
			-- upvalues: portal (copy), CreateTestDisplayStoreModule (upval), ExpectFunction (upval)
			local PortalResult = portal(Enum.ScreenOrientation.Portrait)
			local v1 = nil
			local Count = 0
			local TestDisplayStoreModule = CreateTestDisplayStoreModule({
				players = {
					LocalPlayer = {
						FindFirstChildOfClass = function()
							return nil
						end,
						ChildAdded = {
							Connect = function(_, p1)
								-- upvalues: v1 (ref), Count (ref)
								v1 = p1
								
								return {
									Disconnect = function()
										-- upvalues: Count (upval)
										Count += 1
									end
								}
							end
						}
					}
				}
			})
			ExpectFunction(TestDisplayStoreModule.getIsLandscape(false)).toBe(true)
			local Callback: (any) -> () = v1
			Callback({
				IsA = function(): boolean
					return false
				end
			})
			ExpectFunction(Count).toBe(0)
			Callback(PortalResult)
			ExpectFunction(Count).toBe(1)
			ExpectFunction(TestDisplayStoreModule.getIsLandscape(false)).toBe(false)
			TestDisplayStoreModule.destroy()
			ExpectFunction(PortalResult.disconnected).toBe(1)
			ExpectFunction(Count).toBe(1)
		end)
		ItFunction("follows a LocalPlayer that arrives after the store is built and stops on destroy", function()
			-- upvalues: portal (copy), CreateTestDisplayStoreModule (upval), ExpectFunction (upval)
			local PortalResult = portal(Enum.ScreenOrientation.Portrait)
			local Callback: () -> () = nil
			local Count = 0
			local Players = {
				LocalPlayer = nil,
				GetPropertyChangedSignal = function(_, _)
					-- upvalues: Callback (ref), Count (ref)
					return {
						Connect = function(_, p1)
							-- upvalues: Callback (upval), Count (upval)
							Callback = p1
							
							return {
								Disconnect = function()
									-- upvalues: Count (upval)
									Count += 1
								end
							}
						end
					}
				end
			}
			local TestDisplayStoreModule = CreateTestDisplayStoreModule({ viewport = Vector2.new(1280, 720), players = Players })
			ExpectFunction(TestDisplayStoreModule.getIsLandscape(false)).toBe(true)
			rawset(Players, "LocalPlayer", {
				FindFirstChildOfClass = function()
					-- upvalues: PortalResult (copy)
					return PortalResult
				end
			})
			Callback()
			ExpectFunction(Count).toBe(1)
			ExpectFunction(TestDisplayStoreModule.getIsLandscape(false)).toBe(false)
			PortalResult:set(Enum.ScreenOrientation.LandscapeLeft)
			ExpectFunction(TestDisplayStoreModule.getIsLandscape(false)).toBe(true)
			TestDisplayStoreModule.destroy()
			ExpectFunction(PortalResult.disconnected).toBe(1)
		end)
		ItFunction("stops following a LocalPlayer that has not arrived when the store is destroyed", function()
			-- upvalues: CreateTestDisplayStoreModule (upval), ExpectFunction (upval)
			local Count = 0
			CreateTestDisplayStoreModule({
				viewport = Vector2.new(1280, 720),
				players = {
					LocalPlayer = nil,
					GetPropertyChangedSignal = function(_, _)
						-- upvalues: Count (ref)
						return {
							Connect = function(_, _)
								-- upvalues: Count (upval)
								return {
									Disconnect = function()
										-- upvalues: Count (upval)
										Count += 1
									end
								}
							end
						}
					end
				}
			}).destroy()
			ExpectFunction(Count).toBe(1)
		end)
	end)
	DescribeFunction("getPreferredTextSize", function()
		-- upvalues: ItFunction (upval), CreatePreferredTextSizeModule (upval), ExpectFunction (upval), DeliverSignalsModule (upval)
		ItFunction("reads UserGameSettings.PreferredTextSize when built and follows its changes until destroyed", function()
			-- upvalues: CreatePreferredTextSizeModule (upval), ExpectFunction (upval), DeliverSignalsModule (upval)
			local BindableEvent = Instance.new("BindableEvent")
			local config = {
				PreferredTextSize = Enum.PreferredTextSize.Medium,
				GetPropertyChangedSignal = function()
					-- upvalues: BindableEvent (copy)
					return BindableEvent.Event
				end
			}
			local PreferredTextSizeModule, PreferredTextSizeModule2 = CreatePreferredTextSizeModule(config)
			ExpectFunction(PreferredTextSizeModule(false)).toBe(Enum.PreferredTextSize.Medium)
			config.PreferredTextSize = Enum.PreferredTextSize.Largest
			BindableEvent:Fire()
			DeliverSignalsModule()
			ExpectFunction(PreferredTextSizeModule(false)).toBe(Enum.PreferredTextSize.Largest)
			PreferredTextSizeModule2()
			config.PreferredTextSize = Enum.PreferredTextSize.Medium
			BindableEvent:Fire()
			DeliverSignalsModule()
			ExpectFunction(PreferredTextSizeModule(false)).toBe(Enum.PreferredTextSize.Largest)
		end)
	end)
	DescribeFunction("getStatusBarHeight", function()
		-- upvalues: ItFunction (upval), CreateTestDisplayStoreModule (upval), ExpectFunction (upval), DeliverSignalsModule (upval)
		ItFunction("reads UserInputService.StatusBarSize when built and follows its changes", function()
			-- upvalues: CreateTestDisplayStoreModule (upval), ExpectFunction (upval), DeliverSignalsModule (upval)
			local BindableEvent = Instance.new("BindableEvent")
			local UserInputService = {
				StatusBarSize = Vector2.new(0, 44),
				GetPropertyChangedSignal = function()
					-- upvalues: BindableEvent (copy)
					return BindableEvent.Event
				end
			}
			local TestDisplayStoreModule = CreateTestDisplayStoreModule({ userInputService = UserInputService })
			ExpectFunction(TestDisplayStoreModule.getStatusBarHeight(false)).toBe(44)
			UserInputService.StatusBarSize = Vector2.new(0, 20)
			BindableEvent:Fire()
			DeliverSignalsModule()
			ExpectFunction(TestDisplayStoreModule.getStatusBarHeight(false)).toBe(20)
			TestDisplayStoreModule.destroy()
			UserInputService.StatusBarSize = Vector2.new(0, 0)
			BindableEvent:Fire()
			DeliverSignalsModule()
			ExpectFunction(TestDisplayStoreModule.getStatusBarHeight(false)).toBe(20)
		end)
	end)
	DescribeFunction("getStatusBarHeight on the in-experience root (followsTopbarInset)", function()
		-- upvalues: Config (upval), ItFunction (upval), CreateDisplayStoreModule (upval), ExpectFunction (upval), SignalsModule (upval)
		local List = {}
		local Config1 = nil
		
		local function build()
			-- upvalues: List (ref), Config1 (ref), Config (upval)
			List = {}
			Config1 = {
				TopbarInset = Rect.new(0, 0, 0, 0),
				ViewportDisplaySize = Enum.DisplaySize.Large,
				IsTenFootInterface = function(): boolean
					return false
				end,
				GetPropertyChangedSignal = function(_, p1)
					-- upvalues: List (upval)
					return {
						Connect = function(_, p2)
							-- upvalues: p1 (copy), List (upval)
							if p1 == "TopbarInset" then
								table.insert(List, p2)
							end
							return { Disconnect = function() end }
						end
					}
				end
			}
			Config = {
				GuiService = Config1,
				UserInputService = {
					StatusBarSize = Vector2.new(0, 20),
					GetPropertyChangedSignal = function()
						return {
							Connect = function()
								return { Disconnect = function() end }
							end
						}
					end
				}
			}
		end
		
		local function _(p1, p2)
			-- upvalues: Config1 (ref), List (ref)
			Config1.TopbarInset = Rect.new(0, p1, 100, p2)
			
			for _, value in List do
				value()
			end
		end
		
		ItFunction("is the status bar height until TopbarInset has a height, then TopbarInset.Height, in one update per change", function()
			-- upvalues: build (copy), CreateDisplayStoreModule (upval), ExpectFunction (upval), SignalsModule (upval), Config1 (ref), List (ref)
			build()
			local DisplayStoreModule = CreateDisplayStoreModule({ followsTopbarInset = true })
			ExpectFunction(DisplayStoreModule.getStatusBarHeight(false)).toBe(20)
			local Count = 0
			local Effect: () -> () = SignalsModule.createEffect(function(p3)
				-- upvalues: DisplayStoreModule (copy), Count (ref)
				DisplayStoreModule.getViewportSize(p3)
				DisplayStoreModule.getIsLandscape(p3)
				DisplayStoreModule.getStatusBarHeight(p3)
				Count += 1
			end)
			ExpectFunction(Count).toBe(1)
			Config1.TopbarInset = Rect.new(0, 0, 100, 58)
			
			for _, value in List do
				value()
			end
			ExpectFunction(DisplayStoreModule.getStatusBarHeight(false)).toBe(58)
			ExpectFunction(Count).toBe(2)
			Config1.TopbarInset = Rect.new(0, 0, 100, 36)
			
			for _, value1 in List do
				value1()
			end
			ExpectFunction(DisplayStoreModule.getStatusBarHeight(false)).toBe(36)
			ExpectFunction(Count).toBe(3)
			Config1.TopbarInset = Rect.new(0, 0, 100, 0)
			
			for _, value2 in List do
				value2()
			end
			ExpectFunction(DisplayStoreModule.getStatusBarHeight(false)).toBe(20)
			Effect()
			DisplayStoreModule.destroy()
		end)
		ItFunction("starts from a TopbarInset already set, and the default store never reads it", function()
			-- upvalues: build (copy), Config1 (ref), ExpectFunction (upval), CreateDisplayStoreModule (upval), List (ref)
			build()
			Config1.TopbarInset = Rect.new(0, 0, 100, 58)
			ExpectFunction(CreateDisplayStoreModule({ followsTopbarInset = true }).getStatusBarHeight(false)).toBe(58)
			ExpectFunction(CreateDisplayStoreModule().getStatusBarHeight(false)).toBe(20)
			ExpectFunction(#List).toBe(1)
		end)
	end)
	DescribeFunction("getKeyboardHeight", function()
		-- upvalues: ItFunction (upval), CreateKeyboardHeightModule (upval), ExpectFunction (upval), DeliverSignalsModule (upval)
		ItFunction("is the on-screen keyboard's size while visible, else 0, and follows both properties", function()
			-- upvalues: CreateKeyboardHeightModule (upval), ExpectFunction (upval), DeliverSignalsModule (upval)
			local BindableEvent = Instance.new("BindableEvent")
			local config = {
				OnScreenKeyboardVisible = false,
				OnScreenKeyboardSize = Vector2.new(400, 300),
				GetPropertyChangedSignal = function()
					-- upvalues: BindableEvent (copy)
					return BindableEvent.Event
				end
			}
			local KeyboardHeightModule, KeyboardHeightModule2 = CreateKeyboardHeightModule(config)
			ExpectFunction(KeyboardHeightModule(false)).toBe(0)
			config.OnScreenKeyboardVisible = true
			BindableEvent:Fire()
			DeliverSignalsModule()
			ExpectFunction(KeyboardHeightModule(false)).toBe(300)
			config.OnScreenKeyboardSize = Vector2.new(400, 250)
			BindableEvent:Fire()
			DeliverSignalsModule()
			ExpectFunction(KeyboardHeightModule(false)).toBe(250)
			KeyboardHeightModule2()
			config.OnScreenKeyboardVisible = false
			BindableEvent:Fire()
			DeliverSignalsModule()
			ExpectFunction(KeyboardHeightModule(false)).toBe(250)
		end)
	end)
	DescribeFunction("getDevice", function()
		-- upvalues: Config (upval), CreateDisplayStoreModule (upval), ItFunction (upval), ExpectFunction (upval), DefaultHostFlagsModule (upval), Callback (upval)
		local function deviceWith(p3)
			-- upvalues: Config (upval), CreateDisplayStoreModule (upval)
			Config = {
				GuiService = {
					ViewportDisplaySize = Enum.DisplaySize.Large,
					IsTenFootInterface = function()
						-- upvalues: p3 (copy)
						return p3.IsTenFootInterface
					end,
					GetPropertyChangedSignal = function()
						return {
							Connect = function()
								return { Disconnect = function() end }
							end
						}
					end
				},
				VRService = {
					IsVRAppBuild = function()
						-- upvalues: p3 (copy)
						return p3.IsVRAppBuild
					end
				}
			}
			local DisplayStoreModule = CreateDisplayStoreModule()
			local Device = DisplayStoreModule.getDevice(false)
			DisplayStoreModule.destroy()
			
			return Device
		end
		
		ItFunction("is VR on the VR app build, before the ten-foot check; Console on the ten-foot interface; else Desktop", function()
			-- upvalues: ExpectFunction (upval), deviceWith (copy)
			ExpectFunction((deviceWith({ IsVRAppBuild = true, IsTenFootInterface = true }))).toBe("VR")
			ExpectFunction((deviceWith({ IsVRAppBuild = false, IsTenFootInterface = true }))).toBe("Console")
			ExpectFunction((deviceWith({ IsVRAppBuild = false, IsTenFootInterface = false }))).toBe("Desktop")
		end)
		ItFunction("is VR under FFlagDebugVRModeInStudio in Studio mode, the engine's device otherwise", function()
			-- upvalues: DefaultHostFlagsModule (upval), Callback (upval), ExpectFunction (upval), deviceWith (copy)
			local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
			DefaultHostFlagsModuleResult.FFlagDebugVRModeInStudio = true
			Callback({ flags = DefaultHostFlagsModuleResult })
			ExpectFunction((deviceWith({ IsVRAppBuild = false, IsTenFootInterface = true }))).toBe(if UserSettings():GetService("UserGameSettings"):InStudioMode() then "VR" else "Console")
		end)
	end)
end)