using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace practical_4
{
    public partial class online_event_registration : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LabelStatus.Text = "";
            }
        }


        // Gender Validation
        protected void CustomValidator1_ServerValidate(
            object source,
            ServerValidateEventArgs args)
        {
            args.IsValid = RadioButton1.Checked || RadioButton2.Checked;
        }


        // Skills Validation
        protected void CustomValidator2_ServerValidate(
            object source,
            ServerValidateEventArgs args)
        {
            args.IsValid =
                CheckBox2.Checked ||
                CheckBox3.Checked ||
                CheckBox4.Checked ||
                CheckBox5.Checked;
        }


        // Terms Validation
        protected void CustomValidator3_ServerValidate(
            object source,
            ServerValidateEventArgs args)
        {
            args.IsValid = CheckBox6.Checked;
        }


        // Submit Button
        protected void Button1_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                LabelStatus.Text =
                    "Registration submitted successfully!";
            }
            else
            {
                LabelStatus.Text = "";
            }
        }


        // Clear Button
        protected void Button2_Click(object sender, EventArgs e)
        {
            TextBox2.Text = "";
            TextBox4.Text = "";
            TextBox5.Text = "";
            TextBox6.Text = "";
            TextBox7.Text = "";

            RadioButtonList1.ClearSelection();

            DropDownList1.SelectedIndex = 0;

            RadioButton1.Checked = false;
            RadioButton2.Checked = false;

            CheckBox2.Checked = false;
            CheckBox3.Checked = false;
            CheckBox4.Checked = false;
            CheckBox5.Checked = false;

            CheckBox6.Checked = false;

            LabelStatus.Text = "";
        }
    }
}