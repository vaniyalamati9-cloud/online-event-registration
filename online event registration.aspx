<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="online event registration.aspx.cs"
    Inherits="practical_4.online_event_registration" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">
    <title>Online Event Registration</title>

    <style type="text/css">

        body {
            font-family: Arial, sans-serif;
            background-color: #f2f2f2;
        }

        .container {
            width: 600px;
            margin: 30px auto;
            background-color: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0px 0px 10px #aaa;
        }

        h2 {
            text-align: center;
            color: #333;
        }

        .row {
            margin-bottom: 15px;
        }

        .label {
            display: inline-block;
            width: 130px;
            font-weight: bold;
            vertical-align: top;
        }

        .textbox {
            width: 250px;
            padding: 5px;
        }

        .error {
            color: red;
            font-size: 12px;
            margin-left: 5px;
        }

        .button {
            padding: 8px 25px;
            margin-right: 10px;
            cursor: pointer;
        }

        .success {
            color: green;
            font-weight: bold;
        }

    </style>
</head>

<body>

<form id="form1" runat="server">

<div class="container">

    <h2>Online Event Registration Form</h2>

    <!-- Full Name -->

    <div class="row">

        <span class="label">Full Name:</span>

        <asp:TextBox ID="TextBox2"
            runat="server"
            CssClass="textbox">
        </asp:TextBox>

        <asp:RequiredFieldValidator
            ID="RequiredFieldValidator1"
            runat="server"
            ControlToValidate="TextBox2"
            ErrorMessage="Enter your name"
            CssClass="error"
            Display="Dynamic">
        </asp:RequiredFieldValidator>

    </div>


    <!-- Phone Number -->

    <div class="row">

        <span class="label">Phone No:</span>

        <asp:TextBox ID="TextBox4"
            runat="server"
            CssClass="textbox">
        </asp:TextBox>

        <asp:RequiredFieldValidator
            ID="RequiredFieldValidator2"
            runat="server"
            ControlToValidate="TextBox4"
            ErrorMessage="Enter phone number"
            CssClass="error"
            Display="Dynamic">
        </asp:RequiredFieldValidator>

        <asp:RegularExpressionValidator
            ID="RegularExpressionValidator1"
            runat="server"
            ControlToValidate="TextBox4"
            ValidationExpression="^[0-9]{10}$"
            ErrorMessage="Enter valid 10 digit number"
            CssClass="error"
            Display="Dynamic">
        </asp:RegularExpressionValidator>

    </div>


    <!-- Email -->

    <div class="row">

        <span class="label">Email ID:</span>

        <asp:TextBox ID="TextBox5"
            runat="server"
            CssClass="textbox">
        </asp:TextBox>

        <asp:RequiredFieldValidator
            ID="RequiredFieldValidator3"
            runat="server"
            ControlToValidate="TextBox5"
            ErrorMessage="Enter email"
            CssClass="error"
            Display="Dynamic">
        </asp:RequiredFieldValidator>

        <asp:RegularExpressionValidator
            ID="RegularExpressionValidator2"
            runat="server"
            ControlToValidate="TextBox5"
            ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
            ErrorMessage="Enter valid email"
            CssClass="error"
            Display="Dynamic">
        </asp:RegularExpressionValidator>

    </div>


    <!-- College -->

    <div class="row">

        <span class="label">College:</span>

        <asp:TextBox ID="TextBox6"
            runat="server"
            CssClass="textbox">
        </asp:TextBox>

        <asp:RequiredFieldValidator
            ID="RequiredFieldValidator4"
            runat="server"
            ControlToValidate="TextBox6"
            ErrorMessage="Enter college name"
            CssClass="error"
            Display="Dynamic">
        </asp:RequiredFieldValidator>

    </div>


    <!-- Department -->

    <div class="row">

        <span class="label">Department:</span>

        <asp:RadioButtonList
            ID="RadioButtonList1"
            runat="server">

            <asp:ListItem>Computer</asp:ListItem>
            <asp:ListItem>Mechanical</asp:ListItem>
            <asp:ListItem>AI-ML</asp:ListItem>
            <asp:ListItem>Cyber</asp:ListItem>

        </asp:RadioButtonList>

        <asp:RequiredFieldValidator
            ID="RequiredFieldValidator5"
            runat="server"
            ControlToValidate="RadioButtonList1"
            ErrorMessage="Select department"
            CssClass="error"
            Display="Dynamic">
        </asp:RequiredFieldValidator>

    </div>


    <!-- Event -->

    <div class="row">

        <span class="label">Event:</span>

        <asp:DropDownList
            ID="DropDownList1"
            runat="server">

            <asp:ListItem Text="-- Select Event --" Value=""></asp:ListItem>
            <asp:ListItem Text="Technical Fest" Value="Technical Fest"></asp:ListItem>
            <asp:ListItem Text="Workshop" Value="Workshop"></asp:ListItem>
            <asp:ListItem Text="Hackathon" Value="Hackathon"></asp:ListItem>
            <asp:ListItem Text="Cultural Event" Value="Cultural Event"></asp:ListItem>

        </asp:DropDownList>

        <asp:RequiredFieldValidator
            ID="RequiredFieldValidator6"
            runat="server"
            ControlToValidate="DropDownList1"
            InitialValue=""
            ErrorMessage="Select an event"
            CssClass="error"
            Display="Dynamic">
        </asp:RequiredFieldValidator>

    </div>


    <!-- Gender -->

    <div class="row">

        <span class="label">Gender:</span>

        <asp:RadioButton
            ID="RadioButton1"
            runat="server"
            GroupName="Gender"
            Text="Male" />

        &nbsp;&nbsp;

        <asp:RadioButton
            ID="RadioButton2"
            runat="server"
            GroupName="Gender"
            Text="Female" />

        <asp:CustomValidator
            ID="CustomValidator1"
            runat="server"
            ErrorMessage="Select gender"
            CssClass="error"
            Display="Dynamic"
            OnServerValidate="CustomValidator1_ServerValidate">
        </asp:CustomValidator>

    </div>


    <!-- Skills -->

    <div class="row">

        <span class="label">Skills:</span>

        <asp:CheckBox
            ID="CheckBox2"
            runat="server"
            Text="C#" />

        &nbsp;

        <asp:CheckBox
            ID="CheckBox3"
            runat="server"
            Text="Python" />

        &nbsp;

        <asp:CheckBox
            ID="CheckBox4"
            runat="server"
            Text="Java" />

        &nbsp;

        <asp:CheckBox
            ID="CheckBox5"
            runat="server"
            Text="AI" />

        <asp:CustomValidator
            ID="CustomValidator2"
            runat="server"
            ErrorMessage="Select at least one skill"
            CssClass="error"
            Display="Dynamic"
            OnServerValidate="CustomValidator2_ServerValidate">
        </asp:CustomValidator>

    </div>


    <!-- Address -->

    <div class="row">

        <span class="label">Address:</span>

        <asp:TextBox
            ID="TextBox7"
            runat="server"
            Height="70px"
            Width="250px"
            TextMode="MultiLine">
        </asp:TextBox>

        <asp:RequiredFieldValidator
            ID="RequiredFieldValidator7"
            runat="server"
            ControlToValidate="TextBox7"
            ErrorMessage="Enter address"
            CssClass="error"
            Display="Dynamic">
        </asp:RequiredFieldValidator>

    </div>


    <!-- Terms -->

    <div class="row">

        <span class="label">Terms:</span>

        <asp:CheckBox
            ID="CheckBox6"
            runat="server"
            Text="I agree to the terms and conditions" />

        <asp:CustomValidator
            ID="CustomValidator3"
            runat="server"
            ErrorMessage="Accept the terms"
            CssClass="error"
            Display="Dynamic"
            OnServerValidate="CustomValidator3_ServerValidate">
        </asp:CustomValidator>

    </div>


    <!-- Buttons -->

    <div class="row">

        <span class="label"></span>

        <asp:Button
            ID="Button1"
            runat="server"
            Text="Submit"
            CssClass="button"
            OnClick="Button1_Click" />

        <asp:Button
            ID="Button2"
            runat="server"
            Text="Clear"
            CssClass="button"
            CausesValidation="false"
            OnClick="Button2_Click" />

    </div>


    <!-- Success Message -->

    <asp:Label
        ID="LabelStatus"
        runat="server"
        CssClass="success">
    </asp:Label>

</div>

</form>

</body>
</html>