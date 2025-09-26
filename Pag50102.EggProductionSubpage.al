namespace ALProject.ALProject;

page 50102 "Egg Production Subpage"
{
    ApplicationArea = All;
    Caption = 'Egg Production Subpage';
    PageType = ListPart;
    SourceTable = "Egg Production Line";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Chicken No."; Rec."Chicken No.")
                {
                    ToolTip = 'Specifies the value of the Chicken No. field.', Comment = '%';
                }
                field("Chicken Description"; Rec."Chicken Description")
                {
                    ToolTip = 'Specifies the value of the Chicken Description field.', Comment = '%';
                }
                field("Egg Production Date"; Rec."Egg Production Date")
                {
                    ToolTip = 'Specifies the value of the Egg Production Date field.', Comment = '%';
                }
                field("Egg Type Code"; Rec."Egg Type Code")
                {
                    ToolTip = 'Specifies the value of the Egg Type Code field.', Comment = '%';
                }
                field("Egg Type Description "; Rec."Egg Type Description ")
                {
                    ToolTip = 'Specifies the value of the Egg Type Description field.', Comment = '%';
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the value of the Quantity field.', Comment = '%';
                }
            }
        }
    }
}
