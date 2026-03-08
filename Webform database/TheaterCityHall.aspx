<%@ Page Title="Theater Management" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeFile="TheaterCityHall.aspx.cs" Inherits="WebApplication.TheaterCityHall" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    </asp:Content>

    <asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <div class="card">
            <div class="card-header">
                <h3 class="card-title">Theater & Hall Configuration</h3>
            </div>
            <asp:Label ID="lblError" runat="server" ForeColor="Red"></asp:Label>
            <div class="form-grid">
                <div class="form-group">
                    <label class="form-label">Theater ID</label>
                    <asp:TextBox ID="txtId" runat="server" CssClass="form-control" placeholder="Unique ID">
                    </asp:TextBox>
                </div>
                <div class="form-group">
                    <label class="form-label">Theater Name</label>
                    <asp:TextBox ID="txtName" runat="server" CssClass="form-control"
                        placeholder="Main Hall, Screen 1..."></asp:TextBox>
                </div>
                <div class="form-group">
                    <label class="form-label">City Hall / Location</label>
                    <asp:TextBox ID="txtHall" runat="server" CssClass="form-control" placeholder="Branch location">
                    </asp:TextBox>
                </div>
                <div class="form-group">
                    <label class="form-label">Contact Reference</label>
                    <asp:TextBox ID="txtContact" runat="server" CssClass="form-control" placeholder="Phone or Manager">
                    </asp:TextBox>
                </div>
                <div class="form-group">
                    <label class="form-label">Ticket ID (Ref)</label>
                    <asp:TextBox ID="txtTicketRef" runat="server" CssClass="form-control" placeholder="TKT-001">
                    </asp:TextBox>
                </div>
                <div class="form-group">
                    <label class="form-label">Seating Capacity</label>
                    <asp:TextBox ID="txtCapacity" runat="server" CssClass="form-control" placeholder="200">
                    </asp:TextBox>
                </div>
            </div>
            <div style="margin-top: 2rem; display: flex; justify-content: flex-end;">
                <asp:LinkButton ID="btnAdd" runat="server" CssClass="btn btn-primary" OnClick="btnAdd_Click">
                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"
                        stroke-linecap="round" stroke-linejoin="round" style="margin-right:8px;">
                        <path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"></path>
                        <polyline points="9 22 9 12 15 12 15 22"></polyline>
                    </svg>
                    Save Theater Details
                </asp:LinkButton>
            </div>
        </div>

        <div class="card">
            <h3 class="card-title">Theater List</h3>
            <asp:GridView ID="GridView1" runat="server" CssClass="grid-view" AutoGenerateColumns="False"
                DataKeyNames="THEATER_ID" DataSourceID="SqlDataSource1" GridLines="None">
                <Columns>
                    <asp:BoundField DataField="THEATER_ID" HeaderText="ID" ReadOnly="True"
                        SortExpression="THEATER_ID" />
                    <asp:BoundField DataField="THEATERNAME" HeaderText="Name" SortExpression="THEATERNAME" />
                    <asp:BoundField DataField="THEATERCITYHALL" HeaderText="City Hall"
                        SortExpression="THEATERCITYHALL" />
                    <asp:BoundField DataField="CONTACT" HeaderText="Contact" SortExpression="CONTACT" />
                    <asp:BoundField DataField="TICKET_ID" HeaderText="Ticket Ref" SortExpression="TICKET_ID" />
                    <asp:BoundField DataField="HALLCAPACITY" HeaderText="Capacity" SortExpression="HALLCAPACITY" />
                    <asp:TemplateField ShowHeader="False">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnEdit" runat="server" CausesValidation="False" CommandName="Edit"
                                Text="Edit"></asp:LinkButton>
                            &nbsp;<asp:LinkButton ID="btnDelete" runat="server" CausesValidation="False"
                                CommandName="Delete" Text="Delete"
                                OnClientClick="return confirm('Are you sure you want to delete this theater?');">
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
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            SelectCommand="SELECT t.*, h.HALLCAPACITY FROM THEATRE t LEFT JOIN HALL h ON t.THEATER_ID = h.HALL_ID"
            DeleteCommand="BEGIN DELETE FROM HALL WHERE HALL_ID = :THEATER_ID; DELETE FROM THEATRE WHERE THEATER_ID = :THEATER_ID; END;"
            UpdateCommand="BEGIN UPDATE THEATRE SET THEATERNAME = :THEATERNAME, THEATERCITYHALL = :THEATERCITYHALL, CONTACT = :CONTACT, TICKET_ID = :TICKET_ID WHERE THEATER_ID = :THEATER_ID; UPDATE HALL SET HALLCAPACITY = :HALLCAPACITY WHERE HALL_ID = :THEATER_ID; END;"
            InsertCommand="DECLARE v_tid VARCHAR2(100) := :THEATER_ID; v_tname VARCHAR2(100) := :THEATERNAME; v_city VARCHAR2(100) := :THEATERCITYHALL; v_cont VARCHAR2(100) := :CONTACT; v_tkt VARCHAR2(100) := :TICKET_ID; v_cap NUMBER := :HALLCAPACITY; BEGIN INSERT INTO THEATRE (THEATER_ID, THEATERNAME, THEATERCITYHALL, CONTACT, TICKET_ID) VALUES (v_tid, v_tname, v_city, v_cont, v_tkt); INSERT INTO HALL (HALL_ID, HALLNAME, HALLCAPACITY, TICKET_ID) VALUES (v_tid, v_tname, v_cap, v_tkt); END;">
            <InsertParameters>
                <asp:ControlParameter ControlID="txtId" Name="THEATER_ID" PropertyName="Text" />
                <asp:ControlParameter ControlID="txtName" Name="THEATERNAME" PropertyName="Text" />
                <asp:ControlParameter ControlID="txtHall" Name="THEATERCITYHALL" PropertyName="Text" />
                <asp:ControlParameter ControlID="txtContact" Name="CONTACT" PropertyName="Text" />
                <asp:ControlParameter ControlID="txtTicketRef" Name="TICKET_ID" PropertyName="Text" />
                <asp:ControlParameter ControlID="txtCapacity" Name="HALLCAPACITY" PropertyName="Text" Type="Decimal" />
            </InsertParameters>
        </asp:SqlDataSource>
    </asp:Content>