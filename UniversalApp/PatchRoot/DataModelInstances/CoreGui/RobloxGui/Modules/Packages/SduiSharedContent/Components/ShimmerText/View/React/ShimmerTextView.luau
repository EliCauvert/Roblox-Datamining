local Parent = script:FindFirstAncestor("Components").Parent.Parent
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SduiTextModule = require(Parent.SduiFoundation.Generated.View.React.Components.SduiText)
local UseShimmerBindingModule = require(script.Parent.useShimmerBinding)
local _Color3 = Color3.new(1, 1, 1)

local function _(p1, p2, p3)
	if p1 == nil or getmetatable(p1) ~= nil then
		return p2, p3
	else
		return p1.Color3 or p2, p1.Transparency or p3
	end
end

return function(Tbl)
	-- upvalues: TypedFoundationHooksReactModule (copy), UseShimmerBindingModule (copy), TypedReactModule (copy), SduiTextModule (copy), _Color3 (copy)
	local Default = TypedFoundationHooksReactModule.useTokens().Color.Content.Default
	local TextStyle = Tbl.textStyle
	local DefaultColor3 = Default.Color3
	local Transparency = Default.Transparency
	local DefaultColor = nil
	local Transparency1 = nil
	
	if TextStyle == nil or getmetatable(TextStyle) ~= nil then
		DefaultColor = DefaultColor3
		Transparency1 = Transparency
	else
		DefaultColor = TextStyle.Color3 or DefaultColor3
		Transparency1 = TextStyle.Transparency or Transparency
	end
	local UseShimmerBindingModuleResult = UseShimmerBindingModule(Tbl.isShimmerEnabled, Tbl.animationSpeed, Tbl.gradientOffset, DefaultColor, Transparency1)
	local Copy = table.clone(Tbl)
	Copy.animationSpeed = nil
	Copy.gradientOffset = nil
	Copy.isShimmerEnabled = nil
	Copy.children = nil
	
	if UseShimmerBindingModuleResult.mode == "plain" then
		return TypedReactModule.createElement(SduiTextModule, Copy, Tbl.children)
	elseif UseShimmerBindingModuleResult.mode == "pulse" then
		Copy.textStyle = UseShimmerBindingModuleResult.pulseStyle
		
		return TypedReactModule.createElement(SduiTextModule, Copy, Tbl.children)
	else
		Copy.textStyle = { Color3 = _Color3, Transparency = Transparency1 }
		
		return TypedReactModule.createElement(SduiTextModule, Copy, {
			Content = TypedReactModule.createElement(TypedReactModule.Fragment, nil, Tbl.children),
			ShimmerGradient = TypedReactModule.createElement("UIGradient", {
				Rotation = 15,
				Color = UseShimmerBindingModuleResult.gradient,
				Offset = UseShimmerBindingModuleResult.offset
			})
		})
	end
end