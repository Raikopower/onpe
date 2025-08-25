<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage/onpe.Master" AutoEventWireup="true" CodeBehind="ParticipacionTotal.aspx.cs" Inherits="Onep_C_.Pages.ParticipacionTotal" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">


    <section class="menu navbar-default menu05">
        <div class="navbar-header">
            <button class="navbar-toggle collapsed" type="button" data-toggle="collapse" data-target=".bs-navbar-collapse">
                <span class="sr-only">Toggle navigation</span>
                <span class="icon-bar"></span>
                <span class="icon-bar"></span>
                <span class="icon-bar"></span>
            </button>
        </div>
        <a name="posicion"></a>
        <nav class="navbar-collapse bs-navbar-collapse collapse">
            <ul class="nav navbar-nav">
                <li class="bt-rojo act-rojo"><a runat="server" href="~/Pages/participacion.aspx">PARTICIPACIÓN CIUDADANA</a></li>
            </ul>
        </nav>
    </section>

    <section class="contenedor">
        <div class="row">
            <div class="col-xs-12 col-md-3">
                <div class="menu-interna">
                    <ul>
                        <li><a runat="server" href="~/Pages/participacion.aspx" class="act-izq">VOLVER</a></li>
                    </ul>
                </div>
            </div>

            <div class="col-xs-12 col-md-9" id="impreso">
                <div class="contenido-interna">

                    <div class="titulos col-xs-12">
                        <div class="col-xs-11">
                            <h3>
                                <span class="glyphicon glyphicon-circle-arrow-right"></span>
                                PARTICIPACIÓN CIUDADANA — DETALLE
                            </h3>
                        </div>
                        <div class="col-xs-1 oculto-boton-print">
                            <button type="button" onclick="window.print();">
                                <i class="fa fa-print ico-print"></i>
                            </button>
                        </div>
                    </div>

                    <div class="col-xs-12">
                        <p class="subtitle">ÁMBITO</p>
                        <div class="cont-curv col-xs-12 col-md-10">
                            <div class="col-xs-3 col-md-1">
                                <span class="glyphicon glyphicon-info-sign ico-info"></span>
                            </div>
                            <div class="col-xs-9 col-md-11">
                                <asp:Literal ID="litAmbito" runat="server" />
                            </div>
                        </div>
                        <br />
                    </div>

                    <div class="col-xs-12 ptop20">
                        <div id="page-wrap">
                            <table class="table09" cellspacing="0" style="width: 100%">
                                <thead>
                                    <tr>
                                        <th>
                                            <asp:Literal ID="litDPD" runat="server" /></th>
                                        <th>TOTAL ASISTENTES</th>
                                        <th>% TOTAL ASISTENTES</th>
                                        <th>TOTAL AUSENTES</th>
                                        <th>% TOTAL AUSENTES</th>
                                        <th>ELECTORES HÁBILES</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <asp:Repeater ID="rpResultados" runat="server">
                                        <ItemTemplate>
                                            <tr style="cursor: pointer; color: black;"
                                                data-url='<%# Eval("NextUrl") %>'
                                                onclick="window.location.href=this.getAttribute('data-url');"
                                                onmouseover="this.style.color='grey';"
                                                onmouseout="this.style.color='black';">
                                                <td><%# Eval("DPD") %></td>
                                                <td><%# Eval("TV") %></td>
                                                <td><%# Eval("PTV") %></td>
                                                <td><%# Eval("TA") %></td>
                                                <td><%# Eval("PTA") %></td>
                                                <td><%# Eval("EH") %></td>
                                            </tr>
                                        </ItemTemplate>
                                    </asp:Repeater>
                                </tbody>
                            </table>
                        </div>
                    </div>

                </div>
            </div>
        </div>
    </section>

</asp:Content>
