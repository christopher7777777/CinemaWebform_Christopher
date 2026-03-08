<%@ Page Title="Movie Management" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeFile="movie.aspx.cs" Inherits="WebApplication.movie" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    </asp:Content>

    <asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <div class="card">
            <div class="card-header">
                <h3 class="card-title">Production Catalog</h3>
            </div>
            <asp:Label ID="lblError" runat="server" ForeColor="Red"></asp:Label>
            <div class="form-grid">
                <div class="form-group">
                    <label class="form-label">Catalog ID</label>
                    <asp:TextBox ID="txtId" runat="server" CssClass="form-control" placeholder="M-001"></asp:TextBox>
                </div>
                <div class="form-group" style="grid-column: span 2;">
                    <label class="form-label">Feature Film Title</label>
                    <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control" placeholder="e.g. Inception">
                    </asp:TextBox>
                </div>
                <div class="form-group">
                    <label class="form-label">Runtime (Mins)</label>
                    <asp:TextBox ID="txtDuration" runat="server" CssClass="form-control" placeholder="120">
                    </asp:TextBox>
                    <asp:RangeValidator ID="rvDuration" runat="server" ControlToValidate="txtDuration" MinimumValue="1"
                        MaximumValue="600" Type="Integer" ErrorMessage="Duration must be 1-600 mins" ForeColor="Red"
                        Display="Dynamic" />
                </div>
                <div class="form-group">
                    <label class="form-label">Genre</label>
                    <asp:TextBox ID="txtGenre" runat="server" CssClass="form-control" placeholder="Action/Sci-Fi">
                    </asp:TextBox>
                </div>
                <div class="form-group">
                    <label class="form-label">Audio Language</label>
                    <asp:TextBox ID="txtLang" runat="server" CssClass="form-control" placeholder="English">
                    </asp:TextBox>
                </div>
                <div class="form-group">
                    <label class="form-label">Release Date</label>
                    <asp:TextBox ID="txtRelease" runat="server" CssClass="form-control" placeholder="YYYY-MM-DD">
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
                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"
                        stroke-linecap="round" stroke-linejoin="round" style="margin-right:8px;">
                        <rect x="2" y="2" width="20" height="20" rx="2.18" ry="2.18"></rect>
                        <line x1="7" y1="2" x2="7" y2="22"></line>
                        <line x1="17" y1="2" x2="17" y2="22"></line>
                        <line x1="2" y1="12" x2="22" y2="12"></line>
                    </svg>
                    Add to Catalog
                </asp:LinkButton>
            </div>
        </div>

        <div class="card">
            <h3 class="card-title">Movie List</h3>
            <asp:GridView ID="GridView1" runat="server" CssClass="grid-view" AutoGenerateColumns="False"
                DataKeyNames="MOVIE_ID" DataSourceID="SqlDataSource1" GridLines="None">
                <Columns>
                    <asp:BoundField DataField="MOVIE_ID" HeaderText="ID" ReadOnly="True" SortExpression="MOVIE_ID" />
                    <asp:BoundField DataField="MOVIETITLE" HeaderText="Title" SortExpression="MOVIETITLE" />
                    <asp:BoundField DataField="DURATION" HeaderText="Duration" SortExpression="DURATION" />
                    <asp:BoundField DataField="GENRE" HeaderText="Genre" SortExpression="GENRE" />
                    <asp:BoundField DataField="LANGUAGE" HeaderText="Language" SortExpression="LANGUAGE" />
                    <asp:BoundField DataField="RELEASEDATE" HeaderText="Release Date" SortExpression="RELEASEDATE"
                        DataFormatString="{0:d}" />
                    <asp:BoundField DataField="TICKET_ID" HeaderText="Ticket Ref" SortExpression="TICKET_ID" />
                    <asp:TemplateField ShowHeader="False">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnEdit" runat="server" CausesValidation="False" CommandName="Edit"
                                Text="Edit"></asp:LinkButton>
                            &nbsp;<asp:LinkButton ID="btnDelete" runat="server" CausesValidation="False"
                                CommandName="Delete" Text="Delete"
                                OnClientClick="return confirm('Are you sure you want to delete this movie?');">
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
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT * FROM MOVIE"
            DeleteCommand="DELETE FROM MOVIE WHERE MOVIE_ID = :MOVIE_ID"
            UpdateCommand="UPDATE MOVIE SET MOVIETITLE = :MOVIETITLE, DURATION = :DURATION, GENRE = :GENRE, LANGUAGE = :LANGUAGE, RELEASEDATE = :RELEASEDATE, TICKET_ID = :TICKET_ID WHERE MOVIE_ID = :MOVIE_ID"
            InsertCommand="INSERT INTO MOVIE (MOVIE_ID, MOVIETITLE, DURATION, GENRE, LANGUAGE, RELEASEDATE, TICKET_ID) VALUES (:MOVIE_ID, :MOVIETITLE, :DURATION, :GENRE, :LANGUAGE, :RELEASEDATE, :TICKET_ID)">
            <InsertParameters>
                <asp:ControlParameter ControlID="txtId" Name="MOVIE_ID" PropertyName="Text" />
                <asp:ControlParameter ControlID="txtTitle" Name="MOVIETITLE" PropertyName="Text" />
                <asp:ControlParameter ControlID="txtDuration" Name="DURATION" PropertyName="Text" Type="Decimal" />
                <asp:ControlParameter ControlID="txtGenre" Name="GENRE" PropertyName="Text" />
                <asp:ControlParameter ControlID="txtLang" Name="LANGUAGE" PropertyName="Text" />
                <asp:ControlParameter ControlID="txtRelease" Name="RELEASEDATE" PropertyName="Text" Type="DateTime" />
                <asp:ControlParameter ControlID="txtTicketRef" Name="TICKET_ID" PropertyName="Text" />
            </InsertParameters>
            <UpdateParameters>
                <asp:Parameter Name="MOVIETITLE" Type="String" />
                <asp:Parameter Name="DURATION" Type="Decimal" />
                <asp:Parameter Name="GENRE" Type="String" />
                <asp:Parameter Name="LANGUAGE" Type="String" />
                <asp:Parameter Name="RELEASEDATE" Type="DateTime" />
                <asp:Parameter Name="TICKET_ID" Type="String" />
                <asp:Parameter Name="MOVIE_ID" Type="String" />
            </UpdateParameters>
        </asp:SqlDataSource>
    </asp:Content>