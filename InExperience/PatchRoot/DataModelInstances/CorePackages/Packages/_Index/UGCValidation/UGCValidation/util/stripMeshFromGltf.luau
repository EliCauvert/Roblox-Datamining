-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local HttpService = game:GetService("HttpService")

return function(Input)
	-- upvalues: HttpService (copy)
	local Data = HttpService:JSONDecode(Input)
	Data.meshes = nil
	Data.materials = nil
	Data.textures = nil
	Data.images = nil
	Data.skins = nil
	
	if Data.nodes then
		local Nodes = {}
		local T = {}
		local T1 = {}
		
		for i, Node in ipairs(Data.nodes) do
			if Node.name and string.find(Node.name, "_Geo$") then
				T1[i] = true
			end
		end
		local Count = 0
		
		for i, Node1 in ipairs(Data.nodes) do
			if not T1[i] then
				Node1.mesh = nil
				Node1.skin = nil
				
				if Node1.children then
					local List = {}
					
					for _, Child in ipairs(Node1.children) do
						if not T1[Child + 1] then
							table.insert(List, Child)
						end
					end
					Node1.children = if #List > 0 then List else nil
				end
				table.insert(Nodes, Node1)
				T[i] = Count
				Count += 1
			end
		end
		for _, Node2 in ipairs(Nodes) do
			if Node2.children then
				for i, Child in ipairs(Node2.children) do
					local A = Child + 1
					
					if T[A] then
						Node2.children[i] = T[A]
					end
				end
			end
		end
		if Data.animations then
			for _, Animation in ipairs(Data.animations) do
				if Animation.channels then
					for _, Channel in ipairs(Animation.channels) do
						if Channel.target and Channel.target.node then
							local NewNode = Channel.target.node + 1
							
							if T[NewNode] then
								Channel.target.node = T[NewNode]
							end
						end
					end
				end
			end
		end
		if Data.scenes then
			for _, Scene in ipairs(Data.scenes) do
				if Scene.nodes then
					local Nodes1 = {}
					
					for _, Node3 in ipairs(Scene.nodes) do
						local B = Node3 + 1
						
						if T[B] then
							table.insert(Nodes1, T[B])
						end
					end
					Scene.nodes = Nodes1
				end
			end
		end
		Data.nodes = Nodes
	end
	return HttpService:JSONEncode(Data)
end