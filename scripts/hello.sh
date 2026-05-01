echo "hello, devOps"
echo "enter a number"
read name
if [ $name -gt 10 ]; then
	echo "the number $name is greater than 10"
else
	echo "the number $name is smallee than 10"
fi
for i in 1 2 3 4 5
do
	echo "number $i"
done
