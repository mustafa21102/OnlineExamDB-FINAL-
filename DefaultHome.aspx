<%@ Page Title="" Language="C#" MasterPageFile="~/User.Master" AutoEventWireup="true" CodeBehind="DefaultHome.aspx.cs" Inherits="OnlineExamDB.DefaultHome" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <!-- Link the same CSS as login page -->
    <link href="web2/css/auth.css" rel="stylesheet" type="text/css" />
    <link href="//fonts.googleapis.com/css?family=Source+Sans+Pro:400,600,700" rel="stylesheet">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="mid-class">
        <div class="Main-Box">
            <h2>Sign In and Sign Up</h2>
            <div class="main">
                <!-- Sign In Section -->
                <div class="form-left-to-w3l">
                    <p>If You Already Have an Account</p>
                    <br />
                    <asp:Button ID="btnSignIn" runat="server" Text="Sign In" PostBackUrl="~/Login.aspx" CssClass="btn btn-warning" />
                </div>
                <!-- Sign Up Section -->
                <div class="form-left-to-w3l">
                    <p>If You Don't Have an Account</p>
                    <br />
                    <asp:Button ID="btnSignUp" runat="server" Text="Sign Up" PostBackUrl="~/Register.aspx" CssClass="btn btn-success" />
                </div>
                <div class="clear"></div>
            </div>
        </div>
        <div class="art-left-w3ls">
            <h1 class="header-w3ls">
                Exam Portal Sign In & Sign Up
            </h1>
        </div>
    </div>

    <footer class="bottem-wthree-footer">
        <p>© Exam Portal Sign Up & Login Form. All Rights Reserved |</p>
    </footer>
</asp:Content>
