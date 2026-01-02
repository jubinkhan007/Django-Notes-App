#!/bin/bash

<< task
deploy a django app
and handle the code for errors
task

code_clone(){
	echo "Cloning the django app"
	git clone https://github.com/jubinkhan007/Django-Notes-App.git
}

#install requirements
#
install_requirements(){
	echo "Installing Dependencies"
	sudo apt-get install docker.io nginx -y
}

required_restarts(){
	sudo chown $USER /var/run/docker.sock
	sudo systemctl enable docker
	sudo systemctl enable nginx
	sudo systemctl restart docker
}

deploy(){
	docker build -t notes-app .
        docker run -d -p 8000:8000 notes-app:latest
}
echo "********** Deployment Started **********"
if ! code_clone; then
	echo "The code directory already exists"
	cd Django-Notes-App
fi
if ! install_requirements; then
	echo "Installation falied"
	exit 1
fi

if ! required_restarts; then
	echo "System fault indentified"
	exit 1
fi
deploy
echo "********** Deployment Completed **********"
