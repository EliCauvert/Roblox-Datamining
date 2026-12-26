-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 8.1ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local CreatorAgentChatModule = require(Parent.DataHydration.CreatorAgentChat)
local FFlagBuildExperienceAdvancedPreviewSpecs = require(Parent.SharedFlags).FFlagBuildExperienceAdvancedPreviewSpecs
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local Sheet = FoundationModule.Sheet
local Button = FoundationModule.Button
local Divider = FoundationModule.Divider
local Icon = FoundationModule.Icon
local Loading = FoundationModule.Loading
local RadioGroup = FoundationModule.RadioGroup
local Text = FoundationModule.Text
local TextInput = FoundationModule.TextInput
local View = FoundationModule.View
local IconName = FoundationModule.Enums.IconName
local IconSize = FoundationModule.Enums.IconSize
local InputSize = FoundationModule.Enums.InputSize
local Computed = SignalsModule.createComputed(function(): string
	return "NotReady"
end)
local Computed1 = SignalsModule.createComputed(function()
	return nil
end)

local function getRows(UseSignalStateResult)
	-- upvalues: CreatorAgentChatModule (copy)
	local List = {
		{
			value = "default",
			title = "Default (latest)",
			description = nil,
			override = "",
			isPinned = false
		}
	}
	
	if UseSignalStateResult ~= nil then
		local T = {}
		local T1 = {}
		local T2 = {}
		
		for _, Item in UseSignalStateResult.items do
			local IsPinnedMatch = Item.pinned == CreatorAgentChatModule.PreviewSpecs.PreviewSpecPinned.Hash
			local HashName: string = if IsPinnedMatch then `pr-{Item.prNumber}-hash` else `pr-{Item.prNumber}`
			
			if not T2[HashName] then
				T2[HashName] = true
				table.insert(if Item.pinned == nil then T1 else T, {
					value = HashName,
					title = if Item.title == "" then `PR #{Item.prNumber}` else Item.title,
					description = `#{Item.prNumber} · {Item.override}`,
					override = Item.override,
					isPinned = Item.pinned ~= nil
				})
			end
		end
		for _, Value in T do
			table.insert(List, Value)
		end
		for i, Value1 in T1 do
			if i > 25 then break end
			table.insert(List, Value1)
		end
	end
	return List
end

local function getSelectedValue(UseMemoResult, Override, p1)
	-- upvalues: CreatorAgentChatModule (copy)
	if CreatorAgentChatModule.experimentOverride.normalize(Override) == "" then
		return "default"
	end
	local v1 = ""
	
	for _, Value in UseMemoResult do
		if Value.value ~= "default" and Value.override == Override and (v1 == "" or Value.value == p1) then
			v1 = Value.value
		end
	end
	return v1
end

