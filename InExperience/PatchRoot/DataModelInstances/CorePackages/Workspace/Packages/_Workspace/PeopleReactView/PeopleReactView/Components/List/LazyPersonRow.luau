local PeopleReactView = script:FindFirstAncestor("PeopleReactView")
local Parent = PeopleReactView.Parent
local ReactModule = require(Parent.React)
local RobloxAppEnumsModule = require(Parent.RobloxAppEnums)
local UseDeviceOrientationFunction = require(Parent.RobloxAppHooks).useDeviceOrientation
local View = require(Parent.Foundation).View
local FFlagPeopleListButtonOverflowModule = require(PeopleReactView.Flags.FFlagPeopleListButtonOverflow)
local _ = require(PeopleReactView.Stores.GetScrollingFrameStore)
local PersonRowModule = require(PeopleReactView.Components.List.PersonRow)
local PeoplePageLayoutContextModule = require(PeopleReactView.PeoplePageLayoutContext)
local LazyScrollingComponentModule = require(PeopleReactView.Components.Common.LazyScrollingComponent)
local GetPersonRowPlaceholderTagModule = require(PeopleReactView.Utils.getPersonRowPlaceholderTag)
local FFlagDeferPeoplePageContentsBesideSideSheet = require(Parent.SharedFlags).FFlagDeferPeoplePageContentsBesideSideSheet
local MemoResult = ReactModule.memo(function(p1)
	-- upvalues: ReactModule (copy), View (copy), FFlagDeferPeoplePageContentsBesideSideSheet (copy), GetPersonRowPlaceholderTagModule (copy)
	return ReactModule.createElement(View, {
		tag = if FFlagDeferPeoplePageContentsBesideSideSheet then GetPersonRowPlaceholderTagModule(p1.isPortrait) else {
			["bg-surface-200 radius-medium"] = true,
			["size-full-2600"] = p1.isPortrait,
			["size-full-1500"] = not p1.isPortrait
		}
	})
end)

return ReactModule.memo(function(p1)
	-- upvalues: UseDeviceOrientationFunction (copy), RobloxAppEnumsModule (copy), ReactModule (copy), PeoplePageLayoutContextModule (copy), FFlagPeopleListButtonOverflowModule (copy), PersonRowModule (copy), MemoResult (copy), LazyScrollingComponentModule (copy)
	local UseContextResult = ReactModule.useContext(PeoplePageLayoutContextModule)
	local Element = ReactModule.createElement(PersonRowModule, { person = p1.person, layoutOrder = p1.layoutOrder })
	local Element1 = ReactModule.createElement(MemoResult, {
		isPortrait = UseDeviceOrientationFunction() == RobloxAppEnumsModule.DeviceOrientationMode.Portrait or FFlagPeopleListButtonOverflowModule and UseContextResult.isCompact
	})
	
	return if p1.scrollingFrameStore then ReactModule.createElement(LazyScrollingComponentModule, {
		scrollingFrameAbsolutePositionY = p1.scrollingFrameStore.getAbsolutePositionY,
		scrollingFrameAbsoluteSizeY = p1.scrollingFrameStore.getAbsoluteSizeY,
		scrollingFrameCanvasPositionY = p1.scrollingFrameStore.getCanvasPositionY,
		placeholder = Element1,
		placeholderLayoutOrder = p1.layoutOrder
	}, { PersonRow = Element }) else Element
end)