-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local CorePackages = game:GetService("CorePackages")
local RoactModule = require(CorePackages.Packages.Roact)
local RoactRoduxModule = require(CorePackages.Packages.RoactRodux)
local UIBloxModule = require(CorePackages.Packages.UIBlox)
local TModule = require(CorePackages.Packages.t)
local Toast = UIBloxModule.App.Dialog.Toast
local Images = UIBloxModule.App.ImageSet.Images
local Toast1 = RoactModule.PureComponent:extend("Toast")
Toast1.validateProps = TModule.strictInterface({
	toastTitle = TModule.optional(TModule.string),
	toastSubtitle = TModule.optional(TModule.string)
})

function Toast1.render(p1)
	-- upvalues: RoactModule (copy), Toast (copy), Images (copy)
	if p1.props.toastTitle then
		return RoactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			ZIndex = 100,
			Size = UDim2.fromScale(1, 1)
		}, {
			Toast = RoactModule.createElement(Toast, {
				duration = 3,
				toastContent = {
					iconImage = Images["icons/status/success"],
					toastTitle = p1.props.toastTitle,
					toastSubtitle = p1.props.toastSubtitle
				}
			})
		})
	else
		return nil
	end
end

return RoactRoduxModule.UNSTABLE_connect2(function(p1, _)
	return {
		toastTitle = p1.common.toastTitle,
		toastSubtitle = p1.common.toastSubtitle
	}
end, nil)(Toast1)