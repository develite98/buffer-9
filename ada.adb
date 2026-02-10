function Buffer9(N : Integer) return Integer is
   function Digit_Sum(Num : Integer) return Integer is
      S   : Integer := 0;
      Tmp : Integer := abs(Num);
   begin
      while Tmp > 0 loop
         S := S + Tmp mod 10;
         Tmp := Tmp / 10;
      end loop;
      return S;
   end Digit_Sum;

   Result : Integer := N;
begin
   while Digit_Sum(Result) /= 9 loop
      Result := Result + 1;
   end loop;
   return Result;
end Buffer9;
