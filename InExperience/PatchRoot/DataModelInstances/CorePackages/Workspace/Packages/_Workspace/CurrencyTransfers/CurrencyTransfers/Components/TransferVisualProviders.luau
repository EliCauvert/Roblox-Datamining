local Parent = script:FindFirstAncestor("CurrencyTransfers").Parent
local ReactModule = require(Parent.React)
local StyleModule = require(Parent.Style)
local UIBloxModule = require(Parent.UIBlox)
local ReactFocusNavigationModule = require(Parent.ReactFocusNavigation)
local Provider = require(Parent.FocusNavigationUtils).FocusNavigableSurfaceRegistry.Provider
local Style = { themeName = "dark", fontName = "gotham" }
local v1 = nil
local Count = 0

local function acquireFocusNavigationService()
	-- upvalues: v1 (ref), ReactFocusNavigationModule (copy), Count (ref)
	local NewResult = v1
	
	if not NewResult then
		NewResult = ReactFocusNavigationModule.FocusNavigationService.new(ReactFocusNavigationModule.EngineInterface.CoreGui)
		v1 = NewResult
	end
	Count += 1
	
	return NewResult
end

local function releaseFocusNavigationService()
	-- upvalues: Count (ref), v1 (ref)
	Count -= 1
	
	if Count == 0 and v1 then
		v1:teardown()
		v1 = nil
	end
end

return function(p1)
	-- upvalues: ReactModule (copy), acquireFocusNavigationService (copy), releaseFocusNavigationService (copy), StyleModule (copy), Style (copy), UIBloxModule (copy), ReactFocusNavigationModule (copy), Provider (copy)
	local UseStateResult = ReactModule.useState(acquireFocusNavigationService)
	ReactModule.useEffect(function()
		-- upvalues: releaseFocusNavigationService (upval)
		return releaseFocusNavigationService
	end, {})
	
	return ReactModule.createElement(StyleModule.AppStyleProvider, { style = Style }, {
		DesignTokenProvider = ReactModule.createElement(StyleModule.DesignTokenProvider, { tokenMappers = {} }, {
			CursorProvider = ReactModule.createElement(UIBloxModule.App.SelectionImage.SelectionCursorProvider, {}, {
				NewCursorProvider = ReactModule.createElement(UIBloxModule.App.SelectionCursor.CursorProvider, {}, {
					FocusNavigationProvider = ReactModule.createElement(ReactFocusNavigationModule.FocusNavigationContext.Provider, { value = UseStateResult }, {
						FocusNavigationRegistryProvider = ReactModule.createElement(Provider, nil, p1.children)
					})
				})
			})
		})
	})
end