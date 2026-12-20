local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local ChildNodeFunction = require(Parent.SduiRenderer.createSduiNode).childNode
local GetSduiNodeDefinitionsModule = require(Parent.SduiRenderer.getSduiNodeDefinitions)
local InputsMappingFunction = require(Parent.SduiRenderer.createSduiNode).inputsMapping
local SignalsModule = require(Parent.Signals)
local PlaceholderWrapperModule = require(Components.PlaceholderWrapper)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback1 = FakeRuntimeHostsModule(AfterEachFunction)
local Callback = nil
AfterEachFunction(function()
	-- upvalues: Callback (ref)
	if Callback then
		Callback()
		Callback = nil
	end
end)
DescribeFunction("PlaceholderWrapper ViewModel", function()
	-- upvalues: ItFunction (copy), Callback1 (copy), CreateViewModelParentModule (copy), Callback (ref), SignalsModule (copy), PlaceholderWrapperModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD mount the placeholder layer only after the View reports the commit that drew real", function()
		-- upvalues: Callback1 (upval), CreateViewModelParentModule (upval), Callback (upval), SignalsModule (upval), PlaceholderWrapperModule (upval), ExpectFunction (upval)
		Callback1()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		Callback = ViewModelParentModule2
		local Signal, Signal2 = SignalsModule.createSignal(false)
		local v1 = ViewModelParentModule.createChild(PlaceholderWrapperModule.definition, function(p1)
			-- upvalues: Signal (copy)
			return { isPlaceholder = Signal(p1) }
		end)()
		Signal2(true)
		ExpectFunction(v1.isPlaceholderMounted(false)).toBe(false)
		ExpectFunction(v1.shouldShowReal(false)).toBe(true)
		v1.onRealCommitted()
		ExpectFunction(v1.isPlaceholderMounted(false)).toBe(true)
		ExpectFunction(v1.shouldShowReal(false)).toBe(false)
	end)
	ItFunction("SHOULD ignore the report when isPlaceholder is false", function()
		-- upvalues: Callback1 (upval), CreateViewModelParentModule (upval), Callback (upval), PlaceholderWrapperModule (upval), ExpectFunction (upval)
		Callback1()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		Callback = ViewModelParentModule2
		local v1 = ViewModelParentModule.createChild(PlaceholderWrapperModule.definition, function()
			return { isPlaceholder = false }
		end)()
		v1.onRealCommitted()
		ExpectFunction(v1.isPlaceholderMounted(false)).toBe(false)
	end)
	ItFunction("SHOULD stop the fade while detached and finish a cut-short fade-out on reattach", function()
		-- upvalues: Callback1 (upval), SignalsModule (upval), CreateViewModelParentModule (upval), Callback (upval), PlaceholderWrapperModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback1()
		local Signal, Signal2 = SignalsModule.createSignal(true)
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ attached = Signal })
		Callback = ViewModelParentModule2
		local Signal1, Signal2_1 = SignalsModule.createSignal(true)
		local v1 = ViewModelParentModule.createChild(PlaceholderWrapperModule.definition, function(p1)
			-- upvalues: Signal1 (copy)
			return { isPlaceholder = Signal1(p1) }
		end)()
		v1.onRealCommitted()
		Signal2_1(false)
		CallbackResult.advance(0.05)
		Signal2(false)
		local TransparencyResult = v1.transparency(false)
		CallbackResult.advance(5)
		ExpectFunction(v1.transparency(false)).toBe(TransparencyResult)
		ExpectFunction(v1.isPlaceholderMounted(false)).toBe(true)
		Signal2(true)
		ExpectFunction(v1.isPlaceholderMounted(false)).toBe(false)
	end)
