local Parent = script:FindFirstAncestor("Components").Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SduiCollectionItemFrameViewModule = require(Parent.SduiCollectionItemFrame.Components.SduiCollectionItemFrame.View.React.SduiCollectionItemFrameView)
local _UDim2 = UDim2.new(1, 0, 0, 0)

local function ignoreInstance(_) end

return TypedReactModule.memo(function(p1)
	-- upvalues: TypedReactModule (copy), ignoreInstance (copy), SduiCollectionItemFrameViewModule (copy), _UDim2 (copy)
	local UseRefResult = TypedReactModule.useRef({})
	local Elements = {}
	
	for _, row in p1.rows do
		local Number: number? = tonumber((string.sub(row.identity, 6)))
		
		if Number ~= nil then
			local CurrentEntry = UseRefResult.current[Number]
			
			if CurrentEntry == nil then
				local config = {
					index = Number,
					automaticSize = Enum.AutomaticSize.Y,
					ref = ignoreInstance
				}
				UseRefResult.current[Number] = config
				CurrentEntry = config
			end
			Elements[row.identity] = TypedReactModule.createElement(SduiCollectionItemFrameViewModule, {
				record = CurrentEntry,
				node = row.viewModel,
				size = _UDim2,
				impressionStamp = p1.impressionStamp
			})
		end
	end
	return TypedReactModule.createElement(TypedReactModule.Fragment, nil, Elements)
end)