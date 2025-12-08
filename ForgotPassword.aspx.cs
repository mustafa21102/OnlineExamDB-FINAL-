using OnlineExamDB.Entity;
using System;
using System.Linq;
using System.Net.Mail;

namespace OnlineExamDB
{
    public partial class ForgotPassword : System.Web.UI.Page
    {
        private OnlineExamDBEntities db = new OnlineExamDBEntities();

        protected void Page_Load(object sender, EventArgs e)
        {
            // Page load does not require user to be logged in
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            lblMessage.Text = "";
            string email = txtEmail.Text.Trim();

            if (string.IsNullOrEmpty(email))
            {
                lblMessage.Text = "Please enter your registered email.";
                return;
            }

            var user = db.Users.FirstOrDefault(u => u.Email == email);

            if (user == null)
            {
                lblMessage.Text = "No user found with this email.";
                return;
            }

            // Generate a temporary password
            string tempPassword = GenerateTempPassword();

            // Update password in DB
            user.Password = tempPassword;
            db.SaveChanges();

            // Send email with temporary password
            try
            {
                SendEmail(user.Email, tempPassword);
                lblMessage.CssClass = "text-success";
                lblMessage.Text = "A temporary password has been sent to your email.";
            }
            catch (Exception ex)
            {
                lblMessage.CssClass = "text-danger";
                lblMessage.Text = "Error sending email: " + ex.Message;
            }
        }

        private string GenerateTempPassword(int length = 8)
        {
            const string chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789@#$!";
            var random = new Random();
            return new string(Enumerable.Repeat(chars, length)
                .Select(s => s[random.Next(s.Length)]).ToArray());
        }

        private void SendEmail(string toEmail, string tempPassword)
        {
            // Replace with your SMTP settings
            MailMessage mail = new MailMessage();
            mail.From = new MailAddress("your_email@example.com");
            mail.To.Add(toEmail);
            mail.Subject = "Password Reset - OnlineExamDB";
            mail.Body = $"Your temporary password is: {tempPassword}\nPlease login and change your password immediately.";

            SmtpClient smtp = new SmtpClient("smtp.example.com"); // Your SMTP server
            smtp.Port = 587; // or 25/465 depending on provider
            smtp.Credentials = new System.Net.NetworkCredential("your_email@example.com", "your_email_password");
            smtp.EnableSsl = true;
            smtp.Send(mail);
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Login.aspx");
        }
    }
}
