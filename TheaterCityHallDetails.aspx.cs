using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Sabin_DAWD
{
    public partial class TheaterCityHallDetails : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        // Error handling for inserting new Theater records
        protected void FormView1_ItemInserted(object sender, FormViewInsertedEventArgs e)
        {
            if (e.Exception != null)
            {
                if (e.Exception.Message.Contains("ORA-00001"))
                {
                    lblErrorMessageTheater.Text = "<strong>Insertion Failed:</strong> A theater with this Theater ID already exists. Please use a unique Theater ID.";
                }
                else
                {
                    lblErrorMessageTheater.Text = "<strong>Error:</strong> An unexpected error occurred while adding the theater. Please try again.";
                }

                pnlErrorTheater.Visible = true;
                e.ExceptionHandled = true;
                e.KeepInInsertMode = true;
            }
            else
            {
                pnlErrorTheater.Visible = false;
                lblErrorMessageTheater.Text = "";
            }
        }

        // Error handling for inserting new Hall records
        protected void FormView2_ItemInserted(object sender, FormViewInsertedEventArgs e)
        {
            if (e.Exception != null)
            {
                if (e.Exception.Message.Contains("ORA-00001"))
                {
                    lblErrorMessageHall.Text = "<strong>Insertion Failed:</strong> A hall with this Hall ID already exists. Please use a unique Hall ID.";
                }
                else
                {
                    lblErrorMessageHall.Text = "<strong>Error:</strong> An unexpected error occurred while adding the hall. Please try again.";
                }
                pnlErrorHall.Visible = true;
                e.ExceptionHandled = true;
                e.KeepInInsertMode = true;
            }
            else
            {
                pnlErrorHall.Visible = false;
                lblErrorMessageHall.Text = "";
            }
        }

        // Error handling for theater record that has an existing relational dependency
        protected void GridView1_RowDeleted(object sender, GridViewDeletedEventArgs e)
        {
            if (e.Exception != null)
            {
                if (e.Exception.Message.Contains("ORA-02292"))
                {
                    lblErrorMessageTheater.Text = "<strong>Deletion Failed:</strong> This theater record cannot be deleted because it is currently linked to an existing show or schedule record.";
                }
                else
                {
                    lblErrorMessageTheater.Text = "<strong>Error:</strong> An unexpected error occurred while attempting to delete the theater. Please try again.";
                }
                pnlErrorTheater.Visible = true;
                e.ExceptionHandled = true;
            }
            else
            {
                pnlErrorTheater.Visible = false;
                lblErrorMessageTheater.Text = "";
            }
        }

        // Confirmation prompt for deleting a theater record
        protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                foreach (TableCell cell in e.Row.Cells)
                {
                    foreach (Control ctrl in cell.Controls)
                    {
                        if (ctrl is LinkButton lb && lb.CommandName == "Delete")
                        {
                            lb.OnClientClick = "return confirm('Are you sure you want to delete this theater?');";
                            return;
                        }
                    }
                }
            }
        }

        // Error handling for hall record that has an existing relational dependency
        protected void GridView2_RowDeleted(object sender, GridViewDeletedEventArgs e)
        {
            if (e.Exception != null)
            {
                if (e.Exception.Message.Contains("ORA-02292"))
                {
                    lblErrorMessageHall.Text = "<strong>Deletion Failed:</strong> This hall record cannot be deleted because it is currently linked to an existing show or theater record.";
                }
                else
                {
                    lblErrorMessageHall.Text = "<strong>Error:</strong> An unexpected error occurred while attempting to delete the hall. Please try again.";
                }
                pnlErrorHall.Visible = true;
                e.ExceptionHandled = true;
            }
            else
            {
                pnlErrorHall.Visible = false;
                lblErrorMessageHall.Text = "";
            }
        }

        // Confirmation popup for deleting action in hall form
        protected void GridView2_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                foreach (TableCell cell in e.Row.Cells)
                {
                    foreach (Control ctrl in cell.Controls)
                    {
                        if (ctrl is LinkButton lb && lb.CommandName == "Delete")
                        {
                            lb.OnClientClick = "return confirm('Are you sure you want to delete this hall?');";
                            return;
                        }
                    }
                }
            }
        }
    }
}