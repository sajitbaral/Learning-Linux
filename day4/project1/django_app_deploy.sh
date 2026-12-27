#!/bin/bash

<<project1

Deploy a django app with error handling.

project1

code_clone(){
	echo "Cloning the code..."
	git clone https://github.com/xxxxxxxx
	
	echo "File already cloned"
}

installation(){
	echo "Installing required softwares and packages"
	sudo apt-get install docker.io nginx -y
}

#now we have to enable and start system service
required_restarts(){
	sudo chown "$USER" /var/run/docker.sock

	sudo systemctl enable docker
	sudo systemctl enable nginx
}

deploy(){
	echo "Deploying the django app!!!"
	cd django-notes-app 
	docker build -t notes-app .
	docker run -d -p 8000:8000 notes-app:latest
}

if ! code_clone; 
then
	echo "File already cloned"
fi

if ! installation;
then
	echo "Installation error!!"
	exit 1
fi

if ! required_restarts;
then
	echo "System fault"
	exit 1
fi

deploy
