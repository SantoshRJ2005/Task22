<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="deptGrid.aspx.cs" Inherits="emp.deptGrid" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Admin Dashboard</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.1.3/dist/css/bootstrap.min.css" integrity="sha384-MCw98/SFnGE8fJT3GXwEOngsV7Zt27NXFoaoApmYm81iuXoPkFOJwJ8ERdknLPMO" crossorigin="anonymous">
    
    <script src="https://code.jquery.com/jquery-3.3.1.slim.min.js" integrity="sha384-q8i/X+965DzO0rT7abK41JStQIAqVgRVzpbzo5smXKp4YfRvH+8abtTE1Pi6jizo" crossorigin="anonymous"></script>
    <script src="https://cdn.jsdelivr.net/npm/popper.js@1.14.3/dist/umd/popper.min.js" integrity="sha384-ZMP7rVo3mIykV+2+9J3UJ46jBk0WLaUAdn689aCwoqbBJiSnjAK/l8WvCWPIPm49" crossorigin="anonymous"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.1.3/dist/js/bootstrap.min.js" integrity="sha384-ChfqqxuZUCnJSK3+MXmPNIyE6ZbWh2IMqE241rYiqJxyMiZ6OW/JmZQ5stwEULTy" crossorigin="anonymous"></script>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container mt-4">
            
            <button type="button" class="btn btn-primary mb-3" data-toggle="modal" data-target="#addEmpModal">
                Add Employee
            </button>

            <div class="modal fade" id="addEmpModal" tabindex="-1" role="dialog" aria-labelledby="addEmpModalLabel" aria-hidden="true">
                <div class="modal-dialog" role="document">
                    <div class="modal-content">
                        
                        <div class="modal-header">
                            <h5 class="modal-title" id="addEmpModalLabel">Add into ADMIN TABLE</h5>
                            <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                                <span aria-hidden="true">&times;</span>
                            </button>
                        </div>
                        
                        <div class="modal-body">
                            <div class="form-group">
                                <label for="TextBox1">Admin Name</label>
                                <asp:TextBox ID="TextBox1" runat="server" CssClass="form-control" placeholder="Enter Deot name"></asp:TextBox>
                            </div>
                            
                            <div class="form-group">
                                <label for="DropDownList1">Status</label>
                                <asp:DropDownList ID="DropDownList1" runat="server" CssClass="form-control">
                                    <asp:ListItem>Active</asp:ListItem>
                                    <asp:ListItem>InActive</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                        </div>
                        
                        <div class="modal-footer">
                            <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
                            <asp:Button ID="Button1" runat="server" CssClass="btn btn-primary" OnClick="Button1_Click" Text="Save Changes" />
                        </div>

                    </div>
                </div>
            </div> 

            <div class="input-group mb-4 style="max-width: 500px;"">
              
                  <asp:TextBox ID="searchValue" runat="server" class="form-control"  placeholder="Enter admin name"></asp:TextBox>

                <div class="input-group-append">
                    <asp:Button ID="Button4" runat="server" Text="Search" OnClick="Button4_Click" CssClass="btn btn-primary" />
                </div>
  &nbsp; &nbsp; 
                  <div class="input-group-append">
      <asp:Button ID="Button6" runat="server" Text="Reset" OnClick="Button6_Click" CssClass="btn btn-primary" />
  </div>
            </div>

            <div class="table-responsive">
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="table table-bordered table-striped table-hover" GridLines="None" Width="100%" OnSelectedIndexChanged="GridView1_SelectedIndexChanged">
                    <Columns>
                        <asp:TemplateField HeaderText="Dept ID">
                             <ItemTemplate>
                                 <asp:Label ID="Label1" runat="server" Text='<%#Eval("dept_id") %>'></asp:Label>
                             </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Dept Name">
                            <ItemTemplate>
                                <asp:Label ID="Label2" runat="server" Text='<%#Eval("dept_name") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Dept Status">
                            <ItemTemplate>
                                <asp:Label ID="Label3" runat="server" Text='<%#Eval("dept_status") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>

                         <asp:TemplateField HeaderText="Action">
                            <ItemTemplate>
                                <asp:Button ID="Button2" runat="server" CssClass="btn btn-success btn-sm" Text="Edit" />
                                <asp:Button ID="Button3" runat="server" CssClass="btn btn-danger btn-sm" Text="Delete" />
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                    <HeaderStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
                    <PagerStyle HorizontalAlign="Center" />
                </asp:GridView>
            </div>

        </div>
    </form>
</body>
</html>