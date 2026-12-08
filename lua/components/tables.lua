local M = {}
local function tables_concat(t1, t2)
	for i = 1, #t2 do
		t1[#t1 + 1] = t2[i]
	end
	return t1
end

M.tables_concat = tables_concat
return M
