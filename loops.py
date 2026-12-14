#18. Print Numbers from 1 to 100 Using for

for i in range(1, 101):
 print(i)

#19. Print Numbers from 100 to 1 Using while

i = 100
while i >= 1:
 print(i)
 i -= 1


#20. Print Even Numbers Between 1 and 50

for i in range(1, 51):
 if i % 2 == 0:
 print(i)


#21. Multiplication Table

number = int(input("Enter a number: "))
for i in range(1, 11):
 print(f"{number} x {i} = {number * i}")