end)
DescribeFunction("PlaceholderWrapper estimatedListHeight", function()
	-- upvalues: GetSduiNodeDefinitionsModule (copy), InputsMappingFunction (copy), ChildNodeFunction (copy), SignalsModule (copy), PlaceholderWrapperModule (copy), Callback1 (copy), CreateViewModelParentModule (copy), Callback (ref), ItFunction (copy), ExpectFunction (copy)
	local function _(Name, p1, p2)
		-- upvalues: GetSduiNodeDefinitionsModule (upval), InputsMappingFunction (upval)
		GetSduiNodeDefinitionsModule().register(Name, function()
			-- upvalues: InputsMappingFunction (upval), Name (copy), p1 (copy), p2 (copy)
			return {
				mapping = InputsMappingFunction({
					component = {
						name = Name,
						viewModel = function()
							return {}
						end
					},
					estimatedListHeight = if p1 == nil then nil else function()
						-- upvalues: p1 (upval)
						return p1
					end,
					nodeProps = if p2 then { footer = "footerSlot" } else nil,
					renderedInputs = function()
						return {}
					end
				})
			}
		end)
	end
	
	local function nodeOf(p1, ComponentType, p2)
		-- upvalues: ChildNodeFunction (upval), SignalsModule (upval)
		local Footer = {
			componentType = "Card",
			props = {},
			analyticsContext = {}
		}
		
		return (ChildNodeFunction(p1, (SignalsModule.createSignal({
			config = {
				componentType = ComponentType,
				props = {},
				nestedComponentConfigs = if p2 then { footer = Footer } else nil,
				analyticsContext = {}
			},
			sduiContext = {
				appPage = "Home",
				dependencies = {
					logger = { reportError = function() end }
				}
			},
			debugName = ComponentType
		})))(false))
	end
	
	local _ = function(Real, Placeholder, IsPlaceholder, MountRealDuringPlaceholder, p1)
		-- upvalues: PlaceholderWrapperModule (upval)
		local v1 = p1.createChild(PlaceholderWrapperModule.definition, function()
			-- upvalues: Real (copy), Placeholder (copy), IsPlaceholder (copy), MountRealDuringPlaceholder (copy)
			return {
				real = Real,
				placeholder = Placeholder,
				isPlaceholder = IsPlaceholder,
				mountRealDuringPlaceholder = MountRealDuringPlaceholder
			}
		end)()
		
		if IsPlaceholder then
			v1.onRealCommitted()
		end
		return v1
	end
	
	local function setup()
		-- upvalues: Callback1 (upval), GetSduiNodeDefinitionsModule (upval), InputsMappingFunction (upval), CreateViewModelParentModule (upval), Callback (upval)
		Callback1()
		GetSduiNodeDefinitionsModule().register("Card", function()
			return {}
		end)
		local Name = "Tall"
		local v1 = 100
		local v2 = nil
		GetSduiNodeDefinitionsModule().register("Tall", function()
			-- upvalues: InputsMappingFunction (upval), Name (copy), v1 (copy), v2 (copy)
			return {
				mapping = InputsMappingFunction({
					component = {
						name = Name,
						viewModel = function()
							return {}
						end
					},
					estimatedListHeight = if v1 == nil then nil else function()
						-- upvalues: v1 (upval)
						return v1
					end,
					nodeProps = if v2 then { footer = "footerSlot" } else nil,
					renderedInputs = function()
						return {}
					end
				})
			}
		end)
		local Name1 = "Short"
		local v3 = 60
		local v4 = nil
		GetSduiNodeDefinitionsModule().register("Short", function()
			-- upvalues: InputsMappingFunction (upval), Name1 (copy), v3 (copy), v4 (copy)
			return {
				mapping = InputsMappingFunction({
					component = {
						name = Name1,
						viewModel = function()
							return {}
						end
					},
					estimatedListHeight = if v3 == nil then nil else function()
						-- upvalues: v3 (upval)
						return v3
					end,
					nodeProps = if v4 then { footer = "footerSlot" } else nil,
					renderedInputs = function()
						return {}
					end
				})
			}
		end)
		local Name2 = "Unknown"
		local v5 = nil
		local v6 = nil
		GetSduiNodeDefinitionsModule().register("Unknown", function()
			-- upvalues: InputsMappingFunction (upval), Name2 (copy), v5 (copy), v6 (copy)
			return {
				mapping = InputsMappingFunction({
					component = {
						name = Name2,
						viewModel = function()
							return {}
						end
					},
					estimatedListHeight = if v5 == nil then nil else function()
						-- upvalues: v5 (upval)
						return v5
					end,
					nodeProps = if v6 then { footer = "footerSlot" } else nil,
					renderedInputs = function()
						return {}
					end
				})
			}
		end)
		local Name3 = "Slotted"
		local v7 = 100
		local v8 = true
		GetSduiNodeDefinitionsModule().register("Slotted", function()
			-- upvalues: InputsMappingFunction (upval), Name3 (copy), v7 (copy), v8 (copy)
			return {
				mapping = InputsMappingFunction({
					component = {
						name = Name3,
						viewModel = function()
							return {}
						end
					},
					estimatedListHeight = if v7 == nil then nil else function()
						-- upvalues: v7 (upval)
						return v7
					end,
					nodeProps = if v8 then { footer = "footerSlot" } else nil,
					renderedInputs = function()
						return {}
					end
				})
			}
		end)
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		Callback = ViewModelParentModule2
		
		return ViewModelParentModule
	end
	
	ItFunction("SHOULD take the tallest mounted layer", function()
		-- upvalues: setup (copy), nodeOf (copy), ExpectFunction (upval), PlaceholderWrapperModule (upval)
		local SetupResult = setup()
		local Tall = nodeOf(SetupResult, "Tall")
		local Short = nodeOf(SetupResult, "Short")
		local IsPlaceholder = false
		local MountRealDuringPlaceholder = nil
		ExpectFunction(SetupResult.createChild(PlaceholderWrapperModule.definition, function()
			-- upvalues: Tall (copy), Short (copy), IsPlaceholder (copy), MountRealDuringPlaceholder (copy)
			return {
				real = Tall,
				placeholder = Short,
				isPlaceholder = IsPlaceholder,
				mountRealDuringPlaceholder = MountRealDuringPlaceholder
			}
		end)().estimatedListHeight(false)).toBe(100)
		local IsPlaceholder1 = true
		local MountRealDuringPlaceholder1 = nil
		local v1 = SetupResult.createChild(PlaceholderWrapperModule.definition, function()
			-- upvalues: Tall (copy), Short (copy), IsPlaceholder1 (copy), MountRealDuringPlaceholder1 (copy)
			return {
				real = Tall,
				placeholder = Short,
				isPlaceholder = IsPlaceholder1,
				mountRealDuringPlaceholder = MountRealDuringPlaceholder1
			}
		end)()
		v1.onRealCommitted()
		ExpectFunction(v1.estimatedListHeight(false)).toBe(60)
		local IsPlaceholder2 = true
		local MountRealDuringPlaceholder2 = true
		local v2 = SetupResult.createChild(PlaceholderWrapperModule.definition, function()
			-- upvalues: Tall (copy), Short (copy), IsPlaceholder2 (copy), MountRealDuringPlaceholder2 (copy)
			return {
				real = Tall,
				placeholder = Short,
				isPlaceholder = IsPlaceholder2,
				mountRealDuringPlaceholder = MountRealDuringPlaceholder2
			}
		end)()
		v2.onRealCommitted()
		ExpectFunction(v2.estimatedListHeight(false)).toBe(100)
	end)
	ItFunction("SHOULD be unknown when a mounted layer derives none, and ignore a layer with no node", function()
		-- upvalues: setup (copy), nodeOf (copy), ExpectFunction (upval), PlaceholderWrapperModule (upval)
		local SetupResult = setup()
		local Tall = nodeOf(SetupResult, "Tall")
		local Unknown = nodeOf(SetupResult, "Unknown")
		local IsPlaceholder = false
		local MountRealDuringPlaceholder = nil
		ExpectFunction(SetupResult.createChild(PlaceholderWrapperModule.definition, function()
			-- upvalues: Unknown (copy), Tall (copy), IsPlaceholder (copy), MountRealDuringPlaceholder (copy)
			return {
				real = Unknown,
				placeholder = Tall,
				isPlaceholder = IsPlaceholder,
				mountRealDuringPlaceholder = MountRealDuringPlaceholder
			}
		end)().estimatedListHeight(false)).toBeNil()
		local Placeholder = nil
		local IsPlaceholder1 = false
		local MountRealDuringPlaceholder1 = nil
		ExpectFunction(SetupResult.createChild(PlaceholderWrapperModule.definition, function()
			-- upvalues: Tall (copy), Placeholder (copy), IsPlaceholder1 (copy), MountRealDuringPlaceholder1 (copy)
			return {
				real = Tall,
				placeholder = Placeholder,
				isPlaceholder = IsPlaceholder1,
				mountRealDuringPlaceholder = MountRealDuringPlaceholder1
			}
		end)().estimatedListHeight(false)).toBe(100)
	end)
	ItFunction("SHOULD use the layers that have a node: a mounted placeholder with none leaves real's estimate", function()
		-- upvalues: setup (copy), nodeOf (copy), PlaceholderWrapperModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local Tall = nodeOf(SetupResult, "Tall")
		local Placeholder = nil
		local IsPlaceholder = true
		local MountRealDuringPlaceholder = true
		local v1 = SetupResult.createChild(PlaceholderWrapperModule.definition, function()
			-- upvalues: Tall (copy), Placeholder (copy), IsPlaceholder (copy), MountRealDuringPlaceholder (copy)
			return {
				real = Tall,
				placeholder = Placeholder,
				isPlaceholder = IsPlaceholder,
				mountRealDuringPlaceholder = MountRealDuringPlaceholder
			}
		end)()
		v1.onRealCommitted()
		ExpectFunction(v1.isPlaceholderMounted(false)).toBe(true)
		ExpectFunction(v1.estimatedListHeight(false)).toBe(100)
		local Real = nil
		local Placeholder1 = nil
		local IsPlaceholder1 = false
		local MountRealDuringPlaceholder1 = nil
		ExpectFunction(SetupResult.createChild(PlaceholderWrapperModule.definition, function()
			-- upvalues: Real (copy), Placeholder1 (copy), IsPlaceholder1 (copy), MountRealDuringPlaceholder1 (copy)
			return {
				real = Real,
				placeholder = Placeholder1,
				isPlaceholder = IsPlaceholder1,
				mountRealDuringPlaceholder = MountRealDuringPlaceholder1
			}
		end)().estimatedListHeight(false)).toBeNil()
	end)
	ItFunction("SHOULD be unknown when the wrapped node fills a View slot", function()
		-- upvalues: setup (copy), nodeOf (copy), ExpectFunction (upval), PlaceholderWrapperModule (upval)
		local SetupResult = setup()
		local Slotted = nodeOf(SetupResult, "Slotted")
		local Slotted1 = nodeOf(SetupResult, "Slotted", true)
		local Placeholder = nil
		local IsPlaceholder = false
		local MountRealDuringPlaceholder = nil
		ExpectFunction(SetupResult.createChild(PlaceholderWrapperModule.definition, function()
			-- upvalues: Slotted (copy), Placeholder (copy), IsPlaceholder (copy), MountRealDuringPlaceholder (copy)
			return {
				real = Slotted,
				placeholder = Placeholder,
				isPlaceholder = IsPlaceholder,
				mountRealDuringPlaceholder = MountRealDuringPlaceholder
			}
		end)().estimatedListHeight(false)).toBe(100)
		local Placeholder1 = nil
		local IsPlaceholder1 = false
		local MountRealDuringPlaceholder1 = nil
		ExpectFunction(SetupResult.createChild(PlaceholderWrapperModule.definition, function()
			-- upvalues: Slotted1 (copy), Placeholder1 (copy), IsPlaceholder1 (copy), MountRealDuringPlaceholder1 (copy)
			return {
				real = Slotted1,
				placeholder = Placeholder1,
				isPlaceholder = IsPlaceholder1,
				mountRealDuringPlaceholder = MountRealDuringPlaceholder1
			}
		end)().estimatedListHeight(false)).toBeNil()
	end)
end)
DescribeFunction("PlaceholderWrapper default focus", function()
	-- upvalues: GetSduiNodeDefinitionsModule (copy), InputsMappingFunction (copy), ChildNodeFunction (copy), SignalsModule (copy), ItFunction (copy), Callback1 (copy), CreateViewModelParentModule (copy), Callback (ref), PlaceholderWrapperModule (copy), ExpectFunction (copy)
	local t = {}
	
	local function _(Name)
		-- upvalues: GetSduiNodeDefinitionsModule (upval), InputsMappingFunction (upval), t (copy)
		GetSduiNodeDefinitionsModule().register(Name, function()
			-- upvalues: InputsMappingFunction (upval), Name (copy), t (upval)
			return {
				mapping = InputsMappingFunction({
					component = {
						name = Name,
						viewModel = function(p1)
							-- upvalues: t (upval), Name (upval)
							p1.defaultFocus({ self = true })
							local t = {}
							t[Name] = t
							
							return t
						end
					},
					renderedInputs = function()
						return {}
					end
				})
			}
		end)
	end
	
	local function nodeOf(p1, ComponentType)
		-- upvalues: ChildNodeFunction (upval), SignalsModule (upval)
		return (ChildNodeFunction(p1, (SignalsModule.createSignal({
			config = {
				componentType = ComponentType,
				props = {},
				analyticsContext = {}
			},
			sduiContext = {
				appPage = "Home",
				dependencies = {
					logger = { reportError = function() end }
				}
			},
			debugName = ComponentType
		})))(false))
	end
	
	ItFunction("SHOULD hand default focus to the real layer, then to the placeholder once it replaces it", function()
		-- upvalues: Callback1 (upval), GetSduiNodeDefinitionsModule (upval), InputsMappingFunction (upval), t (copy), CreateViewModelParentModule (upval), Callback (upval), nodeOf (copy), SignalsModule (upval), PlaceholderWrapperModule (upval), ExpectFunction (upval)
		Callback1()
		local Name = "RealFocus"
		GetSduiNodeDefinitionsModule().register("RealFocus", function()
			-- upvalues: InputsMappingFunction (upval), Name (copy), t (upval)
			return {
				mapping = InputsMappingFunction({
					component = {
						name = Name,
						viewModel = function(p1)
							-- upvalues: t (upval), Name (upval)
							p1.defaultFocus({ self = true })
							local t = {}
							t[Name] = t
							
							return t
						end
					},
					renderedInputs = function()
						return {}
					end
				})
			}
		end)
		local Name1 = "PlaceholderFocus"
		GetSduiNodeDefinitionsModule().register("PlaceholderFocus", function()
			-- upvalues: InputsMappingFunction (upval), Name1 (copy), t (upval)
			return {
				mapping = InputsMappingFunction({
					component = {
						name = Name1,
						viewModel = function(p1)
							-- upvalues: t (upval), Name1 (upval)
							p1.defaultFocus({ self = true })
							local t = {}
							t[Name1] = t
							
							return t
						end
					},
					renderedInputs = function()
						return {}
					end
				})
			}
		end)
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({
			rootKey = "app",
			defaultFocusRef = function() end
		})
		Callback = ViewModelParentModule2
		local RealFocus = nodeOf(ViewModelParentModule, "RealFocus")
		local PlaceholderFocus = nodeOf(ViewModelParentModule, "PlaceholderFocus")
		local Signal, Signal2 = SignalsModule.createSignal(false)
		local v1 = ViewModelParentModule.createChild(PlaceholderWrapperModule.definition, function(p1)
			-- upvalues: RealFocus (copy), PlaceholderFocus (copy), Signal (copy)
			return {
				real = RealFocus,
				placeholder = PlaceholderFocus,
				isPlaceholder = Signal(p1)
			}
		end)()
		ViewModelParentModule.defaultFocus({
			target = function()
				-- upvalues: v1 (copy)
				return v1
			end
		})
		ExpectFunction(ViewModelParentModule.defaultFocusTarget(false)).toBe(t.RealFocus)
		Signal2(true)
		v1.onRealCommitted()
		ExpectFunction(ViewModelParentModule.defaultFocusTarget(false)).toBe(t.PlaceholderFocus)
	end)
end)