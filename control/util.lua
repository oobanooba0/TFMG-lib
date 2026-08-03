local TFMG = {}
--a collection of basic functions mostly for debug and utility

--debug functions

--print / block
  function TFMG.block(content) --prints a table as a block
    game.print(serpent.block(content))
  end

  function TFMG.line(content) --prints a talbe as a line
    game.print(serpent.line(content))
  end


return TFMG