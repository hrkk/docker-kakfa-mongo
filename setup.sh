#!/bin/bash

printf 'Checking for dangling volumes.\n'
danglingVolumes=`docker volume ls -qf dangling=true | wc -l`
if [ $danglingVolumes -gt 0 ]
then
  printf "You have %s dangling volumes\n" $danglingVolumes
  printf "Deleting volumes\n"
  docker volume rm $(docker volume ls -qf dangling=true)
fi

docker compose up -d