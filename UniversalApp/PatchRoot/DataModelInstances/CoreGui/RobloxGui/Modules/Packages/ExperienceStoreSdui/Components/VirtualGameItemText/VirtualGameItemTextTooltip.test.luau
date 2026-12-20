local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local WaitUntilModule = require(Parent.Dev.HostDev.waitUntil)
local VirtualGameItemTextModule = require(Components.VirtualGameItemText)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local ShellTestStructureModuleResult = ShellTestStructureModule({ bar = { "Home" } })
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy)
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
end)

local function fakeLabel(Idle)
	local List = {}
	
	local function _()
		-- upvalues: List (copy)
		return {
			Connect = function(_, Value)
				-- upvalues: List (upval)
				table.insert(List, Value)
				
				return {
					Disconnect = function()
						-- upvalues: List (upval), Value (copy)
						local FoundIndex: number? = table.find(List, Value)
						
						if FoundIndex ~= nil then
							table.remove(List, FoundIndex)
						end
					end
				}
			end
		}
	end
	
	local config = {
		GuiState = Idle,
		Destroying = {
			Connect = function(_, Value)
				-- upvalues: List (copy)
				table.insert(List, Value)
				
				return {
					Disconnect = function()
						-- upvalues: List (upval), Value (copy)
						local FoundIndex: number? = table.find(List, Value)
						
						if FoundIndex ~= nil then
							table.remove(List, FoundIndex)
						end
					end
				}
			end
		},
		AncestryChanged = {
			Connect = function(_, Value)
				-- upvalues: List (copy)
				table.insert(List, Value)
				
				return {
					Disconnect = function()
						-- upvalues: List (upval), Value (copy)
						local FoundIndex: number? = table.find(List, Value)
						
						if FoundIndex ~= nil then
							table.remove(List, FoundIndex)
						end
					end
				}
			end
		},
		GetPropertyChangedSignal = function(_, _)
			-- upvalues: List (copy)
			return {
				Connect = function(_, Value)
					-- upvalues: List (upval)
					table.insert(List, Value)
					
					return {
						Disconnect = function()
							-- upvalues: List (upval), Value (copy)
							local FoundIndex: number? = table.find(List, Value)
							
							if FoundIndex ~= nil then
								table.remove(List, FoundIndex)
							end
						end
					}
				end
			}
		end
	}
	
	return config, function(GuiState)
		-- upvalues: config (copy), List (copy)
		config.GuiState = GuiState
		
		for _, value in table.clone(List) do
			value()
		end
	end
end

local function mount()
	-- upvalues: Callback (copy), CreateAppShellModule (copy), ShellTestStructureModuleResult (copy), InstallTestEnvironmentModule (copy), CreateViewModelParentModule (copy), List (copy), VirtualGameItemTextModule (copy)
	local _, CallbackResult2 = Callback({ viewport = Vector2.new(800, 600) })
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	InstallTestEnvironmentModule({})
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ tethered = AppShellModule.tethered })
	table.insert(List, function()
		-- upvalues: ViewModelParentModule2 (copy), AppShellModule (copy), CallbackResult2 (copy)
		ViewModelParentModule2()
		AppShellModule.destroy()
		CallbackResult2.destroy()
	end)
	
	return (ViewModelParentModule.createChild(VirtualGameItemTextModule.definition, function()
		return {
			title = "Sword",
			priceText = "50",
			pendingReceiptsCountText = "5 Owned"
		}
	end)(false))
end

local function _(p1)
	-- upvalues: WaitUntilModule (copy)
	WaitUntilModule(function()
		-- upvalues: p1 (copy)
		local OwnedCountTooltipResult = p1.ownedCountTooltip(false)
		
		return OwnedCountTooltipResult ~= nil and OwnedCountTooltipResult.isOpen(false)
	end, "owned count tooltip open")
end

DescribeFunction("VirtualGameItemText owned count tooltip", function()
	-- upvalues: ItFunction (copy), mount (copy), fakeLabel (copy), ExpectFunction (copy), WaitUntilModule (copy)
	ItFunction("builds no Tooltip for a label that is never hovered", function()
		-- upvalues: mount (upval), fakeLabel (upval), ExpectFunction (upval)
		local MountResult = mount()
		MountResult.onOwnedCountAnchorRef((fakeLabel(Enum.GuiState.Idle)))
		ExpectFunction(MountResult.ownedCountTooltip(false)).toBeNil()
	end)
	ItFunction("opens the Tooltip on the label's first hover, which builds it", function()
		-- upvalues: mount (upval), fakeLabel (upval), WaitUntilModule (upval)
		local MountResult = mount()
		local FakeLabelResult, FakeLabelResult2 = fakeLabel(Enum.GuiState.Idle)
		MountResult.onOwnedCountAnchorRef(FakeLabelResult)
		FakeLabelResult2(Enum.GuiState.Hover)
		WaitUntilModule(function()
			-- upvalues: MountResult (copy)
			local OwnedCountTooltipResult = MountResult.ownedCountTooltip(false)
			
			return OwnedCountTooltipResult ~= nil and OwnedCountTooltipResult.isOpen(false)
		end, "owned count tooltip open")
	end)
	ItFunction("opens the Tooltip when the pointer is already over the label as it mounts", function()
		-- upvalues: mount (upval), fakeLabel (upval), WaitUntilModule (upval)
		local MountResult = mount()
		MountResult.onOwnedCountAnchorRef((fakeLabel(Enum.GuiState.Hover)))
		WaitUntilModule(function()
			-- upvalues: MountResult (copy)
			local OwnedCountTooltipResult = MountResult.ownedCountTooltip(false)
			
			return OwnedCountTooltipResult ~= nil and OwnedCountTooltipResult.isOpen(false)
		end, "owned count tooltip open")
	end)
end)