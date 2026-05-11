<?php

//include database connection
include_once("db_conn.php");

//create user Registration function

function userRegistration($userName,$userEmail,$userPass,$userPhone,$userNic){

    //create database connection
    $db_conn = Connection();

    //data insert query 
    $insertSql = "INSERT INTO user_tbl(user_name,user_email,user_phone,user_nic,user_status)
    VALUES('$userName','$userEmail','$userPhone','$userNic',1);";

    $sqlResult = mysqli_query($db_conn,$insertSql);

    //check database connection errors
    if (mysqli_connect_error()) {
      echo(mysqli_connect_error());
    }

    //if the registration result is success we can feed data into 
    if ($sqlResult > 0) {
        //use MD5 method to our password
        $newPassword = md5($userPass);

        $insertLogin = "INSERT INTO login_tbl(login_email,login_pwd,login_role,login_status)
        VALUES('$userEmail','$newPassword','user',1);";

        $loginResult = mysqli_query($db_conn,$insertLogin);

        //check database connection errors
        if (mysqli_connect_error()) {
        echo(mysqli_connect_error());
      }
      return("Your Registration Success!!!");
    }else {
        return("Please Try Again!!!");
     }
}

//login function 
function Authentication($userName,$userPass){
    //call database connection
    $db_conn = Connection();
    $sqlFetchUser = "SELECT * FROM login_tbl WHERE login_email ='$userName';";
    $sqlResult = mysqli_query($db_conn,$sqlFetchUser);

        //check database connection errors
        if (mysqli_connect_error()) {
                echo(mysqli_connect_error());
        }

        //convert user password into a hash value
        $newPass = md5($userPass);

        //check the number of the rows
        $noRows = mysqli_num_rows($sqlResult); 

        //validating the number of records > 0 or not
        if ($noRows > 0) {
            //fetch the user records
            $rec = mysqli_fetch_assoc($sqlResult);

            //validate the password
            if ($rec['login_pwd'] ==$newPass) {

                //validate the login status
                if ($rec['login_status'] == 1) {
                    if ($rec['login_role']=="admin") {
                        //redirect this user into the admin dashboard
                        header('location:lib/views/dashboards/admin.php'); 
                    }else {
                        //redirect this user into the admin dashboard
                        header('location:lib/views/dashboards/user.php');
                    }
                }else {
                    return("Your Account Has Been Deactivated!");
                }
            }else {
                return("Your Password Is Not Correct|Please Try Again!");
            }
        }else {
            return("No Records Are Found!");
        }



}

function empRegistration($empName,$empEmail,$empNic,$empTel,$empDob){
    $db_conn = Connection();

    $insert = "INSERT INTO emp_tbl(emp_name,emp_email,emp_nic,emp_tel,emp_dob) 
        VALUES('$empName','$empEmail','$empNic','$empTel','$empDob');";
    $result =   mysqli_query($db_conn,$insert);
    if ($result>0) {
        return 1;
    }else {
        return 0; 
    }   
}
?>