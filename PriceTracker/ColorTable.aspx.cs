using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PriceTracker {
    public partial class ColorTable : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            if (!Page.IsPostBack) {
                BindDataToGridView();
            }

        }


        protected void gvColors_RowDeleting(object sender, GridViewDeleteEventArgs e) {
            ltError.Text = string.Empty;
            GridViewRow gvRow = (GridViewRow)gvColors.Rows[e.RowIndex];
            HiddenField hdnColorId = (HiddenField)gvRow.FindControl("hdnColorId");

            var connectionFromConfiguration = WebConfigurationManager.ConnectionStrings["DBConnection"];
            using (SqlConnection dbConnection = new SqlConnection(connectionFromConfiguration.ConnectionString)) {
                {
                    try {
                        dbConnection.Open();
                        ltConnectionSuccessMessage.Text = "Connection successful On Delete";
                        string sql = string.Format("DELETE FROM ColorCodes WHERE Id={0}", hdnColorId.Value);
                        SqlCommand command = new SqlCommand(sql, dbConnection);
                        command.ExecuteNonQuery();
                        gvColors.EditIndex = -1;
                        BindDataToGridView();
                    } catch (Exception ex) {
                        ltError.Text = "Error: " + ex.Message;
                    } finally {
                        dbConnection.Close();
                        dbConnection.Dispose();
                    }
                }
            }
        }

        protected void gvColors_RowEditing(object sender, GridViewEditEventArgs e) {
            ltError.Text = string.Empty;
            gvColors.EditIndex = e.NewEditIndex;
            BindDataToGridView();
        }

        protected void gvColors_RowUpdating(object sender, GridViewUpdateEventArgs e) {
            ltError.Text = string.Empty;
            GridViewRow gvRow = (GridViewRow)gvColors.Rows[e.RowIndex];
            HiddenField hdnColorId = (HiddenField)gvRow.FindControl("hdnColorId");
            TextBox TxtName = (TextBox)gvRow.Cells[1].Controls[0];
            TextBox TxtHex = (TextBox)gvRow.Cells[2].Controls[0];

            var connectionFromConfiguration = WebConfigurationManager.ConnectionStrings["DBConnection"];
            using (SqlConnection dbConnection = new SqlConnection(connectionFromConfiguration.ConnectionString)) {

                try {
                    dbConnection.Open();
                    ltConnectionSuccessMessage.Text = "Connection successful On Updates";
                    string sql = string.Format("UPDATE ColorCodes set ColorName='{0}',HexCode='{1}' WHERE Id={2}", TxtName.Text, TxtHex.Text, hdnColorId.Value);
                    SqlCommand command = new SqlCommand(sql, dbConnection);
                    command.ExecuteNonQuery();
                    gvColors.EditIndex = -1;
                    BindDataToGridView();
                } catch (Exception ex) {
                    ltError.Text = "Error: " + ex.Message;
                } finally {
                    dbConnection.Close();
                    dbConnection.Dispose();
                }

            }
        }
        protected void gvColors_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e) {
            gvColors.EditIndex = -1;
            BindDataToGridView();
        }


        protected void btnAddRow_Click(object sender, EventArgs e) {
            var connectionFromConfiguration = WebConfigurationManager.ConnectionStrings["DBConnection"];
            using (SqlConnection dbConnection = new SqlConnection(connectionFromConfiguration.ConnectionString)) {
                try {
                    dbConnection.Open();
                    ltConnectionSuccessMessage.Text = "Connection successful On Insert";
                    string getMaxIdSql = "SELECT ISNULL(MAX(Id), 0) + 1 FROM ColorCodes";
                    SqlCommand getMaxIdCommand = new SqlCommand(getMaxIdSql, dbConnection);
                    int nextId = (int)getMaxIdCommand.ExecuteScalar();

                    string sql = "INSERT INTO ColorCodes (Id, ColorName, HexCode) VALUES (@Id, @ColorName, @HexCode)";
                    using (SqlCommand command = new SqlCommand(sql, dbConnection)) 
                    {
                        command.Parameters.AddWithValue("@Id", nextId);
                        command.Parameters.AddWithValue("@ColorName", "New Color");
                        command.Parameters.AddWithValue("@HexCode", "000000");
                        command.ExecuteNonQuery();
                    }
                    BindDataToGridView();

                } catch (Exception ex) {
                    ltError.Text = "Error: " + ex.Message;
                } finally {
                    dbConnection.Close();
                    dbConnection.Dispose();
                }
            } 
        }



        public void BindDataToGridView() {
            var connectionFromConfiguration = WebConfigurationManager.ConnectionStrings["DBConnection"];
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
                    ltConnectionFailMessage.Text = "Connection failed" + ex.Message;
                } finally {
                    dbConnection.Close();
                    dbConnection.Dispose();
                }
        }

        
    }
}