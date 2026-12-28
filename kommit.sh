#!/bin/bash

# # Grab input variables
while getopts u:e:t: flag
do
    case "${flag}" in
        u) GITHUB_USERNAME=${OPTARG};;
        e) GITHUB_EMAIL=${OPTARG};;
        t) GITHUB_TOKEN=${OPTARG};;
    esac
done

echo "Github Username: $GITHUB_USERNAME"
echo "Github Email: $GITHUB_EMAIL"
echo "Github Token: $GITHUB_TOKEN"

git config --global user.email ${GITHUB_EMAIL}
git config --global user.name ${GITHUB_USERNAME}

# # Set variables for the script
GITHUB_ORIGIN="https://${GITHUB_USERNAME}:${GITHUB_TOKEN}@github.com/${GITHUB_USERNAME}/kommit-king.git"
SCRIPT_DIR=$( dirname -- "$( readlink -f -- "$0"; )"; )
FILE_PATH="$SCRIPT_DIR/kommit.sh"
RUN_EVERY='*/10 * * * *'
CRONJOB="$RUN_EVERY $FILE_PATH -u ${GITHUB_USERNAME} -t ${GITHUB_TOKEN}"
NOW=$(date +"%Y%m%d%H%M%S")
CRONTAB=$(crontab -l)

cd $SCRIPT_DIR
if [[ "$CRONTAB" == *"$CRONJOB"* ]]; 
then
  echo "Doing nothing (:"
else
    # # Cron has not been set. First run
    ##### ##### ##### #####  #####  #####
    # # Grant permissions to the script
    sudo chmod +x $FILE_PATH
    # Create the privatre repo
    gh repo create kommit-king --private
    git init
    # # Add cronjob to crontab
    crontab -l > mycron
    echo "$CRONJOB">> mycron
    crontab mycron
    rm mycron
fi


# # Delete the line with the time
sed -i '' -e '$ d' kommit.sh
# # Add the current time to the bottom
sh -c "echo '# $NOW' >> kommit.sh"

# # Just incase a seperate origin was set
git remote remove origin
git remote add origin "${GITHUB_ORIGIN}"

# # Add new changes & commit them & push them
git add .
git commit -m $NOW
git branch -M main
git push -u origin main --force


# 20261013160001
# 20261013161002
# 20261014173001
# 20261015042001
# 20261016041001
# 20261016234001
# 20261017060001
# 20261018121001
# 20261020143001
# 20261021132001
# 20261024071001
# 20261027001001
# 20261028015001
# 20261028084001
# 20261030152001
# 20261031033001
# 20261101014001
# 20261102114001
# 20261105071001
# 20261105204001
# 20261106162001
# 20261106192001
# 20261107005001
# 20261107024001
# 20261108105001
# 20261113070001
# 20261113235001
# 20261114224001
# 20261117070001
# 20261118221001
# 20261120111001
# 20261120122001
# 20261122014001
# 20261122060001
# 20261124031001
# 20261125060001
# 20261125080001
# 20261125151001
# 20261127075001
# 20261127235001
# 20261128203001
# 20261129235001
# 20261201125002
# 20261202111001
# 20261203183001
# 20261204071001
# 20261206143001
# 20261207200001
# 20261207225001
# 20261208010001
# 20261208155001
# 20261209005001
# 20261209182001
# 20261209191001
# 20261210064001
# 20261210070001
# 20261210071001
# 20261210072001
# 20261210074001
# 20261210075001
# 20261210082001
# 20261210140001
# 20261211055001
# 20261212061001
# 20261213172001
# 20261214064001
# 20261214080001
# 20261215064001
# 20261217020001
# 20261217132001
# 20261218031001
# 20261218141001
# 20261221151001
# 20261221211001
# 20261224112001
# 20261226102001
# 20261226112001
# 20261227024001
# 20261227080001
# 20261228003001
# 20261228013001
# 20261228175001
# 20261228181001
# 20261228183001
# 20261228183001
