-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local Parent = script:FindFirstAncestor("AppBlox").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local View = FoundationModule.View
local Divider = FoundationModule.Divider
local Icon = FoundationModule.Icon
local Enums = FoundationModule.Enums

local function v7() end

local Data = { affordance = Enums.StateLayerAffordance.None }

return ReactModule.memo(function(p1)
	-- upvalues: ReactModule (copy), View (copy), v7 (copy), Data (copy), Divider (copy), Icon (copy), Enums (copy)
	local Enabled = (p1.numColumns or 1) == 1
	local IsSelectable = p1.selectable ~= false
	
	return ReactModule.createElement(View, {
		tag = "col size-full-0 auto-y",
		onActivated = p1.onActivated or (if IsSelectable then v7 else nil),
		selection = ReactModule.useMemo(function()
			-- upvalues: IsSelectable (copy), p1 (copy)
			return if IsSelectable then { Selectable = true, SelectionOrder = p1.selectionOrder } else nil
		end, { IsSelectable, p1.selectionOrder }),
		stateLayer = if IsSelectable and not p1.onActivated then Data else nil,
		testId = p1.testId
	}, {
		TopDivider = if Enabled then nil else ReactModule.createElement(Divider, { LayoutOrder = 1 }),
		LabelValueContainer = ReactModule.createElement(View, {
			LayoutOrder = 2,
			tag = {
				["row size-full-0 auto-y flex-x-between gap-medium padding-y-large"] = Enabled,
				["col size-full-0 auto-y padding-y-medium"] = not Enabled
			}
		}, {
			Label = p1.labelComponent,
			ValueContainer = ReactModule.createElement(View, {
				LayoutOrder = 2,
				tag = {
					["row size-0-full auto-xy fill align-x-right"] = Enabled,
					["row size-full-0 auto-y"] = not Enabled
				}
			}, {
				Value = p1.valueComponent,
				ChevronIcon = if p1.onActivated then ReactModule.createElement(Icon, { name = Enums.IconName.ChevronSmallRight }) else nil
			})
		}),
		BottomDivider = if p1.isLastInSingleColumn or not Enabled then nil else ReactModule.createElement(Divider, { LayoutOrder = 3 })
	})
end)