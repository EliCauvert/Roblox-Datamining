-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local ReactModule = require(Parent.React)
local _ = require(Parent.AppCommonLib)
local AppPageShellModule = require(Parent.AppPageShell)
local _ = require(Parent.SduiCoreSystem)
local _ = require(SduiSharedUtilities.SduiIntegrationTypes)
local UseComponentConfigModule = require(SduiSharedUtilities.hooks.useComponentConfig)
local UseSduiPageListContentModule = require(SduiSharedUtilities.hooks.useSduiPageListContent)
local T = {}

return function(p1)
	-- upvalues: UseComponentConfigModule (copy), ReactModule (copy), T (copy), UseSduiPageListContentModule (copy), AppPageShellModule (copy)
	local ConfigKey = p1.configKey
	local UseComponentConfigModuleResult = UseComponentConfigModule(ConfigKey, p1.contentIdentifier)
	local UseRefResult = ReactModule.useRef(nil)
	
	if UseRefResult.current == nil and UseComponentConfigModuleResult ~= nil then
		UseRefResult.current = p1.listContent ~= nil and p1.listContent
	end
	local Current = UseRefResult.current
	local Entry = if Current == nil then T[ConfigKey] else Current
	local UseSduiPageListContentModuleResult = UseSduiPageListContentModule({
		listContent = if type(Entry) == "table" then Entry else nil,
		rootConfig = UseComponentConfigModuleResult,
		configKey = ConfigKey,
		sduiContext = p1.sduiContext,
		localAnalyticsData = p1.localAnalyticsData,
		refreshSignal = p1.refreshSignal,
		defaultFocusRef = p1.defaultFocusRef
	})
	
	if Current ~= nil then
		T[ConfigKey] = UseSduiPageListContentModuleResult ~= nil and type(Current) == "table" and Current
	end
	local PageProps = p1.pageProps
	
	if UseSduiPageListContentModuleResult ~= nil then
		PageProps = table.clone(PageProps)
		PageProps.contentConfig = UseSduiPageListContentModuleResult
	end
	local Element = ReactModule.createElement(AppPageShellModule.Page, PageProps)
	
	return ReactModule.createElement(ReactModule.Fragment, nil, if UseSduiPageListContentModuleResult == nil then { Scroll = Element } else { List = Element })
end