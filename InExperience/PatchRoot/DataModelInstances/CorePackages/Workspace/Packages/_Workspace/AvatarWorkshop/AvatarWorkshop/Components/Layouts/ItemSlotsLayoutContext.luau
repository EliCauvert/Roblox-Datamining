return require(script:FindFirstAncestor("AvatarWorkshop").Parent.React).createContext({
	contentInsetTop = 0,
	isRowHidden = false,
	onContentScrolled = function() end,
	showRow = function() end
})