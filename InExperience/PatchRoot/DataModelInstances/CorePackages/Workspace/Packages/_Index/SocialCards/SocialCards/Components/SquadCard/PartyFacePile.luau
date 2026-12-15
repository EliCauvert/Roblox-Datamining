local Parent = script:FindFirstAncestor("SocialCards").Parent
local FoundationModule = require(Parent.Foundation)
local GetStandardSizeAvatarHeadShotRbxthumbFunction = require(Parent.UserLib).Utils.getStandardSizeAvatarHeadShotRbxthumb
local ImagePile = require(Parent.AppBlox).ImagePile
local ReactModule = require(Parent.React)
local UseTokensFunction = FoundationModule.Hooks.useTokens

return function(p1)
	-- upvalues: UseTokensFunction (copy), ReactModule (copy), GetStandardSizeAvatarHeadShotRbxthumbFunction (copy), FoundationModule (copy), ImagePile (copy)
	local UseTokensResult = UseTokensFunction()
	
	return ReactModule.createElement(FoundationModule.View, { tag = "auto-xy", LayoutOrder = p1.layoutOrder }, {
		Pile = ReactModule.createElement(ImagePile, {
			images = ReactModule.useMemo(function()
				-- upvalues: p1 (copy), GetStandardSizeAvatarHeadShotRbxthumbFunction (upval), UseTokensResult (copy)
				local List = {}
				
				for _, userId in p1.userIds do
					table.insert(List, {
						Image = GetStandardSizeAvatarHeadShotRbxthumbFunction((tostring(userId))),
						BackgroundColor3 = UseTokensResult.Color.Surface.Surface_200.Color3:lerp(UseTokensResult.Color.ActionStandard.Background.Color3, 1 - UseTokensResult.Color.ActionStandard.Background.Transparency)
					})
				end
				return List
			end, { table.concat(p1.userIds, ","), UseTokensResult }),
			imageBorderColor = if UseTokensResult.Config.Theme.IsUIBlox == "true" then UseTokensResult.Color.Shift.Shift_200.Color3 else UseTokensResult.Color.Surface.Surface_200.Color3
		})
	})
end