using OnlineExamDB.Entity;
using System;
using System.Linq;

namespace OnlineExamDB
{
    public partial class ChangePassword : System.Web.UI.Page
    {
        private OnlineExamDBEntities db = new OnlineExamDBEntities();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }
        }

        protected void btnChange_Click(object sender, EventArgs e)
        {
            lblMessage.Text = "";
            int userId = Convert.ToInt32(Session["UserID"]);

            var user = db.Users.FirstOrDefault(u => u.UserId == userId);

            if (user == null)
            {
                lblMessage.Text = "User not found.";
                return;
            }

            if (user.Password != txtCurrentPassword.Text)
            {
                lblMessage.Text = "Current password is incorrect.";
                return;
            }

            if (string.IsNullOrWhiteSpace(txtNewPassword.Text))
            {
                lblMessage.Text = "New password cannot be empty.";
                return;
            }

            if (txtNewPassword.Text != txtConfirmPassword.Text)
            {
                lblMessage.Text = "New password and confirm password do not match.";
                return;
            }

            // Update password
            user.Password = txtNewPassword.Text;
            db.SaveChanges();

            lblMessage.CssClass = "text-success";
            lblMessage.Text = "Password changed successfully!";
            ClearFields();
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Profile.aspx");
        }

        private void ClearFields()
        {
            txtCurrentPassword.Text = "";
            txtNewPassword.Text = "";
            txtConfirmPassword.Text = "";
        }
    }
}
