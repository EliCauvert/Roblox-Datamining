-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local ReactModule = require(Parent.React)
local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local UseNavigationFunction = require(Parent.Navigation).useNavigation
local OpenGameDetailsFunction = require(Parent.GameDetail).OpenGameDetails
local UIBloxModule = require(Parent.UIBlox)
local ExperienceTileV3 = UIBloxModule.App.Tile.ExperienceTileV3
local UseStyleFunction = UIBloxModule.Core.Style.useStyle
local UserLibModule = require(Parent.UserLib)
local Constants = UserLibModule.Utils.Constants
local _ = require(ProfilePlatform.Common.Types)
local GetRbxthumbWithTypeSizeAndOptionsFunction = UserLibModule.Utils.getRbxthumbWithTypeSizeAndOptions

return function(p1, Callback, _)
	-- upvalues: UseDispatchFunction (copy), UseNavigationFunction (copy), UseStyleFunction (copy), ReactModule (copy), OpenGameDetailsFunction (copy), Constants (copy), GetRbxthumbWithTypeSizeAndOptionsFunction (copy), ExperienceTileV3 (copy)
	local UseDispatchResult = UseDispatchFunction()
	local UseNavigationResult = UseNavigationFunction()
	local UseStyleResult = UseStyleFunction()
	local p2 = p1 or "ProfileExperienceTile_"
	
	return (ReactModule.useCallback(function(p3, LayoutOrder, _, p4)
		-- upvalues: Callback (copy), UseDispatchResult (copy), OpenGameDetailsFunction (upval), UseNavigationResult (copy), Constants (upval), GetRbxthumbWithTypeSizeAndOptionsFunction (upval), ReactModule (upval), ExperienceTileV3 (upval), UseStyleResult (copy), p2 (ref)
		local function OnActivated()
			-- upvalues: Callback (upval), p3 (copy), LayoutOrder (copy), p4 (copy), UseDispatchResult (upval), OpenGameDetailsFunction (upval), UseNavigationResult (upval)
			if Callback then
				Callback(p3, LayoutOrder, p4)
			end
			UseDispatchResult(OpenGameDetailsFunction(p3.experienceId, UseNavigationResult, { mountAsFullView = false, showBackButton = true }))
		end
		
		local RbxthumbWithTypeSizeAndOptions = GetRbxthumbWithTypeSizeAndOptionsFunction(p3.experienceId, Constants.RbxthumbTypes.GameIcon, 150)
		
		return ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			LayoutOrder = LayoutOrder,
			Size = UDim2.new(1, 0, 1, 0)
		}, {
			Tile = ReactModule.createElement(ExperienceTileV3, {
				contextTextLineCount = 1,
				hasBackground = false,
				isHoverEnabled = false,
				hasOutline = false,
				experienceName = p3.name,
				thumbnail = RbxthumbWithTypeSizeAndOptions,
				onActivated = OnActivated,
				styleProps = {
					bottomContentPadding = {
						Left = 0,
						Right = 0,
						Top = UseStyleResult.Tokens.Padding.Small,
						Bottom = UseStyleResult.Tokens.Padding.Small
					}
				}
			})
		}), `{p2}{p3.experienceId}_`
	end, {
		UseDispatchResult,
		UseNavigationResult,
		UseStyleResult.Tokens.Padding.Small,
		Callback,
		p2
	}))
end