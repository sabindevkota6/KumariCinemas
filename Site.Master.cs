using System;
using System.Web.UI;

namespace Sabin_DAWD
{
    public partial class SiteMaster : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            string page = Request.AppRelativeCurrentExecutionFilePath.ToLower();

            if (page == "~/dashboard" || page == "~/dashboard.aspx")
                linkDashboard.Attributes["class"] = "active";
            else
                linkDashboard.Attributes["class"] = "";

            if (page == "~/userdetails" || page == "~/userdetails.aspx")
                linkUser.Attributes["class"] = "active";
            else
                linkUser.Attributes["class"] = "";

            if (page == "~/moviedetails" || page == "~/moviedetails.aspx")
                linkMovie.Attributes["class"] = "active";
            else
                linkMovie.Attributes["class"] = "";

            if (page == "~/showdetails" || page == "~/showdetails.aspx")
                linkShow.Attributes["class"] = "active";
            else
                linkShow.Attributes["class"] = "";

            if (page == "~/ticketdetails" || page == "~/ticketdetails.aspx")
                linkTicket.Attributes["class"] = "active";
            else
                linkTicket.Attributes["class"] = "";

            if (page == "~/theatercityhalldetails" || page == "~/theatercityhalldetails.aspx")
                linkTheaterCityHall.Attributes["class"] = "active";
            else
                linkTheaterCityHall.Attributes["class"] = "";

            if (page == "~/movieoccupancy" || page == "~/movieoccupancy.aspx")
                linkMovieOccupancy.Attributes["class"] = "active";
            else
                linkMovieOccupancy.Attributes["class"] = "";

            if (page == "~/theatermovieschedule" || page == "~/theatermovieschedule.aspx")
                linkTheaterMovieSchedule.Attributes["class"] = "active";
            else
                linkTheaterMovieSchedule.Attributes["class"] = "";

            if (page == "~/usertickethistory" || page == "~/usertickethistory.aspx")
                linkUserTicketHistory.Attributes["class"] = "active";
            else
                linkUserTicketHistory.Attributes["class"] = "";
        }
    }
}