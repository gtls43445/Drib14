program Drib14;

var
  a, b, d: Int64;
  s: string;

function GCD(x, y: Int64): Int64;
var
  r: Int64;
begin
  while y <> 0 do
  begin
    r := x mod y;
    x := y;
    y := r;
  end;
  Result := x;
end;

function ReadNumber: Int64;
var
  v: Integer;
begin
  ReadLn(s);
  if not Integer.TryParse(s, v) then
  begin
    WriteLn('Invalid integer');
    ReadLn;
    Halt;
  end;
  Result := v;
end;

begin
  WriteLn('=== Скорочення дробу ===');
  WriteLn;

  Write('Введіть чисельник: ');
  a := ReadNumber;

  Write('Введіть знаменник: ');
  b := ReadNumber;

  if b = 0 then
  begin
    WriteLn('Zero denominator');
    ReadLn;
    Halt;
  end;

  if b < 0 then
  begin
    a := -a;
    b := -b;
  end;

  d := GCD(Abs(a), b);

  WriteLn;
  WriteLn('Скорочений дріб: ', a div d, '/', b div d);
  WriteLn;
  WriteLn('Натисніть Enter для виходу...');
  ReadLn;
end.
