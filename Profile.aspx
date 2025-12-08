<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="OnlineExamDB.Profile" %>


<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>User Profile</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="container mt-5">
            <div class="card shadow">
                <div class="card-header bg-primary text-white">
                    <h3 class="mb-0">User Profile</h3>
                </div>
                <div class="card-body">

                    <!-- Role Info -->
                    <h5 class="text-muted">Role: <asp:Label ID="lblRole" runat="server"></asp:Label></h5>
                    <hr />

                    <!-- Personal Details -->
                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label class="form-label">Full Name</label>
                            <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label">Email</label>
                            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                        </div>
                    </div>

                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label class="form-label">Username</label>
                            <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                        </div>
                    </div>

                    <hr />

                    <!-- Action Buttons -->
                    <asp:Button ID="btnChangePassword" runat="server" CssClass="btn btn-warning" Text="Change Password" OnClick="btnChangePassword_Click" />
                    <asp:Button ID="btnEdit" runat="server" CssClass="btn btn-primary ms-2" Text="Edit Profile" OnClick="btnEdit_Click" />
                    <asp:Button ID="btnSave" runat="server" CssClass="btn btn-success ms-2" Text="Save" OnClick="btnSave_Click" Visible="false" />

                    <asp:Label ID="lblMessage" runat="server" CssClass="text-success ms-3"></asp:Label>

                </div>
            </div>
        </div>
    </form>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
