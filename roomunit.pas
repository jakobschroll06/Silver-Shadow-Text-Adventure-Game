unit roomunit;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils;

type

  { room }

  room = class
     name : string;
     description : string;
     n, e, s, w : integer;
     function getDescription : string;
     constructor create(aName, aDescription : string; dirN, dirE, dirS, dirW : integer);
  end;



implementation

{ room }

function room.getDescription: string;
begin
     result := description;
end;

constructor room.create(aName, aDescription: string; dirN, dirE, dirS,
  dirW: integer);
begin
     inherited create;
     name := aName;
     description := aDescription;
     n := dirN;
     e := dirE;
     s := dirS;
     w := dirW;
end;

end.

