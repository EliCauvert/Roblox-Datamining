local Parent = script:FindFirstAncestor("Groups").Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)

return ReactModule.memo(function()
	-- upvalues: ReactModule (copy), FoundationModule (copy)
	return ReactModule.createElement(FoundationModule.View, {
		tag = "col align-x-center align-y-center",
		testId = "GroupPageFrame.ContentLoading",
		Size = UDim2.new(1, 0, 0, 240)
	}, {
		Spinner = ReactModule.createElement(FoundationModule.Loading)
	})
end)