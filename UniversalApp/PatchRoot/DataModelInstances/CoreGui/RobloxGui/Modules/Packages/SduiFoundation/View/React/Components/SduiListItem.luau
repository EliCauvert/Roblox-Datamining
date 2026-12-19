local Parent = script:FindFirstAncestor("SduiFoundation").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local List = FoundationModule.List
local IconName = FoundationModule.Enums.IconName

local function _(p1)
	return if p1 == "Checkbox" then "Checkbox" elseif p1 == "Toggle" then "Toggle" elseif p1 == "Radio" then "Radio" else nil
end

local _ = function(IconName1)
	-- upvalues: IconName (copy)
	return if IconName1 == nil then nil else IconName[IconName1] or { iconName = IconName1 }
end

local _ = function(p1, Metadata)
	return if Metadata == nil then p1 or "" else { title = p1 or "", metadata = Metadata }
end

local function inputOf(Input)
	if Input == "Chevron" then
		return "Chevron"
	elseif Input == "None" then
		return "None"
	elseif typeof(Input) == "string" then
		local Checkbox = if Input == "Checkbox" then "Checkbox" elseif Input == "Toggle" then "Toggle" elseif Input == "Radio" then "Radio" else nil
		
		return if Checkbox == nil then nil else { type = Checkbox }
	elseif typeof(Input) ~= "table" then
		return nil
	else
		local Type = Input.type
		local Checkbox = if Type == "Checkbox" then "Checkbox" elseif Type == "Toggle" then "Toggle" elseif Type == "Radio" then "Radio" else nil
		
		if Checkbox == nil then
			return nil
		else
			local OnActivatedFunction = Input.onActivated
			
			return {
				type = Checkbox,
				isChecked = Input.isChecked,
				onActivated = if OnActivatedFunction == nil then nil else function(IsChecked)
					-- upvalues: OnActivatedFunction (copy)
					OnActivatedFunction(nil, nil, { isChecked = IsChecked })
				end
			}
		end
	end
end

return TypedReactModule.memo(function(p1)
	-- upvalues: TypedReactModule (copy), inputOf (copy), List (copy), IconName (copy)
	local LeadingIcon = p1.leadingIcon
	local IconNameEntry = if LeadingIcon == nil then nil else IconName[LeadingIcon] or { iconName = LeadingIcon }
	local Title = p1.title
	local TitleMetadata = p1.titleMetadata
	
	return TypedReactModule.createElement(List.Item, {
		leading = IconNameEntry,
		title = if TitleMetadata == nil then Title or "" else { title = Title or "", metadata = TitleMetadata },
		description = p1.description,
		trailing = p1.trailing,
		onActivated = p1.onActivated,
		input = TypedReactModule.useMemo(function()
			-- upvalues: inputOf (upval), p1 (copy)
			return (inputOf(p1.input))
		end, { p1.input }),
		LayoutOrder = p1.layoutOrder,
		testId = p1.testId
	})
end)