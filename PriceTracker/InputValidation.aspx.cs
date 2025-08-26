using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PriceTracker {
    public partial class InputValidation : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {

        }
        protected void btnSubmit_click(object sender, EventArgs e) {
            string message = string.Format("You said your name is {0}, and your age is {1} ,and your email is {2}, and favour color is {3}", nameText.Text, ageText.Text, emailText.Text, FabColorList.SelectedValue);
            ItMessage.Text = message;
        }
    }
}