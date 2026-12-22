local SduiTemplatePreviewDev = script:FindFirstAncestor("SduiTemplatePreviewDev")
local Parent = SduiTemplatePreviewDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local TemplatePreviewMountModule = require(SduiTemplatePreviewDev.TemplatePreviewMount)
local ReactResult = require(Parent.SduiTemplatePreview.Components.TemplatePreview).react()

local function disposeAll(p1)
	local v1: string? = nil
	
	for i = #p1, 1, -1 do
		local Success, Result = pcall(p1[i])
		
		if not Success and v1 == nil then
			v1 = tostring(Result)
		end
	end
	if v1 ~= nil then
		error(v1, 0)
	end
end

return {
	name = "TemplatePreview",
	summary = "TemplatePreview with a ViewModel created at mount and disposed at unmount.",
	roact = TypedReactModule,
	controls = {},
	story = function(_)
		-- upvalues: TypedReactModule (copy), TemplatePreviewMountModule (copy), disposeAll (copy), ReactResult (copy)
		local UseRefResult = TypedReactModule.useRef(nil)
		local _, UseStateResult2 = TypedReactModule.useState(false)
		TypedReactModule.useEffect(function()
			-- upvalues: TemplatePreviewMountModule (upval), disposeAll (upval), UseRefResult (copy), UseStateResult2 (copy)
			local List = {}
			local Success, Result = pcall(TemplatePreviewMountModule, function(p2)
				-- upvalues: List (copy)
				table.insert(List, p2)
			end)
			
			if not Success then
				local Success1, Result1 = pcall(disposeAll, List)
				
				if Success1 then
					error(Result, 0)
				end
				error(`{tostring(Result)} (disposing what it registered also failed: {tostring(Result1)})`, 0)
			end
			UseRefResult.current = Result
			UseStateResult2(true)
			
			return function()
				-- upvalues: disposeAll (upval), List (copy)
				disposeAll(List)
			end
		end, {})
		local Current = UseRefResult.current
		
		return if Current == nil then nil else TypedReactModule.createElement(ReactResult, { viewModel = Current })
	end
}