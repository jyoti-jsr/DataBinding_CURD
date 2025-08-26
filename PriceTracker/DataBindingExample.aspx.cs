using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PriceTracker {
    public partial class DataBindingExample : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            if (!Page.IsPostBack) {
                BindDataToGridView();
            }
        }
       

        protected void btnAddRow_Click(object sender, EventArgs e) {

        }

        protected void gvColors_RowDeleting(object sender, GridViewDeleteEventArgs e) {

        }

        protected void gvColors_RowEditing(object sender, GridViewEditEventArgs e) {
            ltError.Text = string.Empty;
            gvColors.EditIndex = e.NewEditIndex;
            BindDataToGridView();
        }

        protected void gvColors_RowUpdating(object sender, GridViewUpdateEventArgs e) {

        }

        protected void gvColors_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e) {

        }

        public void BindDataToGridView() {
            var connectionFromConfiguration = System.Web.Configuration.WebConfigurationManager.ConnectionStrings["DBConnection"];
            using (SqlConnection dbConnection = new SqlConnection(connectionFromConfiguration.ConnectionString))
                try {
                    dbConnection.Open();
                    ltConnectionSuccessMessage.Text = "Connection successful";
                    SqlCommand command = new SqlCommand("SELECT Id,ColorName,HexCode FROM ColorCodes", dbConnection);
                    SqlDataAdapter dataAdapter = new SqlDataAdapter(command);
                    DataSet dataSet = new DataSet();
                    dataAdapter.Fill(dataSet);
                    if (dataSet.Tables[0].Rows.Count > 0) {
                        gvColors.DataSource = dataSet;
                        gvColors.DataBind();
                    }
                } catch (Exception ex) {
                    ltError.Text = "Error: " + ex.Message;
                } finally {
                    dbConnection.Close();
                    dbConnection.Dispose();
                }
        }
    }
}