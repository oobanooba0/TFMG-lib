---table.lua contains most functions related to manipulating tables
local TFMG_table = {}

function TFMG_table.for_n(table, k_storage, n, fcall) --Some part of me thinks i could integrate the key storage handling into this mod, but then again. I probably shouldnt.
  
  --Start from the beginning if k_storage doesnt exist,
  if k_storage and not table[k_storage] then
    k_storage = nil
  end

  --do the thing n times
  for _ = 1, n do
    local v
    --get next key value pair
    k_storage, v = next(table,k_storage)

    if k_storage then
      fcall(v, k_storage) --call the function with the paramaters
      game.print(k_storage)
    else --this return means that if the end of the table is hit, the function stops.
      return k_storage  --we return k_storage, which is nil, so i guess it could just say nil
    end
  end
  return k_storage --we must return the k storage so that the k storage can be updated, the value inside the function is merely a copy
end
--remember that k_storage becomes nil if we hit the end of the table

function TFMG_table.for_n_of(tbl, from_k, n, callback, _next) --old function for comparison of performance
  -- Bypass if a custom `next` function was provided
  if not _next then
    -- Verify start key exists, else start from scratch
    if from_k and not tbl[from_k] then
      from_k = nil
    end
    -- Use default `next`
    _next = next
  end

  local delete
  local prev
  local abort
  local result = {}

  -- Run `n` times
  for _ = 1, n, 1 do
    local v
    if not delete then
      prev = from_k
    end
    from_k, v = _next(tbl, from_k)
    if delete then
      tbl[delete] = nil
    end

    if from_k then
      result[from_k], delete, abort = callback(v, from_k)
      if delete then
        delete = from_k
      end
      if abort then
        break
      end
    else
      return from_k, result, true
    end
  end

  if delete then
    tbl[delete] = nil
    from_k = prev
  elseif abort then
    from_k = prev
  end
  return from_k, result, false
end

return TFMG_table


