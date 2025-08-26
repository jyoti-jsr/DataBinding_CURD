using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PriceTracker {
    public partial class ValidationExample : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {

        }

        protected void btnSubmit_Click(object sender, EventArgs e) {
            if (Page.IsValid) { // without this check, if user disables js there is no gurantee the page is valid.
                ltMessage.Text = "Page is valid";
            } else {
                valSummaryForm.Visible = true;
            }
        }
    }
}