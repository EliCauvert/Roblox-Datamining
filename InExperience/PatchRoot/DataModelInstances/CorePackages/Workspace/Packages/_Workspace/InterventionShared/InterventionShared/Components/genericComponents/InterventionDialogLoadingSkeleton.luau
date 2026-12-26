-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script:FindFirstAncestor("InterventionShared").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local Radius = FoundationModule.Enums.Radius
local Skeleton = FoundationModule.Skeleton
local View = FoundationModule.View
local UseTokensFunction = FoundationModule.Hooks.useTokens

return ReactModule.memo(function()
	-- upvalues: UseTokensFunction (copy), ReactModule (copy), View (copy), Skeleton (copy), Radius (copy)
	local UseTokensResult = UseTokensFunction()
	
	return ReactModule.createElement(View, {
		tag = "col gap-medium size-full-0 auto-y margin-top-small",
		testId = "intervention-dialog-loading-skeleton"
	}, {
		Heading = ReactModule.createElement(Skeleton, {
			LayoutOrder = 1,
			Size = UDim2.new(0.6, 0, 0, UseTokensResult.Size.Size_1100),
			radius = Radius.Medium
		}),
		Body = ReactModule.createElement(Skeleton, {
			LayoutOrder = 2,
			Size = UDim2.new(1, 0, 0, UseTokensResult.Size.Size_3000),
			radius = Radius.Medium
		}),
		Actions = ReactModule.createElement(Skeleton, {
			LayoutOrder = 3,
			Size = UDim2.new(1, 0, 0, UseTokensResult.Size.Size_800),
			radius = Radius.Medium
		})
	})
end)