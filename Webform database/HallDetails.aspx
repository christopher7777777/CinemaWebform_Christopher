<%@ Page Title="Hall Management" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeFile="HallDetails.aspx.cs" Inherits="WebApplication.HallDetails" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    </asp:Content>

    <asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <div class="card">
            <div class="card-header">
                <h3 class="card-title">Hall & Seating Capacity</h3>
            </div>
            <div class="form-grid">
                <div class="form-group">
                    <label class="form-label">Hall ID</label>
                    <asp:TextBox ID="txtId" runat="server" CssClass="form-control" placeholder="H-001"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label class="form-label">Hall Name</label>
                    <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Screen A">
                    </asp:TextBox>
                </div>
                <div class="form-group">
                    <label class="form-label">Total Capacity</label>
                    <asp:TextBox ID="txtCapacity" runat="server" CssClass="form-control" placeholder="200">
                    </asp:TextBox>
                </div>
                <div class="form-group">
                    <label class="form-label">Screen Type</label>
                    <asp:TextBox ID="txtType" runat="server" CssClass="form-control" placeholder="IMAX/2D">
                    </asp:TextBox>
                </div>
                <div class="form-group">
                    <label class="form-label">Ticket ID (Ref)</label>
                    <asp:TextBox ID="txtTicketRef" runat="server" CssClass="form-control" placeholder="TKT-001">
                    </asp:TextBox>
                </div>
            </div>
            <div style="margin-top: 2rem; display: flex; justify-content: flex-end;">
                <asp:LinkButton ID="btnAdd" runat="server" CssClass="btn btn-primary" OnClick="btnAdd_Click">
                    Save Hall Record
                </asp:LinkButton>
            </div>
        </div>

        <div class="card">
            <h3 class="card-title">Configured Halls</h3>
            <asp:GridView ID="GridView1" runat="server" CssClass="grid-view" AutoGenerateColumns="False"
                DataKeyNames="HALL_ID" DataSourceID="SqlDataSource1" GridLines="None">
                <Columns>
                    <asp:BoundField DataField="HALL_ID" HeaderText="ID" ReadOnly="True" />
                    <asp:BoundField DataField="HALLNAME" HeaderText="Hall Name" />
                    <asp:BoundField DataField="HALLCAPACITY" HeaderText="Capacity" />
                    <asp:BoundField DataField="SCREEN_TYPE" HeaderText="Type" />
                    <asp:BoundField DataField="TICKET_ID" HeaderText="Ticket Ref" />
                    <asp:TemplateField ShowHeader="False">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnEdit" runat="server" CausesValidation="False" CommandName="Edit"
                                Text="Edit"></asp:LinkButton>
                            &nbsp;<asp:LinkButton ID="btnDelete" runat="server" CausesValidation="False"
                                CommandName="Delete" Text="Delete"
                                OnClientClick="return confirm('Are you sure you want to delete this hall?');">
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

        <asp:SqlDataSource ID="SqlDataSource1" runat="server"
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT * FROM HALL"
            DeleteCommand="DELETE FROM HALL WHERE HALL_ID = :HALL_ID"
            UpdateCommand="UPDATE HALL SET HALLNAME = :HALLNAME, HALLCAPACITY = :HALLCAPACITY, SCREEN_TYPE = :SCREEN_TYPE, TICKET_ID = :TICKET_ID WHERE HALL_ID = :HALL_ID"
            InsertCommand="INSERT INTO HALL (HALL_ID, HALLNAME, HALLCAPACITY, SCREEN_TYPE, TICKET_ID) VALUES (:HALL_ID, :HALLNAME, :HALLCAPACITY, :SCREEN_TYPE, :TICKET_ID)">
            <InsertParameters>
                <asp:ControlParameter ControlID="txtId" Name="HALL_ID" PropertyName="Text" />
                <asp:ControlParameter ControlID="txtName" Name="HALLNAME" PropertyName="Text" />
                <asp:ControlParameter ControlID="txtCapacity" Name="HALLCAPACITY" PropertyName="Text" />
                <asp:ControlParameter ControlID="txtType" Name="SCREEN_TYPE" PropertyName="Text" />
                <asp:ControlParameter ControlID="txtTicketRef" Name="TICKET_ID" PropertyName="Text" />
            </InsertParameters>
        </asp:SqlDataSource>
    </asp:Content>