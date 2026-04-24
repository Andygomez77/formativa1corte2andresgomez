<%@ Page Title="Menú Principal" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="index.aspx.aspx.cs" Inherits="formativa1corte2andresgomez.WebForm2" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <style>
        
        html, body, .section, .hero, .container, .main-content {
            background-color: #0a0a0a !important;
        }

       
        #MainContent, .content-wrapper {
            background-color: #0a0a0a !important;
        }

        
        :root {
            --bulma-body-background-color: #0a0a0a !important;
            --bulma-background: #0a0a0a !important;
            --bulma-text: #ffffff !important;
            --bulma-title-color: #ffffff !important;
            --bulma-subtitle-color: #b0b0b0 !important;
        }

        body {
            background: #0a0a0a !important;
            min-height: 100vh;
        }

        
        .section {
            padding: 2rem 1.5rem;
            background: transparent !important;
        }

        
        .custom-hero {
            background: linear-gradient(135deg, #0a0a0a 0%, #1a1a1a 100%) !important;
            padding: 3rem 1.5rem;
        }

        .yellow-text {
            color: #ffd700 !important;
        }

        .yellow-border {
            border-bottom: 3px solid #ffd700;
            width: 80px;
            margin: 1rem auto;
        }

      
        .dark-card {
            background: #111111 !important;
            border: 1px solid #2a2a2a;
            transition: all 0.3s ease;
        }

        .dark-card:hover {
            transform: translateY(-6px);
            border-color: #ffd700;
            box-shadow: 0 8px 24px rgba(255, 215, 0, 0.1);
        }

       
        .icon-circle-yellow {
            width: 70px;
            height: 70px;
            margin: 0 auto;
            border-radius: 50%;
            background: #1a1a1a;
            border: 2px solid #ffd700;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: all 0.3s ease;
        }

        .icon-circle-yellow i {
            font-size: 2rem;
            color: #ffd700;
            transition: all 0.3s ease;
        }

        .dark-card:hover .icon-circle-yellow {
            background: #ffd700;
            transform: scale(1.05);
        }

        .dark-card:hover .icon-circle-yellow i {
            color: #0a0a0a;
        }

        
        .button.is-yellow-outline {
            background: transparent !important;
            border: 2px solid #ffd700 !important;
            color: #ffd700 !important;
            border-radius: 30px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 1px;
            transition: all 0.2s ease;
        }

        .button.is-yellow-outline:hover {
            background: #ffd700 !important;
            border-color: #ffd700 !important;
            color: #0a0a0a !important;
            transform: scale(0.98);
        }

       
        .title, .subtitle, .card-title {
            color: #ffffff !important;
        }

        .has-text-grey-light {
            color: #b0b0b0 !important;
        }

       
        .container {
            background: transparent !important;
        }

        .columns {
            background: transparent !important;
        }
    </style>

  
    <section class="hero custom-hero">
        <div class="hero-body">
            <div class="container has-text-centered">
                <h1 class="title is-1" style="color: #ffffff; background: linear-gradient(135deg, #ffffff 0%, #ffd700 100%); -webkit-background-clip: text; -webkit-text-fill-color: transparent; background-clip: text;">
                    SISTEMA DE REPARACIONES
                </h1>
                <div class="yellow-border"></div>
                <h2 class="subtitle is-4 mt-4" style="color: #b0b0b0;">
                    Seleccione una opción para continuar
                </h2>
            </div>
        </div>
    </section>

    
    <div class="section">
        <div class="container">
            <div class="columns is-multiline is-centered is-variable is-6">

              
                <div class="column is-one-quarter">
                    <div class="card dark-card">
                        <div class="card-content has-text-centered">
                            <div class="icon-circle-yellow mb-4">
                                <i class="fas fa-users"></i>
                            </div>
                            <p class="title is-4">Clientes</p>
                            <p class="subtitle is-6" style="color: #b0b0b0;">Gestión completa</p>
                            <asp:Button runat="server"
                                Text="Gestionar"
                                CssClass="button is-yellow-outline is-fullwidth mt-3"
                                PostBackUrl="~/Default.aspx" />
                        </div>
                    </div>
                </div>

               
                <div class="column is-one-quarter">
                    <div class="card dark-card">
                        <div class="card-content has-text-centered">
                            <div class="icon-circle-yellow mb-4">
                                <i class="fas fa-user-cog"></i>
                            </div>
                            <p class="title is-4">Técnicos</p>
                            <p class="subtitle is-6" style="color: #b0b0b0;">Equipo especializado</p>
                            <asp:Button runat="server"
                                Text="Gestionar"
                                CssClass="button is-yellow-outline is-fullwidth mt-3"
                                PostBackUrl="~/tecnico.aspx" />
                        </div>
                    </div>
                </div>

                
                <div class="column is-one-quarter">
                    <div class="card dark-card">
                        <div class="card-content has-text-centered">
                            <div class="icon-circle-yellow mb-4">
                                <i class="fas fa-tv"></i>
                            </div>
                            <p class="title is-4">Electrodomésticos</p>
                            <p class="subtitle is-6" style="color: #b0b0b0;">Registro de equipos</p>
                            <asp:Button runat="server"
                                Text="Gestionar"
                                CssClass="button is-yellow-outline is-fullwidth mt-3"
                                PostBackUrl="~/electrodomestico.aspx" />
                        </div>
                    </div>
                </div>

                
                <div class="column is-one-quarter">
                    <div class="card dark-card">
                        <div class="card-content has-text-centered">
                            <div class="icon-circle-yellow mb-4">
                                <i class="fas fa-tools"></i>
                            </div>
                            <p class="title is-4">Reparaciones</p>
                            <p class="subtitle is-6" style="color: #b0b0b0;">Control de servicios</p>
                            <asp:Button runat="server"
                                Text="Gestionar"
                                CssClass="button is-yellow-outline is-fullwidth mt-3"
                                PostBackUrl="~/reparacion.aspx" />
                        </div>
                    </div>
                </div>

            </div>
        </div>
    </div>

    

</asp:Content>