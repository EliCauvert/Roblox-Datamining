local Parent = script:FindFirstAncestor("AppShellDev").Parent.Parent
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local CreateNavigationStructureModule = require(Parent.AppShell.createNavigationStructure)
local RegistryIndexOfModule = require(Parent.AppShell.registryIndexOf)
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

return function(p1)
	-- upvalues: AppLayoutsModule (copy), CreateNavigationStructureModule (copy), RegistryIndexOfModule (copy), Identity (copy)
	local List = {}
	local t = {}
	local Pages = p1.pages or {}
	for _, page in Pages do
		t[page.name] = true
		table.insert(List, page)
	end
	local function _(Key)
		-- upvalues: t (copy), List (copy), AppLayoutsModule (upval), p1 (copy)
		if not t[Key] then
			t[Key] = true
			table.insert(List, AppLayoutsModule.page(Key, (p1.pageOptions or {})[Key]))
		end
	end
	
	local Bar = {}
	local Bar1 = p1.bar or {}
	for _, value1 in Bar1 do
		local Route = if type(value1) == "string" then value1 else value1.route
		
		if not t[Route] then
			t[Route] = true
			table.insert(List, AppLayoutsModule.page(Route, (p1.pageOptions or {})[Route]))
		end
		table.insert(Bar, {
			id = if type(value1) == "table" and value1.id then value1.id else Route,
			route = Route,
			labelKey = if type(value1) == "table" and value1.labelKey then value1.labelKey else Route,
			icon = if type(value1) == "table" and value1.icon then value1.icon else "House",
			retap = if type(value1) == "table" then value1.retap else nil,
			secondary = if type(value1) == "table" then value1.secondary else nil
		})
	end
	local Containers = {}
	local Containers1 = p1.containers or {}
	for i1, value2 in Containers1 do
		if not t[i1] then
			t[i1] = true
			table.insert(List, AppLayoutsModule.page(i1, (p1.pageOptions or {})[i1]))
		end
		local Subtabs = {}
		
		for _, view in value2.views do
			local Route = if type(view) == "string" then view else view.route
			
			if not t[Route] then
				t[Route] = true
				table.insert(List, AppLayoutsModule.page(Route, (p1.pageOptions or {})[Route]))
			end
			table.insert(Subtabs, {
				id = if type(view) == "table" and view.id then view.id else Route,
				route = Route,
				labelKey = if type(view) == "table" and view.labelKey then view.labelKey else Route,
				navigationTti = if type(view) == "table" then view.navigationTti else nil
			})
		end
		Containers[i1] = {
			subtabs = Subtabs,
			initial = value2.initial or Subtabs[1].route
		}
	end
	local Roles = {}
	local Contextual = p1.contextual or {}
	for _, value3 in Contextual do
		if not t[value3] then
			t[value3] = true
			table.insert(List, AppLayoutsModule.page(value3, (p1.pageOptions or {})[value3]))
		end
		Roles[value3] = { contextual = true }
	end
	local Support = p1.support or {}
	for _, value4 in Support do
		if not t[value4] then
			t[value4] = true
			table.insert(List, AppLayoutsModule.page(value4, (p1.pageOptions or {})[value4]))
		end
		Roles[value4] = { region = "support" }
	end
	if p1.defaultSupport ~= nil then
		local DefaultSupport = p1.defaultSupport
		
		if not t[DefaultSupport] then
			t[DefaultSupport] = true
			table.insert(List, AppLayoutsModule.page(DefaultSupport, (p1.pageOptions or {})[DefaultSupport]))
		end
		Roles[p1.defaultSupport] = { region = "support" }
	end
	local Roles1 = p1.roles or {}
	for i, value in Roles1 do
		if not t[i] then
			t[i] = true
			table.insert(List, AppLayoutsModule.page(i, (p1.pageOptions or {})[i]))
		end
		Roles[i] = value
	end
	local Defaults = {
		version = 1,
		initial = p1.initial or (if Bar[1] then Bar[1].route else ""),
		bar = Bar,
		containers = Containers,
		routes = Roles,
		defaultSupport = p1.defaultSupport
	}
	local RootResult = AppLayoutsModule.root({ pages = List, transients = p1.transients })
	local v1 = nil
	local NavigationStructureModule = CreateNavigationStructureModule({
		defaults = Defaults,
		index = RegistryIndexOfModule(RootResult, Defaults),
		cache = {
			read = function()
				-- upvalues: v1 (ref)
				return v1
			end,
			write = function(p2)
				-- upvalues: v1 (ref)
				v1 = p2
			end,
			clear = function()
				-- upvalues: v1 (ref)
				v1 = nil
			end,
			dispose = function() end
		},
		identity = Identity,
		report = function(_) end
	})
	
	return {
		registry = RootResult,
		structure = Defaults,
		store = NavigationStructureModule,
		roles = Roles,
		initialRoute = function()
			-- upvalues: NavigationStructureModule (copy)
			return NavigationStructureModule.structure(false).initial
		end
	}
end