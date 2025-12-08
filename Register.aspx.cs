using OnlineExamDB.Entity;
using System;
using System.Web.UI;
using System.Linq;
using System.Security.Cryptography;
using System.Text;
using System.Web;

namespace OnlineExamDB
{
    public partial class Register : Page
    {
        // 1. Database Context Initialization
        OnlineExamDBEntities dbContext = new OnlineExamDBEntities();

        protected void Page_Load(object sender, EventArgs e)
        {
            // Optional: Logic that runs on page load
        }

        // 2. Click event handler for the "Sign Up" button (Button1)
        protected void Button1_Click(object sender, EventArgs e)
        {
            // ... (Basic validation remains the same)
            if (TextBox4.Text != TextBox5.Text || DropDownList1.SelectedValue == "Select Role")
            {
                return;
            }

            if (dbContext.Users.Any(u => u.Username == TextBox1.Text || u.Email == TextBox2.Text))
            {
                return;
            }

            try
            {
                // 4. Create a new User entity object
                OnlineExamDB.Entity.Users newUser = new OnlineExamDB.Entity.Users();
                // 5. Map data from form controls to the User properties
                newUser.Username = TextBox1.Text.Trim();
                newUser.Email = TextBox2.Text.Trim();
                newUser.FullName = TextBox3.Text.Trim();
                newUser.Role = DropDownList1.SelectedValue;
                newUser.CreatedAt = DateTime.Now;

                // --- MODIFICATION HERE: STORING PLAIN PASSWORD ---

                // 6. Storing the PLAIN password (INSECURE)
                newUser.Password = TextBox4.Text.Trim();

                // 6. (Original Secure Hashing - KEEP THIS FOR PRODUCTION)
                // newUser.Password = HashPassword(TextBox4.Text.Trim());

                // -------------------------------------------------

                // 7. Add the new user to the Users table
                dbContext.Users.Add(newUser);

                // 8. Save the changes to the database
                dbContext.SaveChanges();

                // 9. Redirect to a success page or login page
                Response.Redirect("Login.aspx");
            }
            catch (Exception ex)
            {
                // Handle exceptions
            }
        }

        // NOTE: The HashPassword method is no longer used, but you should keep it 
        // handy for when you secure your application.
        private string HashPassword(string password)
        {
            using (SHA256 sha256 = SHA256.Create())
            {
                byte[] bytes = sha256.ComputeHash(Encoding.UTF8.GetBytes(password));
                StringBuilder builder = new StringBuilder();
                for (int i = 0; i < bytes.Length; i++)
                {
                    builder.Append(bytes[i].ToString("x2"));
                }
                return builder.ToString();
            }
        }
    }
}