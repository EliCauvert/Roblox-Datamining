local _ = script:FindFirstAncestor("AppChrome").Parent
local BackVisibilityModule = require(script.Parent.backVisibility)
local HeaderActionsModule = require(script.Parent.headerActions)
local RouteChromeModule = require(script.Parent.routeChrome)
local Frozen = table.freeze({
	visible = false,
	hasThemeArt = false,
	titleAlignment = "leading",
	leadingAction = "none",
	backTarget = "app",
	composition = "discovery",
	actions = {},
	declaredActions = {},
	trailing = {}
})

local function _(p1, p2)
	local GetResult = if p2 then p1.get(p2.name) else nil
	
	return if GetResult then GetResult.options.header else nil
end

local _ = function(p1, p2): boolean
	-- upvalues: RouteChromeModule (copy)
	local RouteChromeModuleResult = RouteChromeModule(p1, p2)
	
	return RouteChromeModuleResult == nil or RouteChromeModuleResult.hasHeaderBar ~= false
end

local function declaredTitleKey(p1, _)
	return if p1 then p1.titleKey else nil
end

return function(p1, p2)
	-- upvalues: declaredTitleKey (copy), RouteChromeModule (copy), Frozen (copy), BackVisibilityModule (copy), HeaderActionsModule (copy)
	local Entries = p1.entries
	local TitleKeyOf = p1.titleKeyOf or declaredTitleKey
	local v1 = nil
	
	for _, entry in Entries do
		if entry.key == p1.active then
			v1 = entry
		end
	end
	if v1 ~= nil then
		local Registry = p1.registry
		local GetResult = if v1 then Registry.get(v1.name) else nil
		
		if (if GetResult then GetResult.options.header else nil) ~= nil then
			local RouteChromeModuleResult = RouteChromeModule(p1.registry, v1)
			
			if RouteChromeModuleResult == nil or RouteChromeModuleResult.hasHeaderBar ~= false then
				local HeaderEntry = p1.headerEntry
				local Registry1 = p1.registry
				local HeaderEntry1 = HeaderEntry or v1
				local GetResult1 = if HeaderEntry1 then Registry1.get(HeaderEntry1.name) else nil
				local Header = (if GetResult1 then GetResult1.options.header else nil) or {}
				local GetResult2 = p1.registry.get(v1.name)
				local Layout = if GetResult2 and GetResult2.kind ~= "transient" then GetResult2.options.layout else nil
				local Header1 = nil
				
				if HeaderEntry then
					Header1 = Header
				else
					local Registry2 = p1.registry
					local Entry = Entries[1]
					local GetResult3 = if Entry then Registry2.get(Entry.name) else nil
					Header1 = if GetResult3 then GetResult3.options.header else nil
				end
				local Header2 = nil
				if p1.leadingFrom then
					local Registry3 = p1.registry
					local LeadingFrom = p1.leadingFrom
					local GetResult4 = if LeadingFrom then Registry3.get(LeadingFrom.name) else nil
					Header2 = (if GetResult4 then GetResult4.options.header else nil) or Header
				else
					Header2 = Header
				end
				local LeadingAction = Header2.leadingAction or "none"
				local Inverted: boolean = LeadingAction == "back" and not BackVisibilityModule.canGoBack(p1, v1, p2) or LeadingAction == "navigationDrawer" and p1.isNavigationDrawerAvailable ~= true
				
				if p1.isWindow == true and v1.key == Entries[1].key then
					LeadingAction = "close"
				elseif Inverted then
					LeadingAction = "none"
				end
				local Key = (HeaderEntry or v1).key
				local ViewModelOfResult = if p1.viewModelOf then p1.viewModelOf(Key) else nil
				local Header3 = nil
				
				if HeaderEntry then
					local Registry4 = p1.registry
					local GetResult5 = if v1 then Registry4.get(v1.name) else nil
					Header3 = if GetResult5 then GetResult5.options.header else nil
				else
					Header3 = nil
				end
				local HeaderActionsModuleResult, HeaderActionsModuleResult2, HeaderActionsModuleResult3 = HeaderActionsModule(p1, Header, Key, ViewModelOfResult, p2, Header3)
				local HeaderTitle = if ViewModelOfResult then ViewModelOfResult.headerTitle else nil
				
				return {
					visible = true,
					entryKey = v1.key,
					entryName = v1.name,
					headerKey = (HeaderEntry or v1).key,
					headerRouteName = (HeaderEntry or v1).name,
					titleText = if HeaderTitle then HeaderTitle(p2) else nil,
					titleKey = TitleKeyOf(Header, p2) or TitleKeyOf(Header1, p2),
					titleWidget = Header.titleWidget,
					hasThemeArt = Header.hasThemeArt == true,
					titleAlignment = Header.titleAlignment or (if LeadingAction == "none" then "leading" else "center"),
					leadingAction = LeadingAction,
					backTarget = BackVisibilityModule.backTarget(p1),
					composition = Layout and Layout.composition or "discovery",
					actions = HeaderActionsModuleResult,
					declaredActions = HeaderActionsModuleResult3,
					trailing = HeaderActionsModuleResult2
				}
			end
		end
	end
	return Frozen
end