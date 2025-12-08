using OnlineExamDB.Entity;
using System;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace OnlineExamDB
{
    // The class name 'Login' matches the Inherits attribute in Login.aspx
    public partial class Login : Page
    {
        // 1. Database Context Initialization
        private OnlineExamDBEntities dbContext = new OnlineExamDBEntities();

        protected void Page_Load(object sender, EventArgs e)
        {
            // Optional: Check if a user is already logged in and redirect
            if (Session["UserId"] != null)
            {
                // Simple redirect if session exists (prevents re-logging in)
                Response.Redirect("~/DefaultHome.aspx");
            }
        }

        // 2. Click event handler for the "Sign In" button (Button1)
        protected void Button1_Click(object sender, EventArgs e)
        {
            // Get user input from the text boxes
            string inputIdentifier = TextBox1.Text.Trim(); // Username or Email
            string inputPassword = TextBox2.Text;          // Plain password

            try
            {
                // 🔑 CS0029 FIX: Using the fully qualified name for User 
                // to resolve the conflict with the OnlineExamDB namespace.
                OnlineExamDB.Entity.Users user = dbContext.Users
                    .FirstOrDefault(u => u.Username == inputIdentifier || u.Email == inputIdentifier);

                if (user != null)
                {
                    // 3. Password Verification (Using plain password as requested)
                    // ⚠️ INSECURE: Replace this line with secure hashing verification for production.
                    if (user.Password == inputPassword)
                    {
                        // 4. Successful Login: Set Session Variables
                        Session["UserId"] = user.UserId;
                        Session["Username"] = user.Username;
                        Session["Role"] = user.Role;

                        // 5. Redirect based on Role
                        RedirectUserByRole(user.Role);
                    }
                    else
                    {
                        // Incorrect Password
                        ShowAlert("Invalid username/email or password.");
                    }
                }
                else
                {
                    // User not found
                    ShowAlert("Invalid username/email or password.");
                }
            }
            catch (Exception ex)
            {
                // Handle potential database or framework errors
                System.Diagnostics.Debug.WriteLine(ex.Message);
                ShowAlert("An internal error occurred during login. Please contact support.");
            }
        }

        // --- Helper Methods ---

        /// <summary>
        /// Handles client-side alerts for error messages.
        /// </summary>
        private void ShowAlert(string message)
        {
            ClientScript.RegisterStartupScript(this.GetType(), "alert", $"alert('{message}');", true);
        }

        /// <summary>
        /// Redirects the user to the appropriate dashboard based on their role.
        /// </summary>
        private void RedirectUserByRole(string role)
        {
            switch (role)
            {
                case "Admin":
                    Response.Redirect("~/Admin/AdminDashboard.aspx");
                    break;
                case "Instructor":
                    Response.Redirect("~/Instructor/InstructorDashboard.aspx");
                    break;
                case "Student":
                    Response.Redirect("~/Student/StudentDashboard.aspx");
                    break;
                default:
                    // Redirects to a default page if the role is not recognized
                    Response.Redirect("~/Default.aspx");
                    break;
            }
        }
    }
}