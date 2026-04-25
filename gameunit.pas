unit gameunit;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, roomunit;

type

  { game }

  game = class
    private
    map : array[0..3] of room;
    pos : integer;
    public
    procedure start;
    procedure look;
    procedure init;
    procedure n;
    procedure e;
    procedure s;
    procedure w;
    procedure mainLoop;
    constructor create;

  end;



implementation

{ game }

procedure game.start;
var
   i : integer;
   input : char;
begin

     for i := 1 to 5 do
     begin

       writeln('|':9);
     end;
     writeln('    ___/ \___');
     for i := 1 to 10 do
     begin

       writeln('   |- - - - -|');
       writeln('   |=========|');
     end;
      writeln(' __|_________|__');
     for i := 1 to 10 do
     begin

       writeln('|- - - - - - - -|');
       writeln('|===============|');
     end;

  writeln('+----------------------------------+');
  writeln(' THE SLIVER SHAWDOW ':25);
  writeln('+----------------------------------+');
  writeln('1. New Journey');
  writeln('2. Continue');
  writeln('3. Delete Save File');
  writeln('4 Exit');

  writeln('> ');
  readln(input);

  case input of
       '1' : mainLoop;
  end;
end;

procedure game.look;
begin
    writeln(map[pos].name + ' : ' + map[pos].getDescription);
end;

procedure game.init;
begin
     pos := 0;                                             // n   e   s   w
     map[0] := room.create('Louisillve', 'City in Kentucky', 3, 2, 1, -1);
     map[1] := room.create('Nashville', 'City in Tennessee', 0, -1, -1, -1);
     map[2] := room.create('Cincinnati', 'City in Ohio', -1, -1, -1, 0);
     map[3] := room.create('Indianapolis', 'City in Indiana ', -1, -1, 0, -1);


end;

procedure game.n;
begin
     if map[pos].n = -1 then
        writeln('No Room')
     else
     begin
          pos := map[pos].n;
          look();
     end;
end;

procedure game.e;
begin
     if map[pos].e = -1 then
        writeln('No Room')
     else

     begin
          pos := map[pos].e;
          look();
     end;
end;

procedure game.s;
begin
     if map[pos].s = -1 then
        writeln('No Room')
     else
     begin
          pos := map[pos].s;
          look();
     end;
end;

procedure game.w;
begin
     if map[pos].w = -1 then
        writeln('No Room')
     else
     begin
          pos := map[pos].w;
          look();
     end;
end;

procedure game.mainLoop;
var
   input : char;
begin
  writeln('Starting Game');
     repeat
           writeln('> ');
           readln(input);

           case input of
                'n' : n;
                'e' : e;
                's' : s;
                'w' : w;
                'l' : look;
           end;
     until input = 'q';
     writeln('Press any key to end');
     readln;
end;

constructor game.create;
begin
     inherited create;
     init;
end;

end.

