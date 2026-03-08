<%@ Page Title="Theater Movie Schedule" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeFile="TheaterMovies.aspx.cs" Inherits="WebApplication.TheaterMovies" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    </asp:Content>

    <asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <h2 style="margin-bottom: 2rem;">Theater Schedule</h2>

        <div class="card">
            <div class="form-group">
                <label class="form-label">Select Theater / City Hall</label>
                <asp:DropDownList ID="ddlTheater" runat="server" CssClass="form-control" DataSourceID="dsTheaters"
                    DataTextField="THEATERNAME" DataValueField="THEATER_ID" AutoPostBack="true"></asp:DropDownList>
            </div>
        </div>

        <asp:FormView ID="fvTheaterDetails" runat="server" DataSourceID="dsTheaterDetails" Width="100%">
            <ItemTemplate>
                <div class="card"
                    style="border-left: 4px solid var(--secondary); background: rgba(236, 72, 153, 0.05);">
                    <div style="display:grid; grid-template-columns: 1fr 1fr; gap: 20px;">
                        <div>
                            <p style="font-size:0.8rem; color:var(--text-dim); text-transform:uppercase;">Venue
                                Information</p>
                            <h3 style="margin: 5px 0;">
                                <%# Eval("THEATERNAME") %>
                            </h3>
                            <p style="color:var(--text-dim);">
                                <%# Eval("THEATERCITYHALL") %>
                            </p>
                        </div>
                        <div style="text-align: right;">
                            <p><strong>Contact:</strong>
                                <%# Eval("CONTACT") %>
                            </p>
                        </div>
                    </div>
                </div>
            </ItemTemplate>
        </asp:FormView>

        <div class="card">
            <h3 class="card-title">Screening Schedule</h3>
            <asp:GridView ID="GridView1" runat="server" CssClass="grid-view" AutoGenerateColumns="True"
                DataSourceID="dsSchedule" GridLines="None" EmptyDataText="No movies scheduled for this theater.">
            </asp:GridView>
        </div>

        <asp:SqlDataSource ID="dsTheaters" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            SelectCommand="SELECT THEATER_ID, THEATERNAME FROM THEATRE"></asp:SqlDataSource>

        <asp:SqlDataSource ID="dsTheaterDetails" runat="server"
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            SelectCommand="SELECT * FROM THEATRE WHERE THEATER_ID = :TheaterId">
            <SelectParameters>
                <asp:ControlParameter ControlID="ddlTheater" Name="TheaterId" PropertyName="SelectedValue" />
            </SelectParameters>
        </asp:SqlDataSource>

        <asp:SqlDataSource ID="dsSchedule" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            SelectCommand="SELECT m.MOVIETITLE,
            s.SHOWDATE, 
            s.SHOWTIME, 
            s.BASEPRICE
            FROM THEATRE th 
            JOIN MOVIE m 
            ON th.TICKET_ID = m.TICKET_ID 
            JOIN SHOW s ON th.TICKET_ID = s.BOOKING_ID
            WHERE th.THEATER_ID = :TheaterId">
            <SelectParameters>
                <asp:ControlParameter ControlID="ddlTheater" Name="TheaterId" PropertyName="SelectedValue" />
            </SelectParameters>
        </asp:SqlDataSource>
    </asp:Content>