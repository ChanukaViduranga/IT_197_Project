<?php

//include function page

include_once('lib/function/userFunction.php');

if (isset($_POST['btnLogin'])) {
    $result = Authentication($_POST['userName'],$_POST['userPass']);
    echo($result);
}
?>




<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CRUD</title>

    <!--Link Bootstrap-->
    
    <link rel="stylesheet" href="css/bootstrap/bootstrap-5.0.2-dist/css/bootstrap.min.css">
</head>
<body style="background-image:url('images/BG 1.jpg')" size ="100hv">
    
    
    <div class="container" style="margin: top 100px;">
    <div class="row">
        <div class="col-md-6">
            <div class="card" style="background-color:rgba(0, 0, 0, 0.5);background-image:url('images/Form 2 bg.jpg')">
                <div class="card-header">
                    Login Section
                </div>
                <div class="card-body">
                    <form action="" method="post">
                        <div class="form-group mt-3">
                            <label for="">Enter your User Name</label>
                            <input type="text" name="userName" id="userName" class="form-control">

                        </div>

                        <div class="form-group mt-3">
                            <label for="">Enter your User Password</label>
                            <input type="password" name="userPass" id="userPass" class="form-control">

                        </div>
                        <div class="form-group mt-3">
                            <input type="submit" value="Login" name="btnLogin" class="btn btn-outline-warning btn">
                        </div>
                    </form>
                </div>

            </div>
            <br><br>

        </div>
        <div class="col-md-6">
            <div class="card" style="background-color:rgba(0, 0, 0, 0.9);background-image:url('images/Form 2 bg.jpg')">
                <div class="card-header">
                    Registration Section
                </div>
                <div class="card-body">
                    <form action="lib/route/user/registration.php" method="post">
                    <div class="form group mt 3">
                        <label for=""> Enter Your Name</label>
                        <input type="text" name="userName" id="userName" class="form-control">
                    </div>       
                        
                    <div class="form group mt 3">
                        <label for=""> Enter Your Email</label>
                        <input type="text" name="userEmail" id="userEmail" class="form-control">
                    </div> 
                    
                    <div class="form group mt 3">
                        <label for=""> Enter Your Password</label>
                        <input type="password" name="userPass" id="userPass" class="form-control">
                    </div>   

                    <div class="form group mt 3">
                        <label for=""> Enter Your Phone Number</label>
                        <input type="text" name="userPhone" id="userPhone" class="form-control">
                    </div>
                    
                    <div class="form group mt 3">
                        <label for=""> Enter Your NIC</label>
                        <input type="text" name="userNic" id="userNic" class="form-control">
                    </div>
                    
                    <div class="form-group mt-3">
                            <input type="submit" name="btnSave" id="btnSave" value="Register" class="btn btn-outline-success btn-sm">
                            <input type="reset" value="Clear" class="btn btn-outline-danger btn-sm">
                        </div>
                    </form>

                </div>

            </div>
            
        </div>
    </div>

    </div>
    
</body>
</html>