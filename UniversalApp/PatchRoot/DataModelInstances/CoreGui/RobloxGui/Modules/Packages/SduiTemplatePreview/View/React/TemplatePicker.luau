local TypedReactModule = require(script:FindFirstAncestor("SduiTemplatePreview").Parent.TypedReact.TypedReact)
local SearchPickerModule = require(script.Parent.SearchPicker)

local function getId(p1)
	return p1.templateId
end

local function getDetail(p1): string
	local Replaced = string.gsub(p1.status, "^TEMPLATE_STATUS_", "")
	
	return if #p1.robloxComponents == 0 then string.lower(Replaced) else `{table.concat(p1.robloxComponents, ", ")}  •  {string.lower(Replaced)}`
end

local function getSearchText(p1): string
	return `{p1.templateId} {table.concat(p1.robloxComponents, " ")} {p1.ownerId} {p1.status}`
end

return function(p1)
	-- upvalues: TypedReactModule (copy), SearchPickerModule (copy), getId (copy), getDetail (copy), getSearchText (copy)
	local OnSelectFunction = p1.onSelect
	
	return TypedReactModule.createElement(SearchPickerModule, {
		placeholder = "Search templates by id, RCT, owner, status",
		label = p1.label,
		entries = p1.entries,
		getId = getId,
		getLabel = getId,
		getDetail = getDetail,
		getSearchText = getSearchText,
		selectedId = p1.selectedId,
		onSelect = function(p2)
			-- upvalues: OnSelectFunction (copy)
			OnSelectFunction(p2.templateId)
		end,
		onClear = function()
			-- upvalues: OnSelectFunction (copy)
			OnSelectFunction(nil)
		end,
		layoutOrder = p1.layoutOrder
	})
end