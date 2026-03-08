<%@ Page Title="Occupancy Report" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeFile="OccupancyReport.aspx.cs" Inherits="WebApplication.OccupancyReport" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    </asp:Content>

    <asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <h2 style="margin-bottom: 2rem;">Top 3 Occupancy Performance</h2>

        <div class="card">
            <div class="form-group">
                <label class="form-label">Search by Movie Performance</label>
                <asp:DropDownList ID="ddlMovies" runat="server" CssClass="form-control" DataSourceID="dsMovies"
                    DataTextField="MOVIETITLE" DataValueField="MOVIE_ID" AutoPostBack="true"></asp:DropDownList>
            </div>
        </div>

        <div class="card">
            <h3 class="card-title">Top 3 Performing Venues</h3>
            <p style="color:var(--text-dim); margin-bottom: 20px;">Analysis based on paid tickets occupancy percentage.
            </p>
            <asp:GridView ID="GridView1" runat="server" CssClass="grid-view" AutoGenerateColumns="False"
                DataSourceID="dsOccupancy" GridLines="None" EmptyDataText="Data not available for selected movie.">
                <Columns>
                    <asp:BoundField DataField="THEATERNAME" HeaderText="Theater Name" />
                    <asp:BoundField DataField="THEATERCITYHALL" HeaderText="Location" />
                    <asp:BoundField DataField="PaidTickets" HeaderText="Tickets Sold" />
                    <asp:TemplateField HeaderText="Occupancy %">
                        <ItemTemplate>
                            <div
                                style="width: 100%; background: rgba(255,255,255,0.05); height: 8px; border-radius: 4px; overflow: hidden; margin-top: 5px;">
                                <div
                                    style='width: <%# Eval("OccupancyRaw") %>%; background: var(--primary); height: 100%;'>
                                </div>
                            </div>
                            <span style="font-size: 0.8rem; color: var(--text-dim);">
                                <%# Eval("OccupancyRaw") %>%
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>

        <asp:SqlDataSource ID="dsMovies" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            SelectCommand="SELECT DISTINCT MOVIE_ID, MOVIETITLE FROM MOVIE"></asp:SqlDataSource>

        <asp:SqlDataSource ID="dsOccupancy" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            SelectCommand="SELECT * FROM
            (SELECT th.THEATERNAME, th.THEATERCITYHALL, COUNT(t.TICKET_ID) 
            as PaidTickets, ROUND(100 * COUNT(t.TICKET_ID) / NVL(NULLIF(MAX(h.HALLCAPACITY),0),200), 2) 
            as OccupancyRaw FROM THEATRE th 
            JOIN MOVIE m ON th.TICKET_ID = m.TICKET_ID
            LEFT JOIN HALL h ON th.TICKET_ID = h.TICKET_ID
            LEFT JOIN USER_TICKET ut ON th.TICKET_ID = ut.BOOKING_ID
            LEFT JOIN TICKETS t ON ut.TICKET_ID = t.TICKET_ID AND UPPER(t.TICKETSTATUS) = 'PAID' 
            WHERE m.MOVIE_ID = :MovieId GROUP BY th.THEATERNAME, th.THEATERCITYHALL 
            ORDER BY OccupancyRaw DESC) WHERE ROWNUM <= 3">
            <SelectParameters>
                <asp:ControlParameter ControlID="ddlMovies" Name="MovieId" PropertyName="SelectedValue" />
            </SelectParameters>
        </asp:SqlDataSource>
    </asp:Content>