local Parent = script:FindFirstAncestor("SduiTemplatePreviewDev").Parent.Parent
local RuntimeHostModule = require(Parent.Host.RuntimeHost)
local InstallAppSduiModule = require(Parent.AppSdui.installAppSdui)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local CreateRequestInternalNetworkModule = require(Parent.RobloxAppHost.createRequestInternalNetwork)
local CreateRobloxAppHostModule = require(Parent.RobloxAppHost.createRobloxAppHost)
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)
local SignalsModule = require(Parent.Signals)
local StoryPageModule = require(script.Parent.StoryPage)
local TemplatePreviewModule = require(Parent.SduiTemplatePreview.Components.TemplatePreview)

return function(Callback: (any) -> ())
	-- upvalues: CreateRobloxAppHostModule (copy), CreateRequestInternalNetworkModule (copy), RuntimeHostModule (copy), Parent (copy), InstallAppSduiModule (copy), SignalsModule (copy), CreateViewModelParentModule (copy), StoryPageModule (copy), TemplatePreviewModule (copy), ConstantGetterModule (copy)
	local RobloxAppHostModule = CreateRobloxAppHostModule({
		fixtures = {},
		transport = CreateRequestInternalNetworkModule()
	})
	RuntimeHostModule.setRuntimeHost(RobloxAppHostModule)
	Callback(function()
		-- upvalues: RuntimeHostModule (upval), RobloxAppHostModule (copy)
		if RuntimeHostModule.peekRuntimeHost() == RobloxAppHostModule then
			RuntimeHostModule.setRuntimeHost(nil)
		end
	end)
	
	local function _()
		-- upvalues: Parent (upval)
		return require(Parent.AppSdui.View.React.registerAppSdui)
	end
	
	require(Parent.AppSdui.View.React.registerAppSdui)()
	InstallAppSduiModule()
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({
		page = StoryPageModule(SignalsModule.createComputed(function(p1)
			-- upvalues: Signal (copy)
			local SignalResult = Signal(p1)
			
			return if SignalResult == nil then 0 else SignalResult.canvasSize(p1).width or 0
		end), RobloxAppHostModule.clock)
	})
	Callback(ViewModelParentModule2)
	local v1 = ViewModelParentModule.createChild(TemplatePreviewModule.definition, ConstantGetterModule({}))(false)
	Signal2(v1)
	
	return v1
end