local TransientRoutesModule = require(script.Parent.transientRoutes)

local function freezeDeclarations(Tbl)
	-- upvalues: freezeDeclarations (copy)
	if table.isfrozen(Tbl) then return end
	for _, value in Tbl do
		if type(value) == "table" then
			freezeDeclarations(value)
		end
	end
	table.freeze(Tbl)
end

return table.freeze({
	page = function(Name, p1, Load, Preload, ViewModel)
		-- upvalues: freezeDeclarations (copy)
		local P1 = p1 or {}
		freezeDeclarations(P1)
		
		return table.freeze({
			kind = "page",
			name = Name,
			load = Load,
			preload = Preload,
			viewModel = ViewModel,
			options = P1
		})
	end,
	transient = function(Name, p1, Load, Preload, ViewModel)
		-- upvalues: freezeDeclarations (copy)
		local P6 = p1 or {}
		freezeDeclarations(P6)
		assert(P6.sheet == nil or P6.dialog == nil, `AppLayouts.transient: {Name} declares both sheet and dialog; a transient is one element`)
		assert(P6.companion == nil or P6.sheet == nil and (P6.dialog == nil and P6.isDismissible == nil) and P6.promotesTo == nil, `AppLayouts.transient: {Name} declares companion with sheet, dialog, dismissible or promotesTo; a companion is its own element`)
		assert(P6.drawer == nil or P6.sheet == nil and (P6.dialog == nil and (P6.companion == nil and (P6.isDismissible == nil and P6.promotesTo == nil))) and P6.isAppWide == true, `AppLayouts.transient: {Name} declares drawer with sheet, dialog, companion, dismissible or promotesTo, or without isAppWide = true; a drawer is its own, app-wide element`)
		assert(P6.spotlight == nil or P6.sheet == nil and (P6.dialog == nil and (P6.companion == nil and (P6.drawer == nil and P6.isDismissible == nil))) and P6.promotesTo == nil, `AppLayouts.transient: {Name} declares spotlight with sheet, dialog, companion, drawer, dismissible or promotesTo; a spotlight is its own element`)
		local Sheet: string = if P6.spotlight == nil then if P6.drawer == nil then if P6.companion == nil then if P6.dialog == nil then "sheet" else "dialog" else "companion" else "drawer" else "spotlight"
		assert(P6.isDismissible ~= false or Sheet == "dialog", `AppLayouts.transient: {Name} sets isDismissible = false on a sheet; Foundation Sheet is always dismissible, use a dialog`)
		assert(P6.promotesTo == nil or Sheet == "sheet", `AppLayouts.transient: {Name} sets promotesTo on a dialog; only a sheet is promoted`)
		
		return table.freeze({
			kind = "transient",
			name = Name,
			element = Sheet,
			load = Load,
			preload = Preload,
			viewModel = ViewModel,
			options = P6
		})
	end,
	root = function(p1)
		-- upvalues: TransientRoutesModule (copy)
		local t = {}
		local DataDialogRoutes = {}
		
		local function _(p2)
			-- upvalues: t (copy), DataDialogRoutes (copy)
			assert(t[p2] == nil and DataDialogRoutes[p2] == nil, `AppLayouts.root: duplicate route {p2}`)
		end
		
		local List = {}
		local config = { sheet = {}, dialog = {} }
		local List1 = {}
		
		local _ = function(p2)
			-- upvalues: t (copy), DataDialogRoutes (copy), List1 (copy)
			local Name = p2.name
			assert(t[Name] == nil and DataDialogRoutes[Name] == nil, `AppLayouts.root: duplicate route {Name}`)
			DataDialogRoutes[p2.name] = p2
			table.insert(List1, p2)
		end
		
		for _, page in p1.pages do
			assert(page.kind == "page", `AppLayouts.root: {page.name} is a {page.kind}, listed under pages`)
			local Name = page.name
			assert(t[Name] == nil and DataDialogRoutes[Name] == nil, `AppLayouts.root: duplicate route {Name}`)
			t[page.name] = page
			table.insert(List, page)
			config.sheet[page.name] = TransientRoutesModule.pageAs(page, "sheet")
			config.dialog[page.name] = TransientRoutesModule.pageAs(page, "dialog")
		end
		local Drawer = nil
		local Transients = p1.transients or {}
		for _, transient in Transients do
			assert(transient.kind == "transient", `AppLayouts.root: {transient.name} is a {transient.kind}, listed under transients`)
			local Name = transient.name
			assert(t[Name] == nil and DataDialogRoutes[Name] == nil, `AppLayouts.root: duplicate route {Name}`)
			DataDialogRoutes[transient.name] = transient
			table.insert(List1, transient)
			
			if transient.element == "drawer" then
				assert(Drawer == nil, `AppLayouts.root: {transient.name} is a second drawer route; one drawer route per app`)
				Drawer = transient
			end
		end
		local DATADIALOG = TransientRoutesModule.DATA_DIALOG
		assert(t[DATADIALOG] == nil and DataDialogRoutes[DATADIALOG] == nil, `AppLayouts.root: duplicate route {DATADIALOG}`)
		DataDialogRoutes[TransientRoutesModule.DATA_DIALOG] = TransientRoutesModule.dataDialogRoute
		
		local _ = function(p2, p3)
			local Parent = p2.options.parent
			
			if Parent == nil or typeof(Parent) == "string" then
				return Parent
			else
				local v1 = if p3 then p3[Parent.parameter] else nil
				
				return if typeof(v1) == "string" and Parent.routes[v1] ~= nil then Parent.routes[v1] else Parent.default
			end
		end
		
		local function ancestorsOf(Name, p2)
			-- upvalues: t (copy)
			local List = {}
			local Entry = t[Name]
			local Value = nil
			
			if Entry then
				local Parent = Entry.options.parent
				
				if Parent == nil or typeof(Parent) == "string" then
					Value = Parent
				else
					local v1 = if p2 then p2[Parent.parameter] else nil
					Value = if typeof(v1) == "string" and Parent.routes[v1] ~= nil then Parent.routes[v1] else Parent.default
				end
			else
				Value = nil
			end
			while Value ~= nil do
				assert(not table.find(List, Value) and Value ~= Name, `AppLayouts.root: {Name}'s parents form a cycle`)
				table.insert(List, 1, Value)
				local Entry1 = t[Value]
				assert(Entry1 ~= nil, `AppLayouts.root: parent {Value} of {Name} is not a page route`)
				local Parent = Entry1.options.parent
				Value = if Parent == nil or typeof(Parent) == "string" then Parent else Parent.default
			end
			return List
		end
		
		for _, value in List do
			local Parent = value.options.parent
			local NoParent = Parent == nil
			
			if not NoParent then
				ancestorsOf(value.name)
				NoParent = typeof(Parent) == "string"
			end
			if not NoParent then
				for route in Parent.routes do
					ancestorsOf(value.name, { [Parent.parameter] = route })
				end
			end
		end
		return table.freeze({
			pages = table.freeze(List),
			transients = table.freeze(List1),
			drawer = Drawer,
			get = function(p3)
				-- upvalues: t (copy)
				return t[p3]
			end,
			getTransient = function(p3, p4)
				-- upvalues: DataDialogRoutes (copy), config (copy)
				local DataDialogRoute = DataDialogRoutes[p3]
				
				if DataDialogRoute == nil and p4 ~= nil then
					local Entry = config[p4]
					
					return if Entry then Entry[p3] else nil
				else
					return DataDialogRoute
				end
			end,
			ancestorsOf = ancestorsOf
		})
	end
})