local SocialContextToasts = script:FindFirstAncestor("SocialContextToasts")
local Parent = SocialContextToasts.Parent
local ReactModule = require(Parent.React)
local UseSelectorFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local ToastTypesModule = require(SocialContextToasts.Enums.ToastTypes)

local function selectIsShowingUI(p1): boolean
	-- upvalues: ToastTypesModule (copy)
	local ToastContent = p1.ToastContent
	local ConfirmationModal = p1.ConfirmationModal
	
	return if ToastContent == nil then ConfirmationModal ~= nil and ConfirmationModal.isOpen == true else ToastContent.toastType ~= ToastTypesModule.None or ConfirmationModal ~= nil and ConfirmationModal.isOpen == true
end

return function(p1)
	-- upvalues: UseSelectorFunction (copy), selectIsShowingUI (copy), Parent (copy), SocialContextToasts (copy), ReactModule (copy)
	return if UseSelectorFunction(selectIsShowingUI) then ReactModule.createElement(require(Parent.Style).StyleProviderWithDefaultTheme, {}, {
		ToastUI = ReactModule.createElement(ReactModule.Fragment, nil, {
			ToastRoot = ReactModule.createElement(require(SocialContextToasts.ToastRoot), { analyticsProps = p1.analyticsProps }),
			ConfirmationModalRoot = ReactModule.createElement((require(SocialContextToasts.ConfirmationModalRoot)))
		})
	}) else nil
end