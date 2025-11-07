unit XMLfile;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, StdCtrls, XMLIntf, XMLDoc, Xml.xmldom;

type
  TForm1 = class(TForm)
    TreeView1: TTreeView;
    Открыть: TButton;
    OpenDialog1: TOpenDialog;
    XMLDocument1: TXMLDocument;
    Memo1: TMemo;
    procedure ОткрытьClick(Sender: TObject);
    procedure TreeView1Change(Sender: TObject; Node: TTreeNode);
    procedure TreeView1Click(Sender: TObject);
    procedure Memo1Change(Sender: TObject);
//    procedure TreeView1Click(Sender: TObject; Node: TTreeNode);
  private
    { Private declarations }
    procedure LoadXMLToTreeView(XMLNode: IXMLNode; TreeNode: TTreeNode);
    procedure DisplayAttributes(XMLNode: IXMLNode);
    procedure FormCreate(Sender: TObject);
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

// Обработка нажатия кнопки "Загрузить XML"
procedure TForm1.ОткрытьClick(Sender: TObject);
var
  RootNode: IXMLNode;
begin
  if OpenDialog1.Execute then
  begin
    // Очищаем предыдущие данные
    TreeView1.Items.Clear;
    //ListView1.Items.Clear;

    // Загружаем XML документ
    XMLDocument1.LoadFromFile(OpenDialog1.FileName);
    XMLDocument1.Active := True;

    // Получаем корневой узел
    RootNode := XMLDocument1.DocumentElement;

    // Заполняем TreeView
    LoadXMLToTreeView(RootNode, nil);
  end;
end;

// Рекурсивная загрузка узлов XML в TreeView
procedure TForm1.LoadXMLToTreeView(XMLNode: IXMLNode; TreeNode: TTreeNode);
var
  I: Integer;
  NewTreeNode: TTreeNode;
  NodeText: string;
begin
  // Получаем текст для узла (используем имя узла и первый текстовый узел)
  NodeText := XMLNode.NodeName;
  if XMLNode.IsTextElement then
    NodeText := NodeText + ' - ' + XMLNode.Text;

  // Добавляем узел в TreeView
  NewTreeNode := TreeView1.Items.AddChild(TreeNode, NodeText);

  // Сохраняем ссылку на XML-узел
  NewTreeNode.Data := Pointer(XMLNode);

  // Обрабатываем дочерние узлы
  for I := 0 to XMLNode.ChildNodes.Count - 1 do
    LoadXMLToTreeView(XMLNode.ChildNodes[I], NewTreeNode);
end;

procedure TForm1.Memo1Change(Sender: TObject);
begin

end;

// Отображение атрибутов выбранного узла в ListView
procedure TForm1.TreeView1Change(Sender: TObject; Node: TTreeNode);
var
  XMLNode: IXMLNode;
begin
  if Assigned(Node) and Assigned(Node.Data) then
  begin
    // Получаем связанный XML-узел
    XMLNode := IXMLNode(Node.Data);
    DisplayAttributes(XMLNode);
  end;
end;

procedure TForm1.TreeView1Click(Sender: TObject);
var
  ListViewItem: TListItem;
  node : TTreeNode;
  NN : IXMLNode;
  I: integer;
begin
  //ListView1.Items.Clear;
  node := treeview1.Selected;
  if Assigned(Node) and Assigned(Node.Data) then
  begin
  NN := IXMLNode(node.Data);
    for I := 0 to NN.AttributeNodes.Count - 1  do
    begin
    memo1.clear;
    memo1.Lines.Add(NN.AttributeNodes[I].Text);
//      ListViewItem := ListView1.Items.Add;
//      ListViewItem.Caption := NN.AttributeNodes[I].Text;
//      IF  i <> 0 then
//        begin
//          ListViewItem.SubItems.add(NN.AttributeNodes[I].Text);
//        end;
//    Node := Node.GetFirstChild;
//    while Assigned(Node) do
//    begin
//      ListViewItem := ListView1.Items.Add;
//      ListViewItem.Caption := Node.Text;
//      Node := Node.GetNextSibling;
//    end;
    end;

  end;
end;

//procedure TForm1.TreeView1Click(Sender: TObject; Node: TTreeNode);
//var
//  ListViewItem: TListItem;
//begin
//  ListView1.Items.Clear;
//  if Assigned(Node) then
//  begin
//    ListViewItem := ListView1.Items.Add;
//    ListViewItem.Caption := Node.Text;
//    Node := Node.GetFirstChild;
//    while Assigned(Node) do
//    begin
//      ListViewItem := ListView1.Items.Add;
//      ListViewItem.Caption := Node.Text;
//      Node := Node.GetNextSibling;
//    end;
//  end;
//end;

// Заполнение ListView атрибутами XML-узла
procedure TForm1.DisplayAttributes(XMLNode: IXMLNode);
var
  I: Integer;
  ListItem: TListItem;
  nn : TTreeNode;
begin
  //ListView1.Items.Clear;

  // Проверяем наличие атрибутов
  if XMLNode.AttributeNodes.Count > 0 then
  begin
    for I := 0 to XMLNode.AttributeNodes.Count - 1 do
    begin

      // Добавляем атрибут в ListView
      //ListItem := ListView1.Items.Add;
      //ListItem.Caption := XMLNode.AttributeNodes[I].Text;  // Имя атрибута
//      ListItem.SubItems.Add(XMLNode.AttributeNodes[I].Text);   // Значение атрибута
    end;
  end;
end;
procedure TForm1.FormCreate(Sender: TObject);
var
  i: Integer;
begin
  // Автоматически устанавливаем Anchors для всех компонентов
  for i := 0 to ComponentCount - 1 do
  begin
    if Components[i] is TControl then
      TControl(Components[i]).Anchors := [akLeft, akTop, akRight, akBottom];
  end;
end;
end.
