read -p "enter username to add: " USERNAME

if id "$USERNAME" &>/dev/null; then
	echo "username already exists"
	exit 1
else
	sudo useradd -m "$USERNAME"
	echo "set password for $USERNAME"
	sudo passwd "$USERNAME"
fi
read -p "add user to sudo group (y/n):" CHOICE

if [ "$CHOICE" == "y" ]; then
	sudo usermod -aG wheel "$USERNAME"
	echo "$USERNAME added to sudo group"
fi

echo "user:$USERNAME added successfully"
