<%@ Page Title="Showtimes Management" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeFile="Showtimes.aspx.cs" Inherits="WebApplication.showtimes" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    </asp:Content>

    <asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <div class="card">
            <div class="card-header">
                <h3 class="card-title">Schedule Management</h3>
            </div>
            <asp:Label ID="lblError" runat="server" ForeColor="Red"></asp:Label>
            <div class="form-grid">
                <div class="form-group">
                    <label class="form-label">Show Reference ID</label>
                    <asp:TextBox ID="txtId" runat="server" CssClass="form-control" placeholder="e.g. 101"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvId" runat="server" ControlToValidate="txtId"
                        ErrorMessage="ID is required" ForeColor="Red" Display="Dynamic" ValidationGroup="AddShowtime" />
                    <asp:RegularExpressionValidator ID="revId" runat="server" ControlToValidate="txtId"
                        ValidationExpression="^\d+$" ErrorMessage="Format must be numeric (e.g. 1, 2)" ForeColor="Red"
                        Display="Dynamic" ValidationGroup="AddShowtime" />
                </div>
                <div class="form-group">
                    <label class="form-label">Screening Date</label>
                    <asp:TextBox ID="txtDate" runat="server" CssClass="form-control" placeholder="YYYY-MM-DD">
                    </asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvDate" runat="server" ControlToValidate="txtDate"
                        ErrorMessage="Date is required" ForeColor="Red" Display="Dynamic"
                        ValidationGroup="AddShowtime" />
                </div>
                <div class="form-group">
                    <label class="form-label">Screening Time</label>
                    <asp:TextBox ID="txtTime" runat="server" CssClass="form-control" placeholder="HH:MM AM/PM">
                    </asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvTime" runat="server" ControlToValidate="txtTime"
                        ErrorMessage="Time is required" ForeColor="Red" Display="Dynamic"
                        ValidationGroup="AddShowtime" />
                </div>
                <div class="form-group">
                    <label class="form-label">Base Ticket Price</label>
                    <asp:TextBox ID="txtPrice" runat="server" CssClass="form-control" placeholder="NPR 500">
                    </asp:TextBox>
                    <asp:RangeValidator ID="rvPrice" runat="server" ControlToValidate="txtPrice" MinimumValue="1"
                        MaximumValue="10000" Type="Currency" ErrorMessage="Negative value cannot enter" ForeColor="Red"
                        Display="Dynamic" ValidationGroup="AddShowtime" />
                </div>
                <div class="form-group">
                    <label class="form-label">Theater ID (Ref)</label>
                    <asp:TextBox ID="txtRef" runat="server" CssClass="form-control" placeholder="T-001"></asp:TextBox>
                </div>
            </div>
            <div style="margin-top: 2rem; display: flex; justify-content: flex-end;">
                <asp:LinkButton ID="btnAdd" runat="server" CssClass="btn btn-primary" OnClick="btnAdd_Click"
                    ValidationGroup="AddShowtime">
                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"
                        stroke-linecap="round" stroke-linejoin="round" style="margin-right:8px;">
                        <rect x="3" y="4" width="18" height="18" rx="2" ry="2"></rect>
                        <line x1="16" y1="2" x2="16" y2="6"></line>
                        <line x1="8" y1="2" x2="8" y2="6"></line>
                        <line x1="3" y1="10" x2="21" y2="10"></line>
                    </svg>
                    Publish Showtime
                </asp:LinkButton>
            </div>
        </div>

        <div class="card">
            <h3 class="card-title">Showtimes List</h3>
            <asp:GridView ID="GridView1" runat="server" CssClass="grid-view" AutoGenerateColumns="False"
                DataKeyNames="SHOW_ID" DataSourceID="SqlDataSource1" GridLines="None">
                <Columns>
                    <asp:BoundField DataField="SHOW_ID" HeaderText="ID" ReadOnly="True" SortExpression="SHOW_ID" />
                    <asp:BoundField DataField="SHOWDATE" HeaderText="Date" SortExpression="SHOWDATE"
                        DataFormatString="{0:yyyy-MM-dd}" ApplyFormatInEditMode="true" />
                    <asp:BoundField DataField="SHOWTIME" HeaderText="Time" SortExpression="SHOWTIME"
                        DataFormatString="{0:HH:mm}" ApplyFormatInEditMode="true" />
                    <asp:BoundField DataField="BASEPRICE" HeaderText="Price" SortExpression="BASEPRICE" />
                    <asp:TemplateField HeaderText="Theater Hall Name">
                        <ItemTemplate>
                            <span style="color: var(--secondary); font-weight: 500;">
                                <%# Eval("THEATERNAME") %>
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField ShowHeader="False">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnEdit" runat="server" CausesValidation="False" CommandName="Edit"
                                Text="Edit"></asp:LinkButton>
                            &nbsp;<asp:LinkButton ID="btnDelete" runat="server" CausesValidation="False"
                                CommandName="Delete" Text="Delete"
                                OnClientClick="return confirm('Are you sure you want to delete this showtime?');">
                            </asp:LinkButton>
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:LinkButton ID="btnUpdate" runat="server" CausesValidation="True" CommandName="Update"
                                Text="Update"></asp:LinkButton>
                            &nbsp;<asp:LinkButton ID="btnCancel" runat="server" CausesValidation="False"
                                CommandName="Cancel" Text="Cancel"></asp:LinkButton>
                        </EditItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>

        <asp:SqlDataSource ID="SqlDataSource1" runat="server" OnInserted="SqlDataSource1_Inserted"
            OnUpdated="SqlDataSource1_Updated" ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            SelectCommand="SELECT s.*, th.THEATERNAME FROM SHOW s LEFT JOIN THEATRE th ON s.BOOKING_ID = th.THEATER_ID"
            DeleteCommand="DELETE FROM SHOW WHERE SHOW_ID = :SHOW_ID"
            UpdateCommand="UPDATE SHOW SET SHOWDATE = :SHOWDATE, SHOWTIME = :SHOWTIME, BASEPRICE = :BASEPRICE WHERE SHOW_ID = :SHOW_ID"
            InsertCommand="INSERT INTO SHOW (SHOW_ID, SHOWDATE, SHOWTIME, BASEPRICE, BOOKING_ID) VALUES (:SHOW_ID, :SHOWDATE, :SHOWTIME, :BASEPRICE, :BOOKING_ID)">
            <InsertParameters>
                <asp:ControlParameter ControlID="txtId" Name="SHOW_ID" PropertyName="Text" />
                <asp:ControlParameter ControlID="txtDate" Name="SHOWDATE" PropertyName="Text" Type="DateTime" />
                <asp:ControlParameter ControlID="txtTime" Name="SHOWTIME" PropertyName="Text" Type="DateTime" />
                <asp:ControlParameter ControlID="txtPrice" Name="BASEPRICE" PropertyName="Text" Type="Decimal" />
                <asp:ControlParameter ControlID="txtRef" Name="BOOKING_ID" PropertyName="Text" />
            </InsertParameters>
            <UpdateParameters>
                <asp:Parameter Name="SHOWDATE" Type="DateTime" />
                <asp:Parameter Name="SHOWTIME" Type="DateTime" />
                <asp:Parameter Name="BASEPRICE" Type="Decimal" />
                <asp:Parameter Name="SHOW_ID" Type="String" />
            </UpdateParameters>
        </asp:SqlDataSource>
    </asp:Content>