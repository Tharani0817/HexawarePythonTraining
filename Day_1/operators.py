#06. Arithmetic Operators

a = int(input("Enter first number: "))
b = int(input("Enter second number: "))
print("Addition:", a + b)
print("Subtraction:", a - b)
print("Multiplication:", a * b)
if b != 0:
 print("Division:", a / b)
 print("Modulus:", a % b)
else:
 print("Cannot divide by zero")

 #07. Area and Perimeter of a Rectangle

length = float(input("Enter length: "))
width = float(input("Enter width: "))
area = length * width
perimeter = 2 * (length + width)
print("Area:", area)
print("Perimeter:", perimeter)

#08. Shopping Bill Calculation

product = input("Enter product name: ")
price = float(input("Enter product price: "))
quantity = int(input("Enter quantity: "))
total = price * quantity
print("Product:", product)
print("Total bill:", total)


#09. Membership Operators

fruits = ["Apple", "Mango", "Banana", "Orange"]
fruit = input("Enter fruit name: ")
if fruit in fruits:
 print("Fruit is available")
else:
 print("Fruit is not available")

#10. Bitwise Operators

a = int(input("Enter first number: "))
b = int(input("Enter second number: "))
print("AND:", a & b)
print("OR:", a | b)
print("XOR:", a ^ b)
print("Left Shift:", a << 1)
print("Right Shift:", a >> 1)


