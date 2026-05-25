use aiken/collection/list
use aiken/math
use aiken/primitive/bytearray

fn an(n: Int, m: Int) -> Int {
  let a = m / n
  a * n
}

fn addTwoDigits(n: Int) -> Int {
  if n == 0 {
    0
  } else {
    n % 10 + addTwoDigits(n / 10)
  }
}

pub fn add_two_digits(n: Int) -> Int {
  addTwoDigits(n)
}

test test1() {
  addTwoDigits(29) == 11
}

fn year(x: Int) -> Int {
  if x % 100 == 0 {
    x / 100
  } else {
    x / 100 + 1
  }
}

fn zero(so: Int) -> Bool {
  so == 0
}

fn sumlist(list: List<Int>) -> Int {
  when list is {
    [] -> 0
    [x, ..list] -> x + sumlist(list)
  }
}

fn checkPalindrome(inputString: ByteArray) -> Bool {
  let inputStringReverse: ByteArray =
    bytearray.reduce(inputString, #[], bytearray.push)
  inputString == inputStringReverse
}

test centuryFromYear() {
  year(2001) == 21
}

test so_0() {
  zero(0)
}

test sum() {
  sumlist([1, 2, 3, 4]) == 10
}

test check() {
  checkPalindrome("adada") == True
}
