<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage/onpe.Master" AutoEventWireup="true" CodeBehind="index.aspx.cs" Inherits="Onep_C_.Pages.index" %>

<asp:Content ID="cHead" ContentPlaceHolderID="head" runat="server"></asp:Content>
<asp:Content ID="cMain" ContentPlaceHolderID="MainContent" runat="server">
    <section class="container space02 nosub">
        <div class="pull-left pd02 ancho-ie">
            <a runat="server" href="~/Pages/Presidenciales.aspx">
                <div class="grow pic btn01">
                    <img src="../Content/images/presidenciales.jpg" /></div>
                <div class="tit02"><span class="glyphicon glyphicon-chevron-down"></span>
                    <p>PRESIDENCIALES</p>
                </div>
            </a>
        </div>

        <div class="pull-left pd02 oculto2 ancho-ie">
            <a runat="server" href="~/Pages/ActasUbigeo.aspx">
                <div class="grow pic btn04">
                    <img src="../Content/images/actas.jpg" /></div>
                <div class="tit02"><span class="glyphicon glyphicon-chevron-down"></span>
                    <p>ACTAS</p>
                </div>
            </a>
        </div>

        <div class="pull-left pd01 ancho-ie">
            <a runat="server" href="~/Pages/Participacion.aspx">
                <div class="grow pic btn05">
                    <img src="../Content/images/participacion.jpg" /></div>
                <div class="tit01">
                    <span class="glyphicon glyphicon-chevron-down"></span>
                    <p>PARTICIPACIÓN<br />
                        CIUDADANA</p>
                </div>
            </a>
        </div>
    </section>
</asp:Content>
