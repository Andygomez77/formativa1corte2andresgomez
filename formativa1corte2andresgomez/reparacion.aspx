<%@ Page Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="reparacion.aspx.cs" Inherits="formativa1corte2andresgomez.Reparacion" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <style>
        
        html, body, main, .section, .container, .box, .card, .hero {
            background-color: #0a0a0a !important;
        }

       
        .title, .subtitle, h1, h2, h3, h4, h5 {
            color: #ffffff !important;
        }

        
        .label {
            color: #ffd700 !important;
            font-weight: 600 !important;
            display: block !important;
            margin-bottom: 0.5rem !important;
        }

       
        .input, .textarea, .select select {
            background-color: #1a1a1a !important;
            border: 1px solid #2a2a2a !important;
            color: #ffffff !important;
            border-radius: 8px !important;
            transition: all 0.2s ease;
        }

        .input:focus, .textarea:focus, .select select:focus {
            border-color: #ffd700 !important;
            box-shadow: 0 0 0 0.125em rgba(255, 215, 0, 0.25) !important;
        }

        .input::placeholder {
            color: #6c757d !important;
        }

       
        .select {
            width: 100% !important;
        }

        .select select option {
            background-color: #1a1a1a !important;
            color: #ffffff !important;
        }

      
        .help.is-danger {
            color: #ff6b6b !important;
        }

        
        .button {
            font-weight: 600 !important;
            border-radius: 8px !important;
        }

        .button.is-yellow {
            background: #ffd700 !important;
            color: #0a0a0a !important;
            border: none !important;
            transition: all 0.2s ease;
        }

        .button.is-yellow:hover {
            background: #e6c200 !important;
            transform: scale(0.98);
        }

        .button.is-yellow-outline {
            background: transparent !important;
            border: 2px solid #ffd700 !important;
            color: #ffd700 !important;
            font-weight: 600;
            transition: all 0.2s ease;
        }

        .button.is-yellow-outline:hover {
            background: #ffd700 !important;
            color: #0a0a0a !important;
            transform: scale(0.98);
        }

        .button.is-dark-gray {
            background: #2a2a2a !important;
            color: #ffffff !important;
            border: none;
            font-weight: 600;
            transition: all 0.2s ease;
        }

        .button.is-dark-gray:hover {
            background: #3a3a3a !important;
            transform: scale(0.98);
        }

       
        .field.is-grouped {
            display: flex !important;
            gap: 1rem !important;
        }

        
        .section, .container, .box, .table-container {
            background: transparent !important;
        }

       
        .yellow-title {
            position: relative;
            display: inline-block;
            margin-bottom: 2rem;
        }

        .yellow-title:after {
            content: '';
            position: absolute;
            bottom: -10px;
            left: 50%;
            transform: translateX(-50%);
            width: 60px;
            height: 3px;
            background: #ffd700;
            border-radius: 3px;
        }

        
        .dark-box {
            background: #111111 !important;
            border: 1px solid #2a2a2a;
            border-radius: 16px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.5);
            transition: all 0.3s ease;
        }

        .dark-box:hover {
            border-color: #ffd700;
            box-shadow: 0 8px 24px rgba(255, 215, 0, 0.1);
        }

       
        .field {
            margin-bottom: 1rem !important;
        }

        
        hr {
            background-color: #2a2a2a;
            height: 1px;
            margin: 2rem 0;
        }

        
        .has-text-success {
            color: #ffd700 !important;
        }

        
        .custom-grid {
            background: #111111 !important;
            border-radius: 16px;
            overflow: hidden;
            border: 1px solid #2a2a2a;
        }

        .custom-grid table {
            background: #111111 !important;
            color: #ffffff !important;
            width: 100%;
            border-collapse: collapse;
        }

        .custom-grid th {
            background: #1a1a1a !important;
            color: #ffd700 !important;
            padding: 12px 15px;
            font-weight: 600;
            border-bottom: 2px solid #ffd700;
        }

        .custom-grid td {
            background: #111111 !important;
            color: #e0e0e0 !important;
            padding: 10px 15px;
            border-bottom: 1px solid #2a2a2a;
        }

        .custom-grid tr:hover td {
            background: #1a1a1a !important;
        }

       
        .custom-grid .button-link {
            background: transparent;
            border: none;
            cursor: pointer;
            margin: 0 3px;
            transition: all 0.2s ease;
        }

        .custom-grid .button-link.edit {
            color: #ffd700;
        }

        .custom-grid .button-link.edit:hover {
            color: #e6c200;
            transform: scale(1.1);
        }

        .custom-grid .button-link.delete {
            color: #ff6b6b;
        }

        .custom-grid .button-link.delete:hover {
            color: #ff4444;
            transform: scale(1.1);
        }

        
        .custom-grid .pagination {
            background: #1a1a1a !important;
            padding: 10px;
        }
    </style>

    <main class="section">
        <div class="container">

           
            <div class="has-text-centered">
                <i class="fas fa-wrench fa-2x" style="color: #ffd700; margin-bottom: 1rem;"></i>
                <h2 class="title is-2 yellow-title">Registro de Reparaciones</h2>
            </div>

            
            <asp:Label ID="lblMensaje" runat="server" CssClass="has-text-success has-text-weight-semibold"></asp:Label>

            <div class="columns is-centered mt-5">
                <div class="column is-half">

                    <asp:ListView ID="ListView1" runat="server" DataSourceID="SqlDataSourceReparacion" InsertItemPosition="FirstItem">
                        <InsertItemTemplate>

                            <div class="box dark-box">
                                <h4 class="subtitle is-5 mb-4" style="color: #ffd700;">
                                    <i class="fas fa-plus-circle"></i> Nueva Reparación
                                </h4>

                                <div class="field">
                                    <label class="label">ID Reparación</label>
                                    <div class="control">
                                        <asp:TextBox ID="Id_reparacionTextBox" runat="server" CssClass="input"
                                            Text='<%# Bind("Id_reparacion") %>' placeholder="Ingrese el ID" />
                                    </div>
                                </div>

                                <div class="field">
                                    <label class="label">Técnico</label>
                                    <div class="control">
                                        <div class="select is-fullwidth">
                                            <asp:DropDownList ID="ddlTecnico" runat="server"
                                                DataSourceID="SqlDataSourceTecnico"
                                                DataTextField="nombre_completo"
                                                DataValueField="Id_tecnico"
                                                SelectedValue='<%# Bind("Id_tecnico") %>'>
                                            </asp:DropDownList>
                                        </div>
                                    </div>
                                </div>

                                <div class="field">
                                    <label class="label">Electrodoméstico</label>
                                    <div class="control">
                                        <div class="select is-fullwidth">
                                            <asp:DropDownList ID="ddlElectrodomestico" runat="server"
                                                DataSourceID="SqlDataSourceElectrodomestico"
                                                DataTextField="descripcion_electro"
                                                DataValueField="Id_electrodomestico"
                                                SelectedValue='<%# Bind("Id_electrodomestico") %>'>
                                            </asp:DropDownList>
                                        </div>
                                    </div>
                                </div>

                                <div class="field">
                                    <label class="label">Descripción</label>
                                    <div class="control">
                                        <asp:TextBox ID="descripcionTextBox" runat="server" CssClass="input"
                                            Text='<%# Bind("descripcion") %>' placeholder="Ingrese la descripción" />
                                    </div>
                                </div>

                                <div class="field">
                                    <label class="label">Costo</label>
                                    <div class="control">
                                        <asp:TextBox ID="costoTextBox" runat="server" CssClass="input"
                                            Text='<%# Bind("costo") %>' placeholder="Ej: 150.00" />
                                    </div>
                                </div>

                                <div class="field">
                                    <label class="label">Estado</label>
                                    <div class="control">
                                        <div class="select is-fullwidth">
                                            <asp:DropDownList ID="estadoDropDownList" runat="server" SelectedValue='<%# Bind("estado") %>'>
                                                <asp:ListItem Value="Pendiente">Pendiente</asp:ListItem>
                                                <asp:ListItem Value="En proceso">En proceso</asp:ListItem>
                                                <asp:ListItem Value="Finalizado">Finalizado</asp:ListItem>
                                            </asp:DropDownList>
                                        </div>
                                    </div>
                                </div>

                                <div class="field">
                                    <label class="label">Fecha</label>
                                    <div class="control">
                                        <asp:TextBox ID="fechaTextBox" runat="server" CssClass="input"
                                            Text='<%# Bind("fecha") %>' TextMode="Date" />
                                    </div>
                                </div>

                                <div class="field is-grouped mt-4">
                                    <div class="control">
                                        <asp:Button ID="InsertButton" runat="server" CommandName="Insert" Text="Registrar"
                                            CssClass="button is-yellow" />
                                    </div>
                                    <div class="control">
                                        <asp:Button ID="CancelButton" runat="server" CommandName="Cancel" Text="Limpiar"
                                            CausesValidation="false" CssClass="button is-dark-gray" />
                                    </div>
                                </div>
                            </div>

                        </InsertItemTemplate>

                        <ItemTemplate>
                        </ItemTemplate>

                    </asp:ListView>

                </div>
            </div>

            <hr />

           
            <div class="has-text-centered mb-5">
                <asp:Button ID="btnMostrar" runat="server" Text="Mostrar reparaciones"
                    OnClick="btnMostrar_Click" CssClass="button is-yellow-outline" />
                <i class="fas fa-arrow-down" style="color: #ffd700; margin-left: 10px;"></i>
            </div>

           
            <div class="has-text-centered mb-4">
                <i class="fas fa-list fa-lg" style="color: #ffd700;"></i>
                <h3 class="subtitle is-4 mt-2" style="color: #ffd700;">Listado de Reparaciones</h3>
            </div>

           
            <div class="table-container custom-grid">
                <asp:GridView ID="GridView1" runat="server"
                    Visible="false"
                    AutoGenerateColumns="False"
                    DataKeyNames="Id_reparacion"
                    DataSourceID="SqlDataSourceReparacion"
                    AllowPaging="True"
                    CssClass="table is-fullwidth">

                    <Columns>
                        <asp:TemplateField HeaderText="Acciones" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                                <asp:LinkButton ID="EditButton" runat="server" CommandName="Edit"
                                    CssClass="button-link edit" ToolTip="Editar">
                                    <i class="fas fa-edit"></i>
                                </asp:LinkButton>
                                <asp:LinkButton ID="DeleteButton" runat="server" CommandName="Delete"
                                    CssClass="button-link delete" ToolTip="Eliminar"
                                    OnClientClick="return confirm('¿Está seguro de eliminar esta reparación?');">
                                    <i class="fas fa-trash-alt"></i>
                                </asp:LinkButton>
                            </ItemTemplate>
                            <EditItemTemplate>
                                <asp:LinkButton ID="UpdateButton" runat="server" CommandName="Update"
                                    CssClass="button-link edit" ToolTip="Actualizar">
                                    <i class="fas fa-save"></i>
                                </asp:LinkButton>
                                <asp:LinkButton ID="CancelButton" runat="server" CommandName="Cancel"
                                    CssClass="button-link delete" ToolTip="Cancelar">
                                    <i class="fas fa-times"></i>
                                </asp:LinkButton>
                            </EditItemTemplate>
                            <ItemStyle Width="80px" />
                        </asp:TemplateField>

                        <asp:BoundField DataField="Id_reparacion" HeaderText="ID" ReadOnly="True" />
                        <asp:BoundField DataField="tecnico" HeaderText="Técnico" ReadOnly="True" />
                        <asp:BoundField DataField="electrodomestico" HeaderText="Electrodoméstico" ReadOnly="True" />
                        <asp:BoundField DataField="descripcion" HeaderText="Descripción" />
                        <asp:BoundField DataField="costo" HeaderText="Costo" />
                        <asp:BoundField DataField="estado" HeaderText="Estado" />
                        <asp:BoundField DataField="fecha" HeaderText="Fecha" DataFormatString="{0:yyyy-MM-dd}" />
                    </Columns>

                    <PagerStyle CssClass="pagination" HorizontalAlign="Center" />
                    <RowStyle CssClass="grid-row" />
                    <AlternatingRowStyle CssClass="grid-alt-row" />
                </asp:GridView>
            </div>

           
            <asp:SqlDataSource ID="SqlDataSourceTecnico" runat="server"
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                SelectCommand="SELECT Id_tecnico, nombre + ' ' + apellido AS nombre_completo FROM tecnico ORDER BY nombre">
            </asp:SqlDataSource>

            <asp:SqlDataSource ID="SqlDataSourceElectrodomestico" runat="server"
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                SelectCommand="SELECT Id_electrodomestico, modelo AS descripcion_electro FROM electrodomestico ORDER BY modelo">
            </asp:SqlDataSource>

            <asp:SqlDataSource ID="SqlDataSourceReparacion" runat="server"
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                SelectCommand="
                SELECT 
                    r.Id_reparacion,
                    r.Id_tecnico,
                    r.Id_electrodomestico,
                    t.nombre + ' ' + t.apellido AS tecnico,
                    e.modelo AS electrodomestico,
                    r.descripcion,
                    r.costo,
                    r.estado,
                    r.fecha
                FROM reparacion r
                INNER JOIN tecnico t ON r.Id_tecnico = t.Id_tecnico
                INNER JOIN electrodomestico e ON r.Id_electrodomestico = e.Id_electrodomestico
                ORDER BY r.Id_reparacion DESC"

                InsertCommand="INSERT INTO reparacion (Id_reparacion, Id_tecnico, Id_electrodomestico, descripcion, costo, estado, fecha) 
                VALUES (@Id_reparacion, @Id_tecnico, @Id_electrodomestico, @descripcion, @costo, @estado, @fecha)"

                UpdateCommand="UPDATE reparacion SET descripcion = @descripcion, costo = @costo, estado = @estado, fecha = @fecha 
                WHERE Id_reparacion = @Id_reparacion"

                DeleteCommand="DELETE FROM reparacion WHERE Id_reparacion = @Id_reparacion">

                <InsertParameters>
                    <asp:Parameter Name="Id_reparacion" Type="Int32" />
                    <asp:Parameter Name="Id_tecnico" Type="Int32" />
                    <asp:Parameter Name="Id_electrodomestico" Type="Int32" />
                    <asp:Parameter Name="descripcion" Type="String" />
                    <asp:Parameter Name="costo" Type="Double" />
                    <asp:Parameter Name="estado" Type="String" />
                    <asp:Parameter Name="fecha" Type="DateTime" />
                </InsertParameters>

                <UpdateParameters>
                    <asp:Parameter Name="descripcion" Type="String" />
                    <asp:Parameter Name="costo" Type="Double" />
                    <asp:Parameter Name="estado" Type="String" />
                    <asp:Parameter Name="fecha" Type="DateTime" />
                    <asp:Parameter Name="Id_reparacion" Type="Int32" />
                </UpdateParameters>

                <DeleteParameters>
                    <asp:Parameter Name="Id_reparacion" Type="Int32" />
                </DeleteParameters>
            </asp:SqlDataSource>

        </div>
    </main>

</asp:Content>