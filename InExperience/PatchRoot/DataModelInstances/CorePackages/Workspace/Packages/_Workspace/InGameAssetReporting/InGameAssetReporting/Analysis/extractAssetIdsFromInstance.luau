-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local _ = require(script:FindFirstAncestor("InGameAssetReporting").Analysis.Types)

function extractAssetIdsFromInstance(Object)
	local Config = {
		Package = {},
		Model = {},
		Image = {},
		Mesh = {},
		Text = {},
		Video = {}
	}
	
	if Object:IsA("PackageLink") and Object.PackageId ~= "" and Object.VersionNumber > 0 then
		table.insert(Config.Package, { id = Object.PackageId, version = Object.VersionNumber })
		
		return Config
	end
	if Object:IsA("Model") and Object.SourceAssetId > 0 then
		table.insert(Config.Model, (tostring(Object.SourceAssetId)))
		
		return Config
	end
	if Object:IsA("MeshPart") and Object.MeshId ~= "" then
		table.insert(Config.Mesh, Object.MeshId)
		
		if Object.TextureID ~= "" then
			table.insert(Config.Image, Object.TextureID)
			
			return Config
		end
	elseif (Object.ClassName == "FileMesh" or Object.ClassName == "SpecialMesh" and Object.MeshType == Enum.MeshType.FileMesh) and Object.MeshId ~= "" then
		table.insert(Config.Mesh, Object.MeshId)
		
		if Object.TextureId ~= "" then
			table.insert(Config.Image, Object.TextureId)
			
			return Config
		end
	else
		if Object:IsA("ImageLabel") and Object.Image ~= "" then
			table.insert(Config.Image, Object.Image)
			
			return Config
		end
		if Object:IsA("ImageButton") then
			if Object.Image ~= "" then
				table.insert(Config.Image, Object.Image)
			end
			if Object.HoverImage ~= "" then
				table.insert(Config.Image, Object.HoverImage)
			end
			if Object.PressedImage ~= "" then
				table.insert(Config.Image, Object.PressedImage)
				
				return Config
			end
		elseif Object:IsA("Decal") and Object.Texture ~= "" then
			table.insert(Config.Image, Object.Texture)
			
			return Config
		elseif Object:IsA("SurfaceAppearance") and Object.ColorMap ~= "" then
			table.insert(Config.Image, Object.ColorMap)
			
			return Config
		elseif Object:IsA("TextLabel") and Object.Text ~= "" and game:GetEngineFeature("ExperienceStateCaptureExperienceChatSupport") then
			table.insert(Config.Text, Object.Text)
			
			return Config
		elseif Object:IsA("TextButton") and Object.Text ~= "" and game:GetEngineFeature("ExperienceStateCaptureExperienceChatSupport") then
			table.insert(Config.Text, Object.Text)
			
			return Config
		elseif Object:IsA("TextBox") and game:GetEngineFeature("ExperienceStateCaptureExperienceChatSupport") then
			if Object.Text ~= "" then
				table.insert(Config.Text, Object.Text)
				
				return Config
			elseif Object.PlaceholderText ~= "" then
				table.insert(Config.Text, Object.PlaceholderText)
				
				return Config
			end
		elseif not Object:IsA("VideoFrame") then
			return nil
		elseif Object.Video ~= "" then
			table.insert(Config.Video, Object.Video)
			
			return Config
		end
	end
	return Config
end

return extractAssetIdsFromInstance