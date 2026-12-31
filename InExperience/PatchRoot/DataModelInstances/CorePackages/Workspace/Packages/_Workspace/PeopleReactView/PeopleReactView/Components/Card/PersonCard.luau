local LocalPlayer = game:GetService("Players").LocalPlayer
local PeopleReactView = script:FindFirstAncestor("PeopleReactView")
local Parent = PeopleReactView.Parent
local ReactModule = require(Parent.React)
local ReactIsModule = require(Parent.ReactIs)
local View = require(Parent.Foundation).View
local CardDetailsModule = require(PeopleReactView.Components.Card.CardDetails)
local CardThumbnailModule = require(PeopleReactView.Components.Card.CardThumbnail)
local CardTooltipModule = require(PeopleReactView.Components.Card.CardTooltip)
local FFlagLuaAppAddTestIdsForArrow = require(Parent.SharedFlags).FFlagLuaAppAddTestIdsForArrow

return ReactModule.memo(function(p1)
	-- upvalues: ReactIsModule (copy), ReactModule (copy), LocalPlayer (copy), View (copy), FFlagLuaAppAddTestIdsForArrow (copy), CardThumbnailModule (copy), CardDetailsModule (copy), CardTooltipModule (copy)
	local MapResult = if ReactIsModule.isBinding(p1.width) then p1.width:map(function(XOffset): UDim2
		return UDim2.new(0, XOffset, 0, 0)
	end) else UDim2.new(0, p1.width, 0, 0)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult2 (copy), p1 (copy), LocalPlayer (upval)
		UseStateResult2(p1.showTooltip == true and (LocalPlayer ~= nil and p1.person.UserId == LocalPlayer.UserId))
	end, { p1.showTooltip, p1.person })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy), p1 (copy)
		UseStateResult2(false)
		p1.onDismissTooltip()
	end, {})
	
	return ReactModule.createElement(View, {
		tag = "auto-y",
		testId = if FFlagLuaAppAddTestIdsForArrow then `--core-ui-people-tab-person-row-{p0.person.UserId}` else nil,
		Size = MapResult,
		ZIndex = if UseStateResult then 2 else 1,
		LayoutOrder = p1.layoutOrder
	}, {
		CardContent = ReactModule.createElement(View, {
			tag = "size-full-0 auto-y col bg-surface-100 radius-medium"
		}, {
			CardThumbnail = ReactModule.createElement(CardThumbnailModule, {
				layoutOrder = 1,
				person = p1.person,
				isCompactCardLayout = p1.isCompactCardLayout
			}),
			CardDetails = ReactModule.createElement(CardDetailsModule, {
				layoutOrder = 2,
				person = p1.person,
				isCompactCardLayout = p1.isCompactCardLayout
			})
		}),
		CardTooltip = if UseStateResult then ReactModule.createElement(CardTooltipModule, { action = UseResult }) else nil
	})
end)