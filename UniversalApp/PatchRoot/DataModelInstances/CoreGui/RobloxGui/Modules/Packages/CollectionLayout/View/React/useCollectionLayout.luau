local Parent = script:FindFirstAncestor("CollectionLayout").Parent
local GetCompositionLayoutModule = require(Parent.AppComposition.getCompositionLayout)
local CollectionItemSizeModule = require(Parent.CollectionLayout.CollectionItemSize)
local GetVerticalGapModule = require(Parent.CollectionLayout.getVerticalGap)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SignalsReactModule = require(Parent.SignalsReact)
local UseTokensFunction = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact).useTokens

return function(p1, p2)
	-- upvalues: UseTokensFunction (copy), CollectionItemSizeModule (copy), GetCompositionLayoutModule (copy), SignalsReactModule (copy), TypedReactModule (copy), GetVerticalGapModule (copy)
	local UseTokensResult = UseTokensFunction()
	local P0 = p1 or CollectionItemSizeModule.Small
	local UseSignalBindingResult = SignalsReactModule.useSignalBinding(GetCompositionLayoutModule().getLayout)
	local UseSignalBindingResult1 = SignalsReactModule.useSignalBinding(p2.getItemsPerRow[P0])
	
	return TypedReactModule.useMemo(function()
		-- upvalues: TypedReactModule (upval), GetVerticalGapModule (upval), UseTokensResult (copy), UseSignalBindingResult (copy), UseSignalBindingResult1 (copy), p2 (copy)
		return {
			margin = UseSignalBindingResult:map(function(p3)
				return p3.margin
			end),
			gutter = UseSignalBindingResult:map(function(p3)
				return p3.gutter
			end),
			carouselPeek = UseSignalBindingResult:map(function(p3)
				return p3.carouselPeek
			end),
			verticalGap = TypedReactModule.createBinding(GetVerticalGapModule(UseTokensResult)),
			itemsPerRow = UseSignalBindingResult1,
			getContainerWidth = p2.getContainerWidth,
			getDesignSpaceContainerWidth = p2.getDesignSpaceContainerWidth
		}
	end, {
		UseSignalBindingResult,
		UseSignalBindingResult1,
		UseTokensResult,
		p2
	})
end