using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Sabin_DAWD
{
    public partial class TicketDetails : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        // Error handling for inserting new records
        protected void FormView1_ItemInserted(object sender, FormViewInsertedEventArgs e)
        {
            if (e.Exception != null)
            {
                // Uniquness Constraint Violation
                if (e.Exception.Message.Contains("ORA-00001"))
                {
                    lblErrorMessage.Text = "<strong>Insertion Failed:</strong> A ticket with this ID already exists. Please use a unique Ticket ID.";
                }
                else
                {
                    lblErrorMessage.Text = "<strong>Error:</strong> An unexpected error occurred while adding the record. Please try again.";
                }

                pnlError.Visible = true;
                e.ExceptionHandled = true;
                e.KeepInInsertMode = true; 
            }
            else
            {
                pnlError.Visible = false;
                lblErrorMessage.Text = "";
            }
        }

        // Error handling for deleting action of records with existing relational dependency
        protected void GridView1_RowDeleted(object sender, GridViewDeletedEventArgs e)
        {
            if (e.Exception != null)
            {
                // Specifically handle Oracle constraint violations (ORA-02292)
                if (e.Exception.Message.Contains("ORA-02292"))
                {
                    lblErrorMessage.Text = "<strong>Deletion Failed:</strong> This ticket record cannot be deleted because it is currently linked to an existing show record.";
                }
                else
                {
                    lblErrorMessage.Text = "<strong>Error:</strong> An unexpected error occurred while attempting to delete the record. Please try again.";
                }

                pnlError.Visible = true;
                e.ExceptionHandled = true;
            }
            else
            {
                pnlError.Visible = false;
                lblErrorMessage.Text = "";
            }
        }

        protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                // Confirmation popup for delete action
                foreach (TableCell cell in e.Row.Cells)
                {
                    foreach (Control ctrl in cell.Controls)
                    {
                        if (ctrl is LinkButton lb && lb.CommandName == "Delete")
                        {
                            lb.OnClientClick = "return confirm('Are you sure you want to delete this ticket?');";
                            return; 
                        }
                    }
                }
            }
        }
    }
}