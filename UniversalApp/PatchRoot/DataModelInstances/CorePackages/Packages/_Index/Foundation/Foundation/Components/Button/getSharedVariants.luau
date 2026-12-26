-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ConstantsModule = require(Foundation.Constants)
local DashModule = require(Parent.Dash)
local _ = require(Foundation.Components.Types)
local ButtonVariantModule = require(Foundation.Enums.ButtonVariant)
local ColorNamespaceModule = require(Foundation.Enums.ColorNamespace)
local _ = require(Foundation.Enums.StateLayerMode)
local _ = require(Foundation.Utility.composeStyleVariant)
local _ = require(Foundation.Providers.Style.Tokens)
local InputSizeModule = require(Foundation.Enums.InputSize)

local function toStroke(p1)
	return { Color = p1.Color3, Transparency = p1.Transparency }
end

local function createButtonVariantStyles(p1, p2, p3)
	-- upvalues: ColorNamespaceModule (copy), DashModule (copy), ConstantsModule (copy)
	local T = {}
	
	for i in ColorNamespaceModule do
		local v1 = p1[i]
		local Data = if type(p2) == "table" then { Foreground = DashModule.get(v1, p2) } else v1[p2]
		local T1 = {}
		local Container = { style = Data.Background }
		local Properties = nil
		
		if Data.Border then
			local Border = Data.Border
			Properties = {
				Color = Border.Color3,
				Transparency = Border.Transparency
			}
		else
			Properties = nil
		end
		Container.stroke = Properties
		Container.stateLayer = {
			mode = ConstantsModule.COLOR_NAMESPACE_TO_STATE_LAYER_MODE[p3 or false][i]
		}
		T1.container = Container
		T1.content = { style = Data.Foreground }
		T[i] = T1
	end
	return T
end

local function getButtonTypes(p4)
	-- upvalues: ButtonVariantModule (copy), createButtonVariantStyles (copy)
	return {
		[ButtonVariantModule.Utility] = createButtonVariantStyles(p4, "ActionUtility"),
		[ButtonVariantModule.Standard] = createButtonVariantStyles(p4, "ActionStandard"),
		[ButtonVariantModule.Emphasis] = createButtonVariantStyles(p4, "ActionEmphasis"),
		[ButtonVariantModule.Alert] = createButtonVariantStyles(p4, "ActionAlert"),
		[ButtonVariantModule.SubEmphasis] = createButtonVariantStyles(p4, "ActionSubEmphasis", true),
		[ButtonVariantModule.SoftEmphasis] = createButtonVariantStyles(p4, "ActionSoftEmphasis"),
		[ButtonVariantModule.Subtle] = createButtonVariantStyles(p4, "ActionSubtle"),
		[ButtonVariantModule.Text] = createButtonVariantStyles(p4, { "Content", "Emphasis" }),
		[ButtonVariantModule.Link] = createButtonVariantStyles(p4, { "Content", "Link" }),
		[ButtonVariantModule.OverMedia] = createButtonVariantStyles(p4, "ActionOverMedia", true)
	}
end

local function getSizes(p4)
	-- upvalues: InputSizeModule (copy)
	return {
		[InputSizeModule.XSmall] = {
			container = { radius = p4.Radius.Small, height = p4.Size.Size_600 }
		},
		[InputSizeModule.Small] = {
			container = { radius = p4.Radius.Medium, height = p4.Size.Size_800 }
		},
		[InputSizeModule.Medium] = {
			container = { radius = p4.Radius.Medium, height = p4.Size.Size_1000 }
		},
		[InputSizeModule.Large] = {
			container = { radius = p4.Radius.Medium, height = p4.Size.Size_1200 }
		}
	}
end

return function(p4)
	-- upvalues: getSizes (copy), getButtonTypes (copy)
	return { sizes = getSizes(p4), types = getButtonTypes(p4) }
end