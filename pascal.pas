unit Buffer9Unit;

interface
  function buffer9(n: Integer): Integer;

implementation

function digitSum(n: Integer): Integer;
begin
  Result := 0;
  n := Abs(n);
  while n > 0 do
  begin
    Result := Result + n mod 10;
    n := n div 10;
  end;
end;

function buffer9(n: Integer): Integer;
begin
  while digitSum(n) <> 9 do
    Inc(n);
  Result := n;
end;

end.
