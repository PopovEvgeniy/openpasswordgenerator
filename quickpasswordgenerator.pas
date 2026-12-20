unit quickpasswordgenerator;

{
 This password generation unit was made by Popov Evgeniy Alekseyevich.
 It is distributed under the GNU GENERAL PUBLIC LICENSE (Version 2 or higher).
}

{$IFDEF FPC}
 {$mode objfpc}
{$ENDIF}
{$H+}

interface

uses Math;

function generate_password(const amount:Byte):string;

implementation

function generate_password(const amount:Byte):string;
var position:Byte;
var target:string;
begin
 target:='';
 for position:=1 to amount do
 begin
  target:=target+chr(RandomRange(33,127));
 end;
 Result:=target;
end;

Initialization
 Randomize();
end.

end.
