module buffer9_mod
  implicit none
contains

  integer function digit_sum(n)
    integer, intent(in) :: n
    integer :: tmp
    digit_sum = 0
    tmp = abs(n)
    do while (tmp > 0)
      digit_sum = digit_sum + mod(tmp, 10)
      tmp = tmp / 10
    end do
  end function digit_sum

  integer function buffer9(n)
    integer, intent(in) :: n
    buffer9 = n
    do while (digit_sum(buffer9) /= 9)
      buffer9 = buffer9 + 1
    end do
  end function buffer9

end module buffer9_mod
