return {
	isFocused = function(): boolean
		return true
	end,
	addListener = function()
		return { remove = function() end }
	end,
	getParam = function(_, p1)
		return p1
	end,
	setParams = function() end
}