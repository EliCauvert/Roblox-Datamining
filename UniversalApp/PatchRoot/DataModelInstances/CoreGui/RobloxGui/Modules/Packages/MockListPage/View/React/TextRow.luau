local Parent = script:FindFirstAncestor("MockListPage").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local RowFrameModule = require(script.Parent.RowFrame)

return function(p1)
	-- upvalues: TypedReactModule (copy), RowFrameModule (copy), FoundationModule (copy)
	local Item = p1.item
	
	if Item.kind == "text" then
		local View = Item.view
		
		return TypedReactModule.createElement(RowFrameModule, {
			impressions = View.impressions,
			testId = `MockListPageRow_{p1.item.key}`,
			children = TypedReactModule.createElement(FoundationModule.Text, {
				tag = "auto-xy text-body-large content-default",
				testId = "MockListText",
				Text = View.text
			})
		})
	else
		return nil
	end
end