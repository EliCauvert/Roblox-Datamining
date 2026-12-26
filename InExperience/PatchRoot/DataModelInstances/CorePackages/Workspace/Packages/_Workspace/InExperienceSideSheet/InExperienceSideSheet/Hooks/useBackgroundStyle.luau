-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Parent = InExperienceSideSheet.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local GetSideSheetConfigStoreModule = require(InExperienceSideSheet.Stores.GetSideSheetConfigStore)
local UseTokensFunction = FoundationModule.Hooks.useTokens

local function getBackgroundTransparency(p1)
	-- upvalues: GetSideSheetConfigStoreModule (copy)
	return GetSideSheetConfigStoreModule(p1).getBackgroundTransparency(p1)
end

return function()
	-- upvalues: UseTokensFunction (copy), SignalsReactModule (copy), getBackgroundTransparency (copy), ReactModule (copy)
	local UseTokensResult = UseTokensFunction()
	local UseSignalBindingResult = SignalsReactModule.useSignalBinding(getBackgroundTransparency)
	
	return (ReactModule.useMemo(function()
		-- upvalues: UseSignalBindingResult (copy), UseTokensResult (copy)
		return UseSignalBindingResult:map(function(Transparency)
			-- upvalues: UseTokensResult (upval)
			return {
				Color3 = UseTokensResult.Color.OverMedia.OverMedia_0.Color3,
				Transparency = Transparency
			}
		end)
	end, { UseTokensResult.Color.OverMedia.OverMedia_0.Color3 }))
end