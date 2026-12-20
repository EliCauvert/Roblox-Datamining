local _ = script:FindFirstAncestor("PageRuntime").Parent

return function(p1)
	local ViewModel = p1.viewModel
	assert(ViewModel ~= nil, "useEntryViewModel: no route entry ViewModel (render the page in a route entry; tests: AppShellReactDev.testEntries)")
	
	return ViewModel
end