return function(p2)
	-- upvalues: FoundationModule (copy), ReactModule (copy), FFlagBuildExperienceAdvancedPreviewSpecs (copy), CreatorAgentChatModule (copy), SignalsReactModule (copy), Computed (copy), Computed1 (copy), getRows (copy), Text (copy), View (copy), Icon (copy), IconName (copy), IconSize (copy), RadioGroup (copy), InputSize (copy), Divider (copy), getSelectedValue (copy), Loading (copy), Sheet (copy), TextInput (copy), Button (copy)
	local UseTokensResult = FoundationModule.Hooks.useTokens()
	local UseStateResult, UseStateResult2 = ReactModule.useState(p2.specVersion or "")
	local HasSpecName: boolean = FFlagBuildExperienceAdvancedPreviewSpecs and p2.specName ~= nil
	local Value = nil
	local Callback = nil
	
	if FFlagBuildExperienceAdvancedPreviewSpecs then
		Value, Callback = ReactModule.useState(p2.specName or "build-on-mobile")
	end
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(nil)
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult2_1 (copy), CreatorAgentChatModule (upval)
		UseStateResult2_1(CreatorAgentChatModule.PreviewSpecs.getPreviewSpecsStore(false).refreshPreviewSpecs())
	end, {})
	local UseSignalStateResult = SignalsReactModule.useSignalState(if UseStateResult1 == nil then Computed else UseStateResult1.status)
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(if UseStateResult1 == nil then Computed1 else UseStateResult1.data)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: getRows (upval), UseSignalStateResult1 (copy)
		return (getRows(UseSignalStateResult1))
	end, { UseSignalStateResult1 })
	local UseStateResult3, UseStateResult2_2 = ReactModule.useState(nil)
	local UseResult = ReactModule.useCallback(function(p3)
		-- upvalues: UseMemoResult (copy), UseStateResult2 (copy), UseStateResult2_2 (copy)
		for _, Value in UseMemoResult do
			if Value.value == p3 then
				UseStateResult2(Value.override)
				UseStateResult2_2(p3)
				break
			end
		end
	end, { UseMemoResult })
	local Element = nil
	
	if HasSpecName and Value == "build-on-mobile-advanced" then
		Element = ReactModule.createElement(Text, {
			Text = "Enter the published build-on-mobile-advanced preview hash below.",
			tag = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-default"
		})
	elseif UseSignalStateResult == "Ready" then
		local CeiledFontSize = math.ceil(UseTokensResult.Typography.TitleMedium.FontSize * UseTokensResult.Typography.TitleMedium.LineHeight)
		local Elements = {}
		
		for LayoutOrder, Value1 in UseMemoResult do
			Elements[Value1.value] = ReactModule.createElement(View, {
				tag = "col size-full-0 auto-y",
				LayoutOrder = LayoutOrder
			}, {
				Row = ReactModule.createElement(View, {
					LayoutOrder = 1,
					tag = "row align-y-center gap-medium size-full-0 auto-y padding-y-small",
					onActivated = function()
						-- upvalues: UseResult (copy), Value1 (copy)
						UseResult(Value1.value)
					end
				}, {
					Text = ReactModule.createElement(View, { LayoutOrder = 1, tag = "col fill gap-xsmall auto-y" }, {
						TitleRow = ReactModule.createElement(View, {
							LayoutOrder = 1,
							tag = "row align-y-top gap-xsmall size-full-0 auto-y"
						}, {
							Title = ReactModule.createElement(Text, {
								LayoutOrder = 2,
								tag = "auto-xy text-title-medium text-wrap text-align-x-left content-emphasis",
								Text = Value1.title
							}),
							Pin = if Value1.isPinned then ReactModule.createElement(View, {
								LayoutOrder = 1,
								tag = "row align-y-center auto-x",
								Size = UDim2.fromOffset(0, CeiledFontSize)
							}, {
								Icon = ReactModule.createElement(Icon, { name = IconName.Pin, size = IconSize.XSmall })
							}) else nil
						}),
						Description = if Value1.description then ReactModule.createElement(Text, {
							LayoutOrder = 2,
							tag = "auto-xy text-body-medium text-wrap text-align-x-left",
							Text = Value1.description
						}) else nil
					}),
					Radio = ReactModule.createElement(RadioGroup.Item, {
						LayoutOrder = 2,
						label = "",
						size = InputSize.Medium,
						value = Value1.value
					})
				}),
				Divider = if LayoutOrder < #UseMemoResult then ReactModule.createElement(Divider, { LayoutOrder = 2 }) else nil
			})
		end
		Element = ReactModule.createElement(RadioGroup.Root, {
			Selectable = false,
			tag = "size-full-0 auto-y",
			onValueChanged = UseResult,
			value = getSelectedValue(UseMemoResult, UseStateResult, UseStateResult3)
		}, {
			Rows = ReactModule.createElement(View, { tag = "col size-full-0 auto-y" }, Elements)
		})
	else
		Element = if UseSignalStateResult == "Failed" then ReactModule.createElement(Text, {
			Text = "Preview list unavailable",
			tag = "size-full-0 auto-y text-body-small text-align-x-left content-muted"
		}) else ReactModule.createElement(View, { tag = "row align-y-center gap-small size-full-0 auto-y" }, {
			Spinner = ReactModule.createElement(Loading, { LayoutOrder = 1, size = IconSize.Small }),
			Label = ReactModule.createElement(Text, {
				LayoutOrder = 2,
				Text = "Loading previews",
				tag = "auto-xy text-body-medium"
			})
		})
	end
	return ReactModule.createElement(Sheet.Root, {
		isOpen = true,
		preferCenterSheet = true,
		onClose = p2.onClose,
		ref = p2.focusRootRef,
		testId = p2.testId
	}, {
		Header = ReactModule.createElement(Sheet.Header, { hasCloseAffordance = p2.hasCloseAffordance ~= false }, {
			Title = ReactModule.createElement(Text, {
				Text = "Agent Spec",
				tag = "auto-xy text-heading-small content-emphasis"
			})
		}),
		Content = ReactModule.createElement(Sheet.Content, nil, { List = Element }),
		Actions = ReactModule.createElement(Sheet.Actions, nil, {
			Form = ReactModule.createElement(View, { tag = "col gap-small size-full-0 auto-y" }, {
				SpecName = if HasSpecName then ReactModule.createElement(RadioGroup.Root, {
					LayoutOrder = 0,
					testId = "AgentSpecDebug.SpecName",
					tag = "size-full-0 auto-y",
					value = Value,
					onValueChanged = function(p4)
						-- upvalues: Callback (ref), UseStateResult2 (copy), UseStateResult2_2 (copy)
						if p4 == "build-on-mobile" or p4 == "build-on-mobile-advanced" then
							Callback(p4)
							UseStateResult2("")
							UseStateResult2_2(nil)
						end
					end
				}, {
					Default = ReactModule.createElement(RadioGroup.Item, {
						LayoutOrder = 1,
						label = "Default spec",
						value = "build-on-mobile",
						testId = "AgentSpecDebug.SpecName.default"
					}),
					Advanced = ReactModule.createElement(RadioGroup.Item, {
						LayoutOrder = 2,
						label = "Advanced spec",
						value = "build-on-mobile-advanced",
						testId = "AgentSpecDebug.SpecName.advanced"
					})
				}) else nil,
				Input = ReactModule.createElement(TextInput, {
					LayoutOrder = 1,
					label = "specVersion",
					placeholder = "Leave empty for latest",
					text = UseStateResult,
					width = UDim.new(1, 0),
					onChanged = UseStateResult2
				}),
				Save = ReactModule.createElement(Button, {
					LayoutOrder = 2,
					text = "Save",
					size = InputSize.Large,
					variant = FoundationModule.Enums.ButtonVariant.Emphasis,
					width = UDim.new(1, 0),
					onActivated = function()
						-- upvalues: p2 (copy), UseStateResult (copy), HasSpecName (copy), Value (ref)
						p2.onSave(UseStateResult, if HasSpecName and Value == "build-on-mobile-advanced" then Value else nil)
						p2.onClose()
					end
				})
			})
		})
	})
end