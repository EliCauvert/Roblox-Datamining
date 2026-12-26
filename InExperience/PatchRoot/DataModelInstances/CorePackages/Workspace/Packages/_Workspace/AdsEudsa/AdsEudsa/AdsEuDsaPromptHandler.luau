-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local AdService = game:GetService("AdService")
local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")
local Parent = script.Parent.Parent
local RoactModule = require(Parent.Roact)
local ColorMode = require(Parent.Foundation).Enums.ColorMode
local UIBloxModule = require(Parent.UIBlox)
local AdsEuDsaPromptUIModule = require(script.Parent.AdsEuDsaPromptUI)
local RobloxTranslatorModule = require(Parent.RobloxTranslator)

local function getBodyText(AdvertiserName, PayerName)
	-- upvalues: RobloxTranslatorModule (copy)
	if AdvertiserName ~= "" and PayerName == "" then
		return RobloxTranslatorModule:FormatByKey("CoreScripts.Ads.Label.InExperienceDisclosureDynamic", { AdvertiserName = AdvertiserName })
	elseif AdvertiserName == "" or PayerName == "" then
		return RobloxTranslatorModule:FormatByKey("CoreScripts.Ads.Label.InExperienceDisclosureStatic")
	else
		return RobloxTranslatorModule:FormatByKey("CoreScripts.Ads.Label.InExperienceDisclosureDynamicWithPayer", { AdvertiserName = AdvertiserName, PayerName = PayerName })
	end
end

local AdsEuDsaPromptHandler = RoactModule.PureComponent:extend("AdsEuDsaPromptHandler")

function AdsEuDsaPromptHandler.init(p1)
	-- upvalues: AdService (copy), getBodyText (copy)
	p1:setState({ enabled = false })
	p1.savedSelectedCoreObject = nil
	p1:setState({ bodyText = "" })
	AdService.ShowDynamicEudsaDisclosure:Connect(function(AdvertiserName, PayerName)
		-- upvalues: p1 (copy), getBodyText (upval)
		p1:setState({ bodyText = getBodyText(AdvertiserName, PayerName) })
		p1:showPrompt()
	end)
end

function AdsEuDsaPromptHandler.saveSelectedObject(p1)
	-- upvalues: GuiService (copy)
	p1.savedSelectedCoreObject = GuiService.SelectedCoreObject
	GuiService.SelectedCoreObject = nil
end

function AdsEuDsaPromptHandler.restoreSelectedObject(p1)
	-- upvalues: CoreGui (copy), GuiService (copy)
	if p1.savedSelectedCoreObject == nil or p1.savedSelectedCoreObject:IsDescendantOf(CoreGui) then
		GuiService.SelectedCoreObject = p1.savedSelectedCoreObject
	end
end

function AdsEuDsaPromptHandler.showPrompt(p1)
	p1:saveSelectedObject()
	p1:setState({ enabled = true })
end

function AdsEuDsaPromptHandler.hidePrompt(p1)
	-- upvalues: AdService (copy)
	p1:setState({ enabled = false })
	AdService:HideEudsaDisclosure()
	p1:restoreSelectedObject()
end

function AdsEuDsaPromptHandler.render(Handler)
	-- upvalues: UIBloxModule (copy), ColorMode (copy), RoactModule (copy), AdsEuDsaPromptUIModule (copy)
	if Handler.state.enabled then
		local AppStyleProvider = UIBloxModule.App.Style.AppStyleProvider
		local Data = {
			Dark = {
				themeName = ColorMode.Dark,
				fontName = UIBloxModule.App.Style.Constants.FontName.Gotham
			}
		}
		local Element = RoactModule.createElement(AdsEuDsaPromptUIModule, { handler = Handler, bodyText = Handler.state.bodyText })
		
		return (RoactModule.createElement("ScreenGui", {
			ResetOnSpawn = false,
			IgnoreGuiInset = true,
			DisplayOrder = 15,
			AutoLocalize = false,
			ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
			Enabled = Handler.state.enabled
		}, RoactModule.createElement(AppStyleProvider, { style = Data.Dark }, {
			Frame = RoactModule.createElement("Frame", {
				Selectable = false,
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Size = UDim2.fromScale(1, 1),
				Position = UDim2.fromScale(0.5, 0.5),
				AnchorPoint = Vector2.new(0.5, 0.5)
			}, {
				Prompt = Element,
				ModalFix = RoactModule.createElement("ImageButton", {
					BackgroundTransparency = 0,
					Modal = true,
					Size = UDim2.new(0, 0, 0, 0)
				})
			})
		})))
	else
		return nil
	end
end

return AdsEuDsaPromptHandler