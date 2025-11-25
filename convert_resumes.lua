#!/usr/bin/env lua

os.execute("mkdir -p odt")

for file in io.popen('ls markdown/*.md 2>/dev/null'):lines() do
    local basename = file:match("markdown/(.+)%.md$")
    local odt_file = "odt/" .. basename .. ".odt"
    print("Converting: " .. file .. " -> " .. odt_file)
    os.execute(string.format('pandoc "%s" -s -o "%s"', file, odt_file))
end

print("Conversion complete")
