program Drib14;
{$mode objfpc}
uses SysUtils;
var a, b, d: Int64; s: string;

function GCD(x, y: Int64): Int64;
var r: Int64;
begin
  while y <> 0 do
  begin
    r := x mod y;
    x := y;
    y := r
  end;
  GCD := x
end;

function ReadNumber: Int64;
var v: LongInt;
begin
  ReadLn(s);
  if not TryStrToInt(Trim(s), v) then
  begin
    WriteLn('Invalid integer'); Halt(1)
  end;
  ReadNumber := v
end;

begin
  a := ReadNumber;
  b := ReadNumber;
  if b = 0 then
  begin
    WriteLn('Zero denominator'); Halt(1)
  end;
  if b < 0 then begin a := -a; b := -b end;
  d := GCD(Abs(a), b);
  WriteLn(a div d, '/', b div d)
end.
