program adv;

uses roomunit, gameunit;

procedure runGame;

var
  g : game;

begin
  g := game.create;
  g.start;
end;

begin
     runGame;
end.

