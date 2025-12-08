<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="OnlineExamDB.Register" %>

<!--A Design by W3layouts
   Author: W3layout
   Author URL: http://w3layouts.com
   License: Creative Commons Attribution 3.0 Unported
   License URL: http://creativecommons.org/licenses/by/3.0/
   -->
<!DOCTYPE html>
<html lang="en">
   <head>
      <title>Gaze Sign up & login Form a Flat Responsive Widget Template :: w3layouts </title>
      <!-- Meta tags -->
      <meta name="viewport" content="width=device-width, initial-scale=1" />
      <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
      <meta name="keywords" content="Gaze Sign up & login Form Responsive Widget, Audio and Video players, Login Form Web Template, Flat Pricing Tables, Flat Drop-Downs, Sign-Up Web Templates, Flat Web Templates, Login Sign-up Responsive Web Template, Smartphone Compatible Web Template, Free Web Designs for Nokia, Samsung, LG, Sony Ericsson, Motorola Web Design"
         />
      <script>
          addEventListener("load", function () { setTimeout(hideURLbar, 0); }, false); function hideURLbar() { window.scrollTo(0, 1); }
      </script>
      <!-- Meta tags -->
      <!--stylesheets-->
      <link href="web2/css/auth.css" rel='stylesheet' type='text/css' media="all">
      <!--//style sheet end here-->
      <link href="//fonts.googleapis.com/css?family=Source+Sans+Pro:400,600,700" rel="stylesheet">
   </head>
   <body>
       <div class="art-left-w3ls">
            <h1 class="header-w3ls">
               Exam Portal Sign In
            </h1>
       </div>
    <div class="mid-class">
        <div class="Main-Box">
            <h2>Sign In and Sign Up</h2>
            <form action="#" method="post" runat="server">
                <div class="main">                                
                    <div class="form-left-to-w3l">
                        <asp:TextBox ID="TextBox1" runat="server" placeholder="Username" required=""></asp:TextBox>
                    </div>
                    <div class="form-left-to-w3l ">
                        <asp:TextBox ID="TextBox2" runat="server" placeholder="Email" required=""></asp:TextBox>
                    </div>
                    <div class="form-left-to-w3l">
                        <asp:TextBox ID="TextBox3" runat="server" placeholder="Full Name" required=""></asp:TextBox>
                    </div>
                    <div class="form-left-to-w3l">
                        <asp:TextBox ID="TextBox4" runat="server" TextMode="Password" placeholder="Password" required=""></asp:TextBox>
                    </div>
                    <div class="form-left-to-w3l margin-zero">
                        <asp:TextBox ID="TextBox5" runat="server" TextMode="Password" placeholder="Confirm Password" required=""></asp:TextBox>
                    </div>
                    <br />
                    <div class="form-left-to-w3l">
                        <asp:DropDownList ID="DropDownList1" runat="server" CssClass="form-control">
                            <asp:ListItem Value="Select Role">Select Role</asp:ListItem>
                            <asp:ListItem Text="Student" Value="Student"></asp:ListItem>
                            <asp:ListItem Text="Instructor" Value="Instructor"></asp:ListItem>
                            <asp:ListItem Text="Admin" Value="Admin"></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <br />
                    <div class="btnn">
                        <asp:Button ID="Button1" runat="server" Text="Sign Up" CssClass="btnn-style" OnClick="Button1_Click"></asp:Button>
                        <br>
                    </div>
                    <p>Already have an account?</p>
                    <a href="Login.aspx">Sign In Here</a>
                </div>
            </form>
            <div class="clear"></div>
        </div>
        <a class="close" href="#">&times;</a>
    </div>
      <footer class="bottem-wthree-footer">
         <p>
            © Exam Portal Sign Up & Login Form. All Rights Reserved |
         </p>
      </footer>
   </body>
</html>