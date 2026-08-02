---table.lua contains most functions related to manipulating tables
local TFMG_table = {}

function TFMG_table.for_n_of(table,key_storage,n,fcall)
  --prepare local variables

  --do the thing n times
  for _ = 1, n do
    local v

    --get next key value pair
    key_storage, v = next(table,key_storage)

    if key_storage then
      fcall(v, key_storage)
    end



  end
end





return TFMG_table