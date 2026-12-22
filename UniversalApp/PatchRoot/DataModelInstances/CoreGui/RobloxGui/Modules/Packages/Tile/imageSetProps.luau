return function(Image)
	return if typeof(Image) == "table" then {
		Image = Image.Image,
		imageRect = {
			offset = Image.ImageRectOffset,
			size = Image.ImageRectSize
		}
	} else { Image = Image }
end