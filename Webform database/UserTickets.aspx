<%@ Page Title="User Ticket Report" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeFile="UserTickets.aspx.cs" Inherits="WebApplication.UserTickets" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    </asp:Content>

    <asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <h2 style="margin-bottom: 2rem;">User Ticket History (6 Months)</h2>

        <div class="card">
            <div style="display: flex; gap: 20px; align-items: flex-end;">
                <div class="form-group" style="flex-grow: 1;">
                    <label class="form-label">Search User</label>
                    <asp:DropDownList ID="ddlUsers" runat="server" CssClass="form-control" DataSourceID="dsUsers"
                        DataTextField="USERNAME" DataValueField="USER_ID" AutoPostBack="true"></asp:DropDownList>
                </div>
            </div>
        </div>

        <asp:FormView ID="fvUserDetails" runat="server" DataSourceID="dsUserDetails" Width="100%">
            <ItemTemplate>
                <div class="card" style="border-left: 4px solid var(--primary); background: rgba(139, 92, 246, 0.05);">
                    <div style="display:grid; grid-template-columns: 1fr 1fr; gap: 20px;">
                        <div>
                            <p style="font-size:0.8rem; color:var(--text-dim); text-transform:uppercase;">Customer
                                Information</p>
                            <h3 style="margin: 5px 0;">
                                <%# Eval("USERNAME") %>
                            </h3>
                            <p style="color:var(--text-dim);">
                                <%# Eval("ADDRESS") %>
                            </p>
                        </div>
                        <div style="text-align: right;">
                            <p style="margin-bottom:5px;"><strong>Email:</strong>
                                <%# Eval("EMAIL") %>
                            </p>
                            <p><strong>Phone:</strong>
                                <%# Eval("PHONE") %>
                            </p>
                        </div>
                    </div>
                </div>
            </ItemTemplate>
        </asp:FormView>

        <div class="card">
            <h3 class="card-title">Recent Purchase History (Last 6 Months)</h3>
            <asp:GridView ID="GridView1" runat="server" CssClass="grid-view" AutoGenerateColumns="True"
                DataSourceID="dsTickets" GridLines="None" EmptyDataText="No tickets found in the selected period.">
            </asp:GridView>
        </div>

        <asp:SqlDataSource ID="dsUsers" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            SelectCommand="SELECT USER_ID, USERNAME FROM USERS"></asp:SqlDataSource>

        <asp:SqlDataSource ID="dsUserDetails" runat="server"
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            SelectCommand="SELECT * FROM USERS WHERE USER_ID = :UserId">
            <SelectParameters>
                <asp:ControlParameter ControlID="ddlUsers" Name="UserId" PropertyName="SelectedValue" />
            </SelectParameters>
        </asp:SqlDataSource>

        <asp:SqlDataSource ID="dsTickets" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            SelectCommand="SELECT
            t.TICKET_ID, 
            m.MOVIETITLE,
            s.SHOWDATE, 
            s.SHOWTIME, 
            t.TICKETPRICE, 
            t.TICKETSTATUS 
            FROM USERS u JOIN USER_TICKET ut ON u.USER_ID = ut.USER_ID 
            JOIN TICKETS t ON ut.TICKET_ID = t.TICKET_ID
            JOIN MOVIE m ON ut.BOOKING_ID = m.TICKET_ID 
            JOIN SHOW s ON ut.BOOKING_ID = s.BOOKING_ID 
            WHERE u.USER_ID = :UserId AND s.SHOWDATE >= ADD_MONTHS(SYSDATE, -6)">
            <SelectParameters>
                <asp:ControlParameter ControlID="ddlUsers" Name="UserId" PropertyName="SelectedValue" />
            </SelectParameters>
        </asp:SqlDataSource>
    </asp:Content>