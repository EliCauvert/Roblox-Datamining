local ScriptService = game:GetService("ScriptService")
local Success = pcall(function()
	-- upvalues: ScriptService (copy)
	return ScriptService:ResolveModulePath(script, "@self")
end)
local list = { "@std", "@rbx" }

return function(Parent, Text: string)
	-- upvalues: list (copy), Success (copy), ScriptService (copy)
	local Parts = Text:split("/")
	local Part = Parts[1]
	
	for _, value in list do
		if Part == value then
			return nil
		end
	end
	if Success then
		return ScriptService:ResolveModulePath(Parent, Text)
	end
	local ChildName = nil
	local Parent1 = Parent
	
	for _, part in Parts do
		if part ~= "" or ChildName == nil then
			if not ChildName and part == "" then
				error("paths beginning with '/' are not supported in sandboxed string requires")
			end
			if Parent1 == Parent then
				if part == "@game" then
					Parent1 = game
					ChildName = part
					continue
				elseif part == "@self" then
					ChildName = part
					continue
				elseif part == "." then
					if not Parent1.Parent then
						error(`could not resolve path (no parent for {Parent1})`)
					end
					Parent1 = Parent1.Parent
					ChildName = part
					continue
				elseif part == ".." then
					if not Parent1.Parent or not Parent1.Parent.Parent then
						error(`could not resolve path part "{part}" relative to {Parent1}`)
					end
					Parent1 = Parent1.Parent.Parent
					ChildName = part
					continue
				end
			end
			if part == ".." then
				if ChildName and ChildName ~= part then
					error("paths including '..' after the beginning are not supported in sandboxed string requires")
				end
				if not Parent1.Parent then
					error(`could not resolve path part "{part}" relative to {Parent1}`)
				end
				Parent1 = Parent1.Parent
			else
				local Part1 = Parent1:FindFirstChild(part)
				
				if not Part1 then
					error(`could not resolve an Instance named "{part}" relative to {Parent1}`)
				end
				Parent1 = Part1
			end
			ChildName = part
		end
	end
	return Parent1
end