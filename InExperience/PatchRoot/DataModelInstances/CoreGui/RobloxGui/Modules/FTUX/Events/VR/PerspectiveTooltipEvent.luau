-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local CoreGui = game:GetService("CoreGui")
local _ = require(script.Parent.Parent.EventType)
local RoactModule = require(game:GetService("CorePackages").Packages.Roact)
local VRFTUXToolTipsModule = require(script.Parent.Parent.Parent.Components.Tooltips.VRFTUXToolTips)
local RenderWithCoreScriptsStyleProviderModule = require(script.Parent.Parent.Parent.Parent.Common.renderWithCoreScriptsStyleProvider)
local PerspectiveTooltip = nil

return {
	Name = "PerspectiveTooltipEvent",
	StartEvent = function()
		-- upvalues: RoactModule (copy), VRFTUXToolTipsModule (copy), RenderWithCoreScriptsStyleProviderModule (copy), PerspectiveTooltip (ref), CoreGui (copy)
		local RenderWithCoreScriptsStyleProviderModuleResult = RenderWithCoreScriptsStyleProviderModule({
			(RoactModule.createElement(VRFTUXToolTipsModule, {
				tooltipButtons = {
					{
						Text = "Press",
						Controller = Enum.UserCFrame.RightHand,
						ButtonKeycode = Enum.KeyCode.ButtonR3
					}
				}
			}))
		})
		PerspectiveTooltip = RoactModule.mount(RenderWithCoreScriptsStyleProviderModuleResult, CoreGui:FindFirstChild("FTUXMenu"), "PerspectiveTooltip")
	end,
	StopEvent = function()
		-- upvalues: PerspectiveTooltip (ref), RoactModule (copy)
		if PerspectiveTooltip then
			RoactModule.unmount(PerspectiveTooltip)
		end
	end
}