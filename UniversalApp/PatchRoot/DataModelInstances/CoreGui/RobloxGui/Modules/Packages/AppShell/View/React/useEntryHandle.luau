local TypedReactModule = require(script:FindFirstAncestor("AppShell").Parent.TypedReact.TypedReact)

return function(p1, p2, p3)
	-- upvalues: TypedReactModule (copy)
	local IsSheet = p3.sheet == true
	local ScrollingFrame = p3.scrollingFrame
	local ContentInset = p3.contentInset
	local ChromeLayout = p3.chromeLayout
	local GetLoadingHost = p3.getLoadingHost
	local ContentBleedTop = p3.contentBleedTop or 0
	
	return TypedReactModule.useMemo(function()
		-- upvalues: p2 (copy), IsSheet (copy), p1 (copy), ScrollingFrame (copy), ContentInset (copy), ChromeLayout (copy), ContentBleedTop (copy), GetLoadingHost (copy)
		local Key = p2.key
		local Name = p2.name
		
		return table.freeze({
			key = Key,
			name = Name,
			kind = p2.kind,
			element = p2.element,
			routeParameters = p2.routeParameters,
			scope = p2.scope,
			openedAt = p2.openedAt,
			openCause = p2.openCause,
			sheet = IsSheet,
			isView = p1.shell.navigationStructure.lookup(false).viewContainers[Name] ~= nil,
			scrollingFrame = ScrollingFrame,
			contentInset = ContentInset,
			chromeLayout = ChromeLayout,
			contentBleedTop = ContentBleedTop,
			getLoadingHost = GetLoadingHost,
			setScrollSource = function(Key1)
				-- upvalues: p1 (upval), Key (copy)
				return p1.setScrollSource(Key, Key1)
			end,
			setRetapTarget = function(p4)
				-- upvalues: p1 (upval), Key (copy)
				return p1.shell.state.setRetapTarget(Key, p4)
			end,
			setBackHandler = function(p4)
				-- upvalues: p1 (upval), Key (copy)
				return p1.shell.state.setBackHandler(Key, p4)
			end,
			reportSettled = function()
				-- upvalues: p1 (upval), Key (copy)
				p1.shell.reportSettled(Key)
			end,
			presentation = p1.presentationOf(Name, p2.element),
			viewModel = p1.shell.state.viewModelOf(Key)
		})
	end, {
		p1, p2, IsSheet, ScrollingFrame, ContentInset, ChromeLayout, ContentBleedTop,
		GetLoadingHost
	})
end