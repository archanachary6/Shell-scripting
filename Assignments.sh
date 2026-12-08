#!/bin/bash

Echo "To check number is positive or negative"
Echo "Enter a number : "
read num
if [ $num -gt 0 ]; then
    echo "The number is positive"
elif [ $num -lt 0 ]; then
    echo "The number is negative"
else
    echo "The number is zero"
fi  
echo " "

echo "To check number is even or odd"
echo "Enter a number : "
read num
if [ $((num%2)) -eq 0 ]; then
    echo "The number is even"
else
    echo "The number is odd"
fi  


echo "  "
echo "to check number is prime or not   "
echo "Enter a number : "    
read num
flag=0
for (( i=2; i<=num/2; i++ ))
do
    if [ $((num%i)) -eq 0 ]; then
        flag=1
        break
    fi
done    
if [ $flag -eq 0 ]; then
    echo "The number is prime"
else
    echo "The number is not prime"
fi
echo "  "

echo "To check number is palindrome or not"
echo "Enter a number : "
read num
temp=$num
rev=0
while [ $temp -gt 0 ]
do
    digit=$((temp%10))
    rev=$((rev*10 + digit))
    temp=$((temp/10))
done
if [ $num -eq $rev ]; then
    echo "The number is palindrome"
else
    echo "The number is not palindrome"
fi  

echo "  "

echo "To check number is Armstrong or not"
echo "Enter a number : "
read num
temp=$num
sum=0
while [ $temp -gt 0 ]               
do
    digit=$((temp%10))
    sum=$((sum + digit**3))
    temp=$((temp/10))
done
if [ $num -eq $sum ]; then
    echo "The number is Armstrong"
else
    echo "The number is not Armstrong"
fi      



