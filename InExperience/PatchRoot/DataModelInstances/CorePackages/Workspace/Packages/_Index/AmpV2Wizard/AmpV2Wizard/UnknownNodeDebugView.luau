-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.3ms ]]

local AmpV2Wizard = script:FindFirstAncestor("AmpV2Wizard")
local Parent = AmpV2Wizard.Parent
local HttpService = game:GetService("HttpService")
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local Dialog = FoundationModule.Dialog
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local DialogSize = FoundationModule.Enums.DialogSize
local _ = require(AmpV2Wizard.Types)

local function formatValue(Input) --[[ Line: 41 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: HttpService (copy)
	if type(Input) == "table" then
		local Success, Result = pcall(function()
			-- upvalues: HttpService (upval), Input (copy)
			return HttpService:JSONEncode(Input)
		end)
		
		return if Success then Result else tostring(Input)
	else
		return (tostring(Input))
	end
end

local function formatDetails(Details): string
	-- upvalues: HttpService (copy), formatValue (copy)
	if Details == nil then
		return "(no details)"
	end
	local List = {}
	
	for Detail in Details do
		table.insert(List, Detail)
	end
	if #List == 0 then
		return "(no details)"
	end
	table.sort(List)
	local List1 = {}
	
	for _, Value in List do
		local Str = "%*: %*"
		local Detail1 = Details[Value]
		local FormatValueResult = formatValue(Detail1)
		table.insert(List1, (Str:format(Value, FormatValueResult)))
	end
	return table.concat(List1, "\n")
end

local function sortedOutcomes(List)
	local List1 = {}
	
	if List ~= nil then
		for i in List do
			table.insert(List1, i)
		end
		table.sort(List1)
	end
	return List1
end

return function(p1)
	-- upvalues: ReactModule (copy), ButtonVariant (copy), Dialog (copy), DialogSize (copy), formatDetails (copy)
	local ReportFunction = p1.report
	local Transitions = p1.transitions
	local List = {}
	
	if Transitions ~= nil then
		for Transition in Transitions do
			table.insert(List, Transition)
		end
		table.sort(List)
	end
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: List (copy), p1 (copy), ButtonVariant (upval), ReportFunction (copy)
		local List1 = {}
		
		for i, Value in List do
			table.insert(List1, {
				text = `{Value} ({p1.transitions[Value].kind})`,
				variant = if i == 1 then ButtonVariant.Emphasis else ButtonVariant.Standard,
				onActivated = function()
					-- upvalues: ReportFunction (upval), Value (copy)
					if ReportFunction ~= nil then
						ReportFunction(Value)
					end
				end
			})
		end
		return List1
	end, { table.concat(List, ","), p1.transitions, ReportFunction })
	
	return ReactModule.createElement(Dialog.Root, { size = DialogSize.Medium }, {
		Title = ReactModule.createElement(Dialog.Title, { text = `Unrenderable node: {p1.nodeType}` }),
		Content = ReactModule.createElement(Dialog.Content, { LayoutOrder = 2 }, {
			Details = ReactModule.createElement(Dialog.Text, { LayoutOrder = 1, Text = formatDetails(p1.details) }),
			NoOutcomes = if #List == 0 then ReactModule.createElement(Dialog.Text, { Text = "(no outcomes declared)", LayoutOrder = 2 }) else nil
		}),
		Actions = ReactModule.createElement(Dialog.Actions, { LayoutOrder = 3, actions = UseMemoResult })
	})
end