-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local Parent = script.Parent
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local StyleRuleModule = require(Parent.StyleRule)
local _ = require(Parent.Rules.Types)
local _ = require(Foundation.Enums.ColorMode)
local _ = require(Foundation.Enums.Device)
local FlagsModule = require(Foundation.Utility.Flags)
local _ = require(Parent.getOverrideAttributes)
local ScaleValueModule = require(Foundation.Utility.scaleValue)

local function insertRule(List, p1, Tag)
	-- upvalues: ReactModule (copy), StyleRuleModule (copy)
	local Properties = p1.properties
	local Text = "." .. Tag
	local Text1: string = if p1.modifier == nil then "" else ":" .. p1.modifier
	local Text2 = Text .. Text1 .. (if p1.pseudo == nil then "" else " ::" .. p1.pseudo)
	
	if p1.pseudoName ~= nil then
		Text2 ..= " #" .. p1.pseudoName
	end
	if p1.pseudo ~= nil and p1.pseudoName == nil then
		Text2 ..= ", " .. Text .. Text1 .. " > " .. p1.pseudo
	end
	table.insert(List, ReactModule.createElement(StyleRuleModule, {
		key = Text2,
		Priority = p1.priority,
		Selector = Text2,
		properties = Properties
	}))
end

local function updateRuleAttributes(Object, Attributes, p1, p2, p3)
	-- upvalues: FlagsModule (copy), ScaleValueModule (copy)
	local p4 = if FlagsModule.FoundationDisableTokenScaling then 1 else p2 or 1
	
	for _, Value in Attributes or {} do
		local v1 = if p3 then p3[Value.name] else nil
		local ScaleValueModuleResult = ScaleValueModule(if v1 == nil then Value.value else v1, p4)
		
		if p1[Value.name] ~= ScaleValueModuleResult then
			Object:SetAttribute(Value.name, ScaleValueModuleResult)
			p1[Value.name] = ScaleValueModuleResult
		end
	end
end

return function(p5, List, p6, p7, p8, p9)
	-- upvalues: updateRuleAttributes (copy), insertRule (copy)
	local T = {}
	
	for i, _ in List do
		local v2 = p5[i]
		
		if v2 ~= nil then
			if p6 and p7 then
				updateRuleAttributes(p6, v2.attributes, p7, p8, p9)
			end
			insertRule(T, v2, i)
			
			if v2.children then
				for _, Child in v2.children do
					if p6 and p7 then
						updateRuleAttributes(p6, Child.attributes, p7, p8, p9)
					end
					insertRule(T, Child, Child.tag)
				end
			end
		end
	end
	return T
end