local CoreGui = game:GetService("CoreGui")
local LocalizationService = game:GetService("LocalizationService")
local SocialContextToasts = script:FindFirstAncestor("SocialContextToasts")
local Parent = SocialContextToasts.Parent
local Localization = require(Parent.RobloxAppLocales).Localization
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local FFlagSocialContextToastsDeferStyleProviderModule = require(SocialContextToasts.Flags.FFlagSocialContextToastsDeferStyleProvider)
local SocialContextToastDispatcherModule = require(SocialContextToasts.SocialContextToastDispatcher)
local ToastRootModule = if FFlagSocialContextToastsDeferStyleProviderModule then nil else require(SocialContextToasts.ToastRoot)
local ToastTypesModule = require(SocialContextToasts.Enums.ToastTypes)
local ConfirmationModalRootModule = if FFlagSocialContextToastsDeferStyleProviderModule then nil else require(SocialContextToasts.ConfirmationModalRoot)
local ToastUIWithStyleProviderModule = if FFlagSocialContextToastsDeferStyleProviderModule then require(SocialContextToasts.ToastUIWithStyleProvider) else nil
local ReactRobloxModule = require(Parent.ReactRoblox)
local ReactModule = require(Parent.React)
local RoduxModule = require(Parent.Rodux)
local RoactRoduxModule = require(Parent.RoactRodux)
local CryoModule = require(Parent.Cryo)
local DisplayOrderEnum = require(Parent.DisplayOrder).DisplayOrderEnum
local StyleProviderWithDefaultTheme = if FFlagSocialContextToastsDeferStyleProviderModule then nil else require(Parent.Style).StyleProviderWithDefaultTheme

local function _(p1)
	-- upvalues: ReactModule (copy), StyleProviderWithDefaultTheme (copy)
	return ReactModule.createElement(StyleProviderWithDefaultTheme, {}, p1)
end

return function(Services, GameId, PlaceId)
	-- upvalues: CoreGui (copy), ToastTypesModule (copy), RoduxModule (copy), CryoModule (copy), FFlagSocialContextToastsDeferStyleProviderModule (copy), ReactModule (copy), RoactRoduxModule (copy), LocalizationProvider (copy), Localization (copy), LocalizationService (copy), DisplayOrderEnum (copy), SocialContextToastDispatcherModule (copy), ToastUIWithStyleProviderModule (copy), ToastRootModule (copy), ConfirmationModalRootModule (copy), StyleProviderWithDefaultTheme (copy), ReactRobloxModule (copy)
	local SocialContextToast = Instance.new("Folder")
	SocialContextToast.Name = "SocialContextToast"
	SocialContextToast.Parent = CoreGui
	local NewResult = RoduxModule.Store.new(RoduxModule.createReducer({}, {
		SetToastContent = function(p1, p2)
			-- upvalues: CryoModule (upval)
			return (CryoModule.Dictionary.join(p1, { ToastContent = p2.toastContent }))
		end,
		SetConfirmationModal = function(p1, p2)
			-- upvalues: CryoModule (upval)
			return (CryoModule.Dictionary.join(p1, {
				ConfirmationModal = {
					isOpen = p2.isConfirmationModalOpen,
					closeCallback = p2.closeCallback
				}
			}))
		end
	}), { ToastContent = { toastType = ToastTypesModule.None } }, { RoduxModule.thunkMiddleware })
	local Element = if FFlagSocialContextToastsDeferStyleProviderModule then ReactModule.createElement(RoactRoduxModule.StoreProvider, { store = NewResult }, {
		LocalizationProvider = ReactModule.createElement(LocalizationProvider, {
			localization = Localization.new(LocalizationService.RobloxLocaleId)
		}, {
			SocialContextToastGUI = ReactModule.createElement("ScreenGui", {
				DisplayOrder = DisplayOrderEnum.SocialContextToastContainer,
				ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
			}, {
				ToastDispatcher = ReactModule.createElement(SocialContextToastDispatcherModule, { services = Services, gameId = GameId, placeId = PlaceId }),
				ToastUI = ReactModule.createElement(ToastUIWithStyleProviderModule, {
					analyticsProps = {
						eventIngest = Services.eventIngest,
						gameId = GameId,
						placeId = PlaceId
					}
				})
			})
		})
	}) else ReactModule.createElement(RoactRoduxModule.StoreProvider, { store = NewResult }, {
		StyleProvider = ReactModule.createElement(StyleProviderWithDefaultTheme, {}, {
			LocalizationProvider = ReactModule.createElement(LocalizationProvider, {
				localization = Localization.new(LocalizationService.RobloxLocaleId)
			}, {
				SocialContextToastGUI = ReactModule.createElement("ScreenGui", {
					DisplayOrder = DisplayOrderEnum.SocialContextToastContainer,
					ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
				}, {
					ToastDispatcher = ReactModule.createElement(SocialContextToastDispatcherModule, { services = Services, gameId = GameId, placeId = PlaceId }),
					ToastRoot = ReactModule.createElement(ToastRootModule, {
						analyticsProps = {
							eventIngest = Services.eventIngest,
							gameId = GameId,
							placeId = PlaceId
						}
					}),
					ConfirmationModalRoot = ReactModule.createElement(ConfirmationModalRootModule)
				})
			})
		})
	})
	ReactRobloxModule.createRoot(SocialContextToast):render(Element)
	
	return Element
end