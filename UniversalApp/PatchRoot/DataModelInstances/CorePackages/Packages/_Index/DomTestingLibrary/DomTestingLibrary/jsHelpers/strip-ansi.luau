return function(Text: string): string
	return (string.gsub(Text, "[\27\155][][()#;?%d]*[A-PRZcf-ntqry=><~]", ""))
end