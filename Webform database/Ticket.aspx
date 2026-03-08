<%@ Page Title="Ticket Management" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeFile="Ticket.aspx.cs" Inherits="WebApplication.ticket" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    </asp:Content>

    <asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <div class="card">
            <div class="card-header">
                <h3 class="card-title">Transaction & Sales</h3>
            </div>
            <asp:Label ID="lblError" runat="server" ForeColor="Red"></asp:Label>
            <div class="form-grid">
                <div class="form-group">
                    <label class="form-label">Ticket ID</label>
                    <asp:TextBox ID="txtId" runat="server" CssClass="form-control" placeholder="TKT-001"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label class="form-label">Gross Price</label>
                    <asp:TextBox ID="txtPrice" runat="server" CssClass="form-control" placeholder="500"></asp:TextBox>
                    <asp:RangeValidator ID="rvPrice" runat="server" ControlToValidate="txtPrice" MinimumValue="0"
                        MaximumValue="1000000" Type="Currency" ErrorMessage="Negative value cannot enter"
                        ForeColor="Red" Display="Dynamic" />
                </div>
                <div class="form-group">
                    <label class="form-label">Payment Status</label>
                    <asp:TextBox ID="txtStatus" runat="server" CssClass="form-control" placeholder="Paid/Unpaid">
                    </asp:TextBox>
                </div>
                <div class="form-group">
                    <label class="form-label">Discount Applied</label>
                    <asp:TextBox ID="txtDiscount" runat="server" CssClass="form-control" placeholder="0"></asp:TextBox>
                    <asp:RangeValidator ID="rvDiscount" runat="server" ControlToValidate="txtDiscount" MinimumValue="0"
                        MaximumValue="1000000" Type="Currency" ErrorMessage="Negative value cannot enter"
                        ForeColor="Red" Display="Dynamic" />
                </div>
                <div class="form-group">
                    <label class="form-label">Customer ID (Ref)</label>
                    <asp:TextBox ID="txtUser" runat="server" CssClass="form-control" placeholder="U-001"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label class="form-label">Booking/Slot Ref</label>
                    <asp:TextBox ID="txtBookingId" runat="server" CssClass="form-control" placeholder="B-101">
                    </asp:TextBox>
                </div>
                <div class="form-group">
                    <label class="form-label">Cancellation Time</label>
                    <asp:TextBox ID="txtCancelTime" runat="server" CssClass="form-control"
                        placeholder="YYYY-MM-DD HH24:MI"></asp:TextBox>
                </div>
            </div>
            <div style="margin-top: 2rem; display: flex; justify-content: flex-end;">
                <asp:LinkButton ID="btnAdd" runat="server" CssClass="btn btn-primary" OnClick="btnAdd_Click">
                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"
                        stroke-linecap="round" stroke-linejoin="round" style="margin-right:8px;">
                        <path d="M20.59 13.41l-7.17 7.17a2 2 0 0 1-2.83 0L2 12V2h10l8.59 8.59a2 2 0 0 1 0 2.82z"></path>
                        <line x1="7" y1="7" x2="7.01" y2="7"></line>
                    </svg>
                    Process Ticket
                </asp:LinkButton>
            </div>
        </div>

        <div class="card">
            <h3 class="card-title">Ticket List</h3>
            <asp:GridView ID="GridView1" runat="server" CssClass="grid-view" AutoGenerateColumns="False"
                DataKeyNames="TICKET_ID" DataSourceID="SqlDataSource2" GridLines="None">
                <Columns>
                    <asp:BoundField DataField="TICKET_ID" HeaderText="ID" ReadOnly="True" SortExpression="TICKET_ID" />
                    <asp:BoundField DataField="TICKETPRICE" HeaderText="Price" SortExpression="TICKETPRICE" />
                    <asp:BoundField DataField="TICKETSTATUS" HeaderText="Status" SortExpression="TICKETSTATUS" />
                    <asp:BoundField DataField="DISCOUNTPRICE" HeaderText="Discount" SortExpression="DISCOUNTPRICE" />
                    <asp:BoundField DataField="CANCELLATIONTIME" HeaderText="Cancel Time"
                        SortExpression="CANCELLATIONTIME" />
                    <asp:TemplateField HeaderText="Customer">
                        <ItemTemplate>
                            <span style="color: var(--primary-light); font-weight: 500;">
                                <%# Eval("USERNAME") %>
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField ShowHeader="False">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnEdit" runat="server" CausesValidation="False" CommandName="Edit"
                                Text="Edit"></asp:LinkButton>
                            &nbsp;<asp:LinkButton ID="btnDelete" runat="server" CausesValidation="False"
                                CommandName="Delete" Text="Delete"
                                OnClientClick="return confirm('Are you sure you want to delete this ticket?');">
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

        <asp:SqlDataSource ID="SqlDataSource2" runat="server" OnInserted="SqlDataSource2_Inserted"
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            SelectCommand="SELECT t.*, u.USERNAME FROM TICKETS t LEFT JOIN USER_TICKET ut ON t.TICKET_ID = ut.TICKET_ID LEFT JOIN USERS u ON ut.USER_ID = u.USER_ID"
            DeleteCommand="BEGIN DELETE FROM USER_TICKET WHERE TICKET_ID = :TICKET_ID; DELETE FROM TICKETS WHERE TICKET_ID = :TICKET_ID; END;"
            UpdateCommand="UPDATE TICKETS SET TICKETPRICE = :TICKETPRICE, TICKETSTATUS = :TICKETSTATUS, DISCOUNTPRICE = :DISCOUNTPRICE, CANCELLATIONTIME = :CANCELLATIONTIME WHERE TICKET_ID = :TICKET_ID"
            InsertCommand="DECLARE v_tkt VARCHAR2(100) := :TICKET_ID; v_price NUMBER := :TICKETPRICE; v_status VARCHAR2(100) := :TICKETSTATUS; v_disc NUMBER := :DISCOUNTPRICE; v_uid VARCHAR2(100) := :USER_ID; v_bid VARCHAR2(100) := :BOOKING_ID; v_cancel DATE := :CANCELLATIONTIME; BEGIN INSERT INTO TICKETS (TICKET_ID, TICKETPRICE, TICKETSTATUS, DISCOUNTPRICE, CANCELLATIONTIME) VALUES (v_tkt, v_price, v_status, v_disc, v_cancel); INSERT INTO USER_TICKET (TICKET_ID, USER_ID, BOOKING_ID) VALUES (v_tkt, v_uid, v_bid); END;">
            <InsertParameters>
                <asp:ControlParameter ControlID="txtId" Name="TICKET_ID" PropertyName="Text" />
                <asp:ControlParameter ControlID="txtPrice" Name="TICKETPRICE" PropertyName="Text" Type="Decimal" />
                <asp:ControlParameter ControlID="txtStatus" Name="TICKETSTATUS" PropertyName="Text" />
                <asp:ControlParameter ControlID="txtDiscount" Name="DISCOUNTPRICE" PropertyName="Text" Type="Decimal" />
                <asp:ControlParameter ControlID="txtUser" Name="USER_ID" PropertyName="Text" />
                <asp:ControlParameter ControlID="txtBookingId" Name="BOOKING_ID" PropertyName="Text" />
                <asp:ControlParameter ControlID="txtCancelTime" Name="CANCELLATIONTIME" PropertyName="Text"
                    Type="DateTime" />
            </InsertParameters>
            <UpdateParameters>
                <asp:Parameter Name="TICKETPRICE" Type="Decimal" />
                <asp:Parameter Name="TICKETSTATUS" Type="String" />
                <asp:Parameter Name="DISCOUNTPRICE" Type="Decimal" />
                <asp:Parameter Name="CANCELLATIONTIME" Type="DateTime" />
                <asp:Parameter Name="TICKET_ID" Type="String" />
            </UpdateParameters>
        </asp:SqlDataSource>
    </asp:Content>