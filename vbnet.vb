Module Buffer9Module
    Function Buffer9(ByVal n As Integer) As Integer
        While DigitSum(n) <> 9
            n += 1
        End While
        Return n
    End Function

    Private Function DigitSum(ByVal n As Integer) As Integer
        Dim sum As Integer = 0
        n = Math.Abs(n)
        While n > 0
            sum += n Mod 10
            n \= 10
        End While
        Return sum
    End Function
End Module
