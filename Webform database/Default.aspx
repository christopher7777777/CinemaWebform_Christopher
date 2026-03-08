<%@ Page Title="Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeFile="Default.aspx.cs" Inherits="WebApplication.Default" %>
    <asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
        <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
        <style>
            .stats-grid {
                display: grid;
                grid-template-columns: repeat(3, 1fr);
                gap: 1.5rem;
                margin-bottom: 2rem;
            }

            .stat-card {
                padding: 1.5rem;
                border-radius: 16px;
                color: white;
                position: relative;
                overflow: hidden;
            }

            .stat-card.blue {
                background: linear-gradient(135deg, #3b82f6, #6366f1);
            }

            .stat-card.emerald {
                background: linear-gradient(135deg, #10b981, #059669);
            }

            .stat-card.rose {
                background: linear-gradient(135deg, #f43f5e, #e11d48);
            }

            .stat-label {
                font-size: 0.85rem;
                opacity: 0.9;
                font-weight: 600;
                text-transform: uppercase;
            }

            .stat-value {
                font-size: 2.25rem;
                font-weight: 700;
                margin-top: 0.5rem;
            }

            .charts-grid {
                display: grid;
                grid-template-columns: 2fr 1fr;
                gap: 1.5rem;
                margin-bottom: 2rem;
            }

            .chart-container {
                position: relative;
                height: 300px;
                width: 100%;
            }

            .data-hidden {
                display: none;
            }
        </style>
    </asp:Content>

    <asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <div class="stats-grid">
            <div class="stat-card blue">
                <div class="stat-label">System Users</div>
                <div class="stat-value">
                    <asp:Label ID="lblUsers" runat="server" Text="0"></asp:Label>
                </div>
            </div>
            <div class="stat-card emerald">
                <div class="stat-label">Active Movies</div>
                <div class="stat-value">
                    <asp:Label ID="lblMovies" runat="server" Text="0"></asp:Label>
                </div>
            </div>
            <div class="stat-card rose">
                <div class="stat-label">Tickets Issued</div>
                <div class="stat-value">
                    <asp:Label ID="lblTickets" runat="server" Text="0"></asp:Label>
                </div>
            </div>
        </div>

        <div class="charts-grid">
            <div class="card">
                <div class="card-header">
                    <h3 class="card-title">Booking Performance (7 Days)</h3>
                </div>
                <div class="chart-container">
                    <canvas id="salesChart"></canvas>
                </div>
            </div>
            <div class="card">
                <div class="card-header">
                    <h3 class="card-title">Payment Distribution</h3>
                </div>
                <div class="chart-container">
                    <canvas id="paymentPie"></canvas>
                </div>
            </div>
        </div>

        <div class="card">
            <div class="card-header">
                <h3 class="card-title">Movie Popularity (Ticket Sales)</h3>
            </div>
            <div class="chart-container" style="height: 250px;">
                <canvas id="movieBar"></canvas>
            </div>
        </div>

        <!-- Data Carriers for JS -->
        <asp:Repeater ID="rptSalesData" runat="server" DataSourceID="dsSalesByDay">
            <HeaderTemplate>
                <div id="salesData" class="data-hidden">[
            </HeaderTemplate>
            <ItemTemplate>{"label":"<%# Eval("DAY") %>","value":<%# Eval("COUNT") %>}</ItemTemplate>
            <SeparatorTemplate>,</SeparatorTemplate>
            <FooterTemplate>]</div>
            </FooterTemplate>
        </asp:Repeater>

        <asp:Repeater ID="rptPaymentData" runat="server" DataSourceID="dsPayments">
            <HeaderTemplate>
                <div id="paymentData" class="data-hidden">[
            </HeaderTemplate>
            <ItemTemplate>{"label":"<%# Eval("TICKETSTATUS") %>","value":<%# Eval("COUNT") %>}</ItemTemplate>
            <SeparatorTemplate>,</SeparatorTemplate>
            <FooterTemplate>]</div>
            </FooterTemplate>
        </asp:Repeater>

        <asp:Repeater ID="rptMovieData" runat="server" DataSourceID="dsMovieSales">
            <HeaderTemplate>
                <div id="movieData" class="data-hidden">[
            </HeaderTemplate>
            <ItemTemplate>{"label":"<%# Eval("MOVIETITLE") %>","value":<%# Eval("COUNT") %>}</ItemTemplate>
            <SeparatorTemplate>,</SeparatorTemplate>
            <FooterTemplate>]</div>
            </FooterTemplate>
        </asp:Repeater>

        <!-- Data Sources -->
        <asp:SqlDataSource ID="dsSalesByDay" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            SelectCommand="SELECT TO_CHAR(S.SHOWDATE, 'Dy') as DAY, COUNT(T.TICKET_ID) as COUNT FROM TICKETS T JOIN USER_TICKET UT ON T.TICKET_ID = UT.TICKET_ID JOIN SHOW S ON UT.BOOKING_ID = S.BOOKING_ID WHERE S.SHOWDATE >= SYSDATE - 30 GROUP BY TO_CHAR(S.SHOWDATE, 'Dy'), S.SHOWDATE ORDER BY S.SHOWDATE">
        </asp:SqlDataSource>

        <asp:SqlDataSource ID="dsPayments" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            SelectCommand="SELECT NVL(TICKETSTATUS, 'Unknown') as TICKETSTATUS, COUNT(*) as COUNT FROM TICKETS GROUP BY TICKETSTATUS">
        </asp:SqlDataSource>

        <asp:SqlDataSource ID="dsMovieSales" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            SelectCommand="SELECT M.MOVIETITLE, COUNT(T.TICKET_ID) as COUNT FROM MOVIE M JOIN USER_TICKET UT ON M.TICKET_ID = UT.BOOKING_ID JOIN TICKETS T ON UT.TICKET_ID = T.TICKET_ID GROUP BY M.MOVIETITLE ORDER BY COUNT DESC">
        </asp:SqlDataSource>

        <asp:SqlDataSource ID="dsStats" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            SelectCommand="SELECT (SELECT COUNT(*) FROM USERS) as UserCount, (SELECT COUNT(*) FROM MOVIE) as MovieCount, (SELECT COUNT(*) FROM TICKETS) as TicketCount FROM DUAL">
        </asp:SqlDataSource>

        <script>
            document.addEventListener('DOMContentLoaded', function () {
                const parseData = (id) => JSON.parse(document.getElementById(id).innerText || '[]');

                // Sales Chart
                const sData = parseData('salesData');
                new Chart(document.getElementById('salesChart'), {
                    type: 'line',
                    data: {
                        labels: sData.map(d => d.label),
                        datasets: [{
                            label: 'Tickets',
                            data: sData.map(d => d.value),
                            borderColor: '#8b5cf6',
                            backgroundColor: 'rgba(139, 92, 246, 0.1)',
                            fill: true, tension: 0.4
                        }]
                    },
                    options: { maintainAspectRatio: false, plugins: { legend: { display: false } }, scales: { y: { beginAtZero: true, grid: { color: 'rgba(255,255,255,0.05)' } } } }
                });

                // Payment Pie
                const pData = parseData('paymentData');
                new Chart(document.getElementById('paymentPie'), {
                    type: 'doughnut',
                    data: {
                        labels: pData.map(d => d.label),
                        datasets: [{
                            data: pData.map(d => d.value),
                            backgroundColor: ['#ec4899', '#3b82f6', '#10b981', '#f59e0b']
                        }]
                    },
                    options: { maintainAspectRatio: false, plugins: { legend: { position: 'bottom', labels: { color: '#94a3b8' } } } }
                });

                // Movie Bar
                const mData = parseData('movieData');
                new Chart(document.getElementById('movieBar'), {
                    type: 'bar',
                    data: {
                        labels: mData.map(d => d.label),
                        datasets: [{
                            label: 'Sold',
                            data: mData.map(d => d.value),
                            backgroundColor: '#3b82f6',
                            borderRadius: 6
                        }]
                    },
                    options: { maintainAspectRatio: false, indexAxis: 'y', plugins: { legend: { display: false } }, scales: { x: { beginAtZero: true, grid: { color: 'rgba(255,255,255,0.05)' } } } }
                });
            });
        </script>
    </asp:Content>