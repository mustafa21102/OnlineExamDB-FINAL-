using OnlineExamDB.Entity;
using System;
using System.Linq;

namespace OnlineExamDB
{
    public partial class Profile : System.Web.UI.Page
    {
        private OnlineExamDBEntities db = new OnlineExamDBEntities();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadUserProfile();
            }
        }

        private void LoadUserProfile()
        {
            int userId = Convert.ToInt32(Session["UserID"]);
            var user = db.Users.FirstOrDefault(u => u.UserId == userId);

            if (user != null)
            {
                txtFullName.Text = user.FullName;
                txtEmail.Text = user.Email;
                txtUsername.Text = user.Username;
                lblRole.Text = user.Role;
            }
        }

        protected void btnEdit_Click(object sender, EventArgs e)
        {
            txtFullName.ReadOnly = false;
            txtEmail.ReadOnly = false;
            txtUsername.ReadOnly = false;

            btnSave.Visible = true;
            btnEdit.Visible = false;
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            int userId = Convert.ToInt32(Session["UserID"]);
            var user = db.Users.FirstOrDefault(u => u.UserId == userId);

            if (user != null)
            {
                user.FullName = txtFullName.Text.Trim();
                user.Email = txtEmail.Text.Trim();
                user.Username = txtUsername.Text.Trim();

                db.SaveChanges();
                lblMessage.Text = "Profile updated successfully!";
            }

            txtFullName.ReadOnly = true;
            txtEmail.ReadOnly = true;
            txtUsername.ReadOnly = true;

            btnSave.Visible = false;
            btnEdit.Visible = true;
        }

        protected void btnChangePassword_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/ChangePassword.aspx");
        }
    }
}
