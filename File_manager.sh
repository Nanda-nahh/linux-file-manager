#!/bin/bash
while true
do
    echo ""
    echo "File Manager"
    echo "1. Create File"
    echo "2. create Directory"
    echo "3. Delete File"
    echo "4. Exit"

    read -p "Enter your choice: " choice
    case $choice in

            1)

                read -p "Enter the File name: " filename
                touch $filename
                echo "File created successfully"
                ;;
            2)  

                read -p "Enter the Directory name: " dirname
                mkdir $dirname
                echo "Directory created successfully"
                ;;

            3)

                read -p "Enter file name to delete: " filename
                if [ -f "$filename" ]
                then
                    rm $filename
                    echo "File removed successfully"
                else
                    echo "File does not exist"
                fi
                ;;
            4)
                
                echo "exit..."
                break
                ;;

    esac